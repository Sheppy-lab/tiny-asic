#!/usr/bin/env python3
"""Mutation testing of the hardware.

Makes one small change at a time to the Hardcaml sources (swaps an operator, drops a
negation, ...), runs the tests, and reports the changes that no test noticed. Each of
those is either a hole in the tests or a change that makes no difference to what the
hardware does; a person has to look.

    python3 hw/mutation/mutate.py --workers 3 --report mutation-report.json

It works on copies of hw/ taken when it starts, so the sources are not touched and can
be edited while it runs. The report is written as the run goes; with --resume, a run
that was cut short carries on from its report.

Only the tests in hw/test are run for each change. Those are the tests of the hardware;
the tests in hw/spec_test run the reference model alone, and no change to the hardware
can alter what they print.
"""
import argparse, json, os, re, shutil, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor

HW = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DEFAULT_FILES = ["src/clock_unit.ml", "src/crc_unit.ml", "src/word_fifo.ml", "src/thread_unit.ml",
                 "src/execute.ml", "src/engine.ml", "src/machine.ml", "src/spi_host.ml",
                 "src/tt_top.ml"]

SWAPS = {
    "&:": ["|:"], "|:": ["&:"], "^:": ["|:"],
    "==:.": ["<>:."], "<>:.": ["==:."], "==:": ["<>:"], "<>:": ["==:"],
    "<:.": ["<=:."], "<=:.": ["<:."], ">=:.": [">:."], ">:.": [">=:."],
    "<:": ["<=:"], "<=:": ["<:"], ">=:": [">:"], ">:": [">=:"],
    "+:.": ["-:."], "-:.": ["+:."], "+:": ["-:"], "-:": ["+:"],
    "~:": [""], "vdd": ["gnd"], "gnd": ["vdd"], "mux2": ["mux2 ~:"],
    "sll": ["srl"], "srl": ["sll"], "rotl": ["rotr"], "rotr": ["rotl"],
}
TOKEN = re.compile(
    r"==:\.|<>:\.|<=:\.|>=:\.|<:\.|>:\.|\+:\.|-:\.|==:|<>:|<=:|>=:|<:|>:|\+:|-:|&:|\|:|\^:|~:"
    r"|\bvdd\b|\bgnd\b|\bmux2\b|\bsll\b|\bsrl\b|\brotl\b|\brotr\b")


def blank_comments_and_strings(text):
    """The text with comments and string literals replaced by spaces, same length."""
    out, i, depth, n = [], 0, 0, len(text)
    while i < n:
        if text.startswith("(*", i):
            depth += 1; out.append("  "); i += 2
        elif depth and text.startswith("*)", i):
            depth -= 1; out.append("  "); i += 2
        elif depth:
            out.append("\n" if text[i] == "\n" else " "); i += 1
        elif text[i] == '"':
            j = i + 1
            while j < n and text[j] != '"':
                j += 2 if text[j] == "\\" else 1
            out.append(" " * (j + 1 - i)); i = j + 1
        else:
            out.append(text[i]); i += 1
    return "".join(out)


def mutants(base, files):
    for rel in files:
        path = os.path.join(base, rel)
        if not os.path.exists(path):
            continue
        text = open(path).read()
        code = blank_comments_and_strings(text)
        for m in TOKEN.finditer(code):
            line_no = text.count("\n", 0, m.start()) + 1
            line = text.splitlines()[line_no - 1]
            if "assert" in line or "[@" in line:
                continue
            for replacement in SWAPS[m.group()]:
                yield dict(file=rel, line=line_no, start=m.start(), end=m.end(),
                           old=m.group(), new=replacement, source=line.strip())


def dune(root, *args, timeout=900):
    cmd = ["opam", "exec", "--switch=hw", "--", "dune", "build", "--root", root, *args]
    env = dict(os.environ, OPAMROOTISOK="1")
    try:
        r = subprocess.run(cmd, capture_output=True, text=True, env=env, timeout=timeout)
        return r.returncode, r.stdout + r.stderr
    except subprocess.TimeoutExpired:
        return 124, "timeout"


def save(report, results):
    if not report:
        return
    counts = {}
    for m in results:
        counts[m["outcome"]] = counts.get(m["outcome"], 0) + 1
    ordered = sorted(results, key=lambda m: (m["file"], m["line"], m["start"]))
    json.dump(dict(counts=counts, mutants=ordered), open(report + ".part", "w"), indent=1)
    os.replace(report + ".part", report)


def worker(index, work, base, queue, results, total, report):
    root = os.path.join(work, f"w{index}", "hw")
    shutil.copytree(base, root)
    code, out = dune(root, "@test/runtest")
    if code != 0:
        raise SystemExit(f"the tests fail before any mutation:\n{out}")
    while True:
        try:
            mutant = queue.pop()
        except IndexError:
            return
        path = os.path.join(root, mutant["file"])
        original = open(os.path.join(base, mutant["file"])).read()
        open(path, "w").write(original[:mutant["start"]] + mutant["new"] + original[mutant["end"]:])
        try:
            code, out = dune(root)
            if code != 0:
                mutant["outcome"] = "does not compile"
            else:
                code, out = dune(root, "@test/runtest")
                mutant["outcome"] = "survived" if code == 0 else ("timeout" if code == 124 else "killed")
        finally:
            open(path, "w").write(original)
        results.append(mutant)
        if len(results) % 5 == 0:
            save(report, results)
        print(f"[{len(results)}/{total}] {mutant['outcome']:16} {mutant['file']}:{mutant['line']} "
              f"{mutant['old']} -> {mutant['new'] or '(removed)'}", flush=True)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--workers", type=int, default=2)
    ap.add_argument("--report", default=None, help="write the results here as JSON")
    ap.add_argument("--work", default=None, help="directory to make the working copies in")
    ap.add_argument("--resume", action="store_true",
                    help="keep the outcomes in --report for changes that are still the same")
    ap.add_argument("files", nargs="*", default=DEFAULT_FILES)
    args = ap.parse_args()
    work = tempfile.mkdtemp(prefix="mutation-", dir=args.work)
    base = os.path.join(work, "base", "hw")
    shutil.copytree(HW, base, ignore=shutil.ignore_patterns("_build"))
    queue = list(mutants(base, args.files))
    total = len(queue)
    results = []
    if args.resume and args.report and os.path.exists(args.report):
        key = lambda m: (m["file"], m["line"], m["start"], m["old"], m["new"], m["source"])
        done = {key(m): m for m in json.load(open(args.report))["mutants"]}
        results = [done[key(m)] for m in queue if key(m) in done]
        queue = [m for m in queue if key(m) not in done]
        print(f"{len(results)} outcomes kept from {args.report}, {len(queue)} changes to try", flush=True)
    queue.reverse()
    with ThreadPoolExecutor(args.workers) as pool:
        for f in [pool.submit(worker, i, work, base, queue, results, total, args.report)
                  for i in range(args.workers)]:
            f.result()
    results.sort(key=lambda m: (m["file"], m["line"], m["start"]))
    save(args.report, results)
    counts = {}
    for m in results:
        counts[m["outcome"]] = counts.get(m["outcome"], 0) + 1
    valid = counts.get("killed", 0) + counts.get("survived", 0) + counts.get("timeout", 0)
    print("\n" + ", ".join(f"{k}: {v}" for k, v in sorted(counts.items())))
    if valid:
        print(f"killed {counts.get('killed', 0) + counts.get('timeout', 0)} of {valid} mutants that compile")
    print("\nSurvivors:")
    for m in results:
        if m["outcome"] == "survived":
            print(f"  {m['file']}:{m['line']}  {m['old']} -> {m['new'] or '(removed)'}    {m['source']}")


if __name__ == "__main__":
    main()
