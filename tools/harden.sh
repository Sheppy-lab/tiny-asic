#!/usr/bin/env bash
# Lay out the chip on this machine, without Docker: what the gds workflow does in CI.
#
# Reproduces TinyTapeout/tt-gds-action for PDK ihp-sg13cmos5l:
#   pip install -r tt/requirements.txt
#   ./tt/tt_tool.py --create-user-config --pdk ihp-sg13cmos5l
#   pip install librelane==3.1.0rc1
#   ./tt/tt_tool.py --harden --pdk ihp-sg13cmos5l          (CI: inside ghcr.io/librelane/librelane:3.1.0rc1)
# Here the tools come from the nixpkgs binary cache instead of the LibreLane container image, and
# the harden step runs with tt_tool.py's --no-docker flag. Needs nix, git, rsync and Python 3.11.
#
# Usage:
#   tools/harden.sh setup            install tools, Python env and PDK (skips what exists; about 4 GB)
#   tools/harden.sh run [--no-drc]   copy the project and lay it out; --no-drc sets "RUN_MAGIC_DRC": 0
#                                    in the COPIED src/config.json (this checkout is never touched)
#   tools/harden.sh [--no-drc]       setup (if needed) followed by run
#
# Magic's design-rule check takes most of an hour, in CI too, and CI runs it on every push that
# changes the design. Use --no-drc while iterating: minutes instead of an hour, same layout.
#
# Environment overrides: TT_HARDEN_HOME (where everything is installed and run; default
# ~/.cache/tt-harden), SRC_PROJECT (project to copy from; default this checkout), PROJECT (working
# copy; a second copy lets two runs coexist), TT_TOOLS_SRC (a local clone of tt-support-tools to
# copy instead of cloning), PYTHON, NIXPKGS.
#
# Nothing is written outside $TT_HARDEN_HOME except the Nix store (/nix) and pip's download cache.

set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
ROOT="${TT_HARDEN_HOME:-$HOME/.cache/tt-harden}"
mkdir -p "$ROOT"

# ---- inputs (override through the environment) ------------------------------------------------
SRC_PROJECT="${SRC_PROJECT:-$(dirname "$HERE")}"                          # read-only source project
TT_TOOLS_SRC="${TT_TOOLS_SRC:-}"                                          # local clone, else git clone
TT_TOOLS_COMMIT="${TT_TOOLS_COMMIT:-a329b99ef7e38e8c7953c06e2a02fb94bf67dbdd}"  # commit CI used
PYTHON="${PYTHON:-/usr/bin/python3.11}"                                   # CI uses Python 3.11
PDK="ihp-sg13cmos5l"
LIBRELANE_VERSION="3.1.0rc1"
# PDK version = IHP-Open-PDK commit pinned in librelane 3.1.0rc1 (librelane/pdk_hashes.yaml, "ihp-sg13")
PDK_COMMIT="e73adb4045731ddec21634146d536380057f6a26"
# nixpkgs-unstable snapshot the tool versions were taken from (rev 1e69be93f906, 2026-12-17)
NIXPKGS="${NIXPKGS:-https://releases.nixos.org/nixpkgs/nixpkgs-27.05pre1144026.1e69be93f906/nixexprs.tar.zst}"

# ---- layout ------------------------------------------------------------------------------------
NIX_TOOLS="$ROOT/nix-tools"          # nix profile: openroad(+sta) yosys klayout magic netgen verilator ruby abc
VENV="$ROOT/venv"                    # Python 3.11 venv: tt-support-tools requirements + librelane
TOOL_PYDEPS="$ROOT/tool-pydeps"      # click/rich/pyyaml for the Python 3.14 embedded in openroad and yosys
WRAPPERS="$ROOT/bin"                 # openroad/yosys wrappers that put TOOL_PYDEPS on PYTHONPATH
PDK_SRC="$ROOT/pdk-src/IHP-Open-PDK" # sparse git checkout of the PDK at PDK_COMMIT
export PDK_ROOT="$ROOT/pdk"          # ciel home: $PDK_ROOT/ciel/ihp-sg13/versions/$PDK_COMMIT/<variant>
PROJECT="${PROJECT:-$ROOT/project}"  # working copy of the project (with tt/ inside, as in CI)
RESULTS="$ROOT/results"              # one copy of runs/wokwi per run
LOGS="$ROOT/logs"

export PATH="/nix/var/nix/profiles/default/bin:$PATH"   # for `nix` itself

log() { printf '\n[harden.sh %s] %s\n' "$(date -u +%H:%M:%S)" "$*"; }

setup() {
  mkdir -p "$LOGS"

  # 1. EDA tools from the nixpkgs binary cache (cache.nixos.org): about 770 MB download, 3.1 GB unpacked.
  #    `sta` is part of the openroad package. netgen-vlsi is the LVS tool (nixpkgs#netgen is a mesher).
  if [ ! -x "$NIX_TOOLS/bin/openroad" ]; then
    log "installing EDA tools from nixpkgs into $NIX_TOOLS"
    nix profile add --profile "$NIX_TOOLS" \
      "$NIXPKGS#openroad" "$NIXPKGS#yosys" "$NIXPKGS#klayout" "$NIXPKGS#magic-vlsi" \
      "$NIXPKGS#netgen-vlsi" "$NIXPKGS#verilator" "$NIXPKGS#ruby" "$NIXPKGS#abc-verifier"
  fi

  # 2. tt-support-tools at the commit CI used.
  if [ ! -f "$PROJECT/tt/tt_tool.py" ]; then
    mkdir -p "$PROJECT"
    if [ -n "$TT_TOOLS_SRC" ] && [ -d "$TT_TOOLS_SRC/.git" ]; then
      log "copying tt-support-tools from $TT_TOOLS_SRC"
      rsync -a "$TT_TOOLS_SRC/" "$PROJECT/tt/"
    else
      log "cloning tt-support-tools at $TT_TOOLS_COMMIT"
      git clone https://github.com/TinyTapeout/tt-support-tools.git "$PROJECT/tt"
      git -C "$PROJECT/tt" checkout --detach "$TT_TOOLS_COMMIT"
    fi
  fi

  # 3. Python venv, exactly the two pip installs of the CI action.
  #    Use a system (non-Nix) CPython: the Nix python311 cannot load manylinux wheels
  #    (minitcl failed with "libstdc++.so.6: cannot open shared object file").
  if [ ! -x "$VENV/bin/python" ] || ! "$VENV/bin/python" -c 'import librelane' 2>/dev/null; then
    log "creating Python venv in $VENV"
    "$PYTHON" -m venv "$VENV"
    "$VENV/bin/pip" install --disable-pip-version-check -r "$PROJECT/tt/requirements.txt"
    "$VENV/bin/pip" install --disable-pip-version-check "librelane==$LIBRELANE_VERSION"
  fi

  # 4. LibreLane runs helper scripts inside the Python embedded in openroad ("openroad -python") and
  #    yosys ("yosys -y"); both nixpkgs builds embed CPython 3.14 without click/rich/pyyaml.
  #    Install those for cp314 into a separate directory and expose them through two wrappers
  #    (so PYTHONPATH is not polluted for the Python 3.11 that runs tt_tool.py and LibreLane).
  if [ ! -d "$TOOL_PYDEPS/click" ]; then
    log "installing click/rich/pyyaml for the tools' embedded Python 3.14"
    "$VENV/bin/pip" install --disable-pip-version-check --target "$TOOL_PYDEPS" \
      --python-version 3.14 --implementation cp --abi cp314 \
      --platform manylinux_2_28_x86_64 --platform manylinux2014_x86_64 --platform manylinux_2_17_x86_64 \
      --only-binary=:all: click==8.2.1 rich==15.0.0 pyyaml
  fi
  mkdir -p "$WRAPPERS"
  for tool in openroad yosys; do
    cat > "$WRAPPERS/$tool" <<EOF
#!/bin/sh
# Generated by harden.sh: make click/rich/yaml importable by $tool's embedded Python 3.14.
export PYTHONPATH="$TOOL_PYDEPS\${PYTHONPATH:+:\$PYTHONPATH}"
exec "$NIX_TOOLS/bin/$tool" "\$@"
EOF
    chmod +x "$WRAPPERS/$tool"
  done

  # 5. PDK. LibreLane would download it with ciel from https://fossi-foundation.github.io/ciel-releases
  #    (a host that restricted networks often do not allow). The ciel "ihp-sg13" build is a plain copy of the
  #    ihp-sg13g2 and ihp-sg13cmos5l directories of IHP-GmbH/IHP-Open-PDK at the pinned commit, so:
  #    shallow + sparse git fetch of that commit, then `ciel build --use-repo-at` (ciel's own installer,
  #    which follows the cmos5l -> sg13g2 symlinks), then the SOURCES file `ciel fetch` would write.
  local version_dir="$PDK_ROOT/ciel/ihp-sg13/versions/$PDK_COMMIT"
  if [ ! -d "$version_dir/$PDK/libs.tech/librelane" ]; then
    log "fetching IHP-Open-PDK $PDK_COMMIT (sparse)"
    if [ ! -d "$PDK_SRC/.git" ]; then
      mkdir -p "$PDK_SRC"
      git -C "$PDK_SRC" init -q
      git -C "$PDK_SRC" remote add origin https://github.com/IHP-GmbH/IHP-Open-PDK.git
      git -C "$PDK_SRC" config remote.origin.promisor true
      git -C "$PDK_SRC" config remote.origin.partialclonefilter blob:none
    fi
    git -C "$PDK_SRC" fetch --depth 1 --filter=blob:none origin "$PDK_COMMIT"
    git -C "$PDK_SRC" sparse-checkout init --cone
    # everything the ihp-sg13cmos5l tree symlinks to lives in these ihp-sg13g2 directories
    git -C "$PDK_SRC" sparse-checkout set ihp-sg13cmos5l ihp-sg13g2/libs.tech \
      ihp-sg13g2/libs.ref/sg13g2_sram ihp-sg13g2/libs.ref/sg13g2_stdcell/sch
    git -C "$PDK_SRC" checkout -q --detach FETCH_HEAD
    log "installing PDK into $version_dir with ciel"
    "$VENV/bin/ciel" build --pdk-root "$PDK_ROOT" --pdk-family ihp-sg13 --clear-build-artifacts \
      --use-repo-at "ihp=$PDK_SRC" "$PDK_COMMIT"
    for variant in ihp-sg13g2 ihp-sg13cmos5l; do
      [ -f "$version_dir/$variant/SOURCES" ] || echo "IHP-Open-PDK $PDK_COMMIT" > "$version_dir/$variant/SOURCES"
    done
  fi
  log "setup complete"
}

run() {
  local no_drc=0 tag=full
  if [ "${1:-}" = "--no-drc" ]; then no_drc=1; tag=nodrc; fi

  export PATH="$WRAPPERS:$VENV/bin:$NIX_TOOLS/bin:$PATH"
  export CI=true   # tt_tool.py then passes --hide-progress-bar to LibreLane, as in the CI log

  # Work on a copy; never touch $SRC_PROJECT. tt/ and old runs in the copy are kept.
  log "syncing $SRC_PROJECT -> $PROJECT"
  rsync -a --delete --exclude '/tt/' --exclude '/runs/' --exclude '_build/' --exclude '/tt_submission/' \
    --exclude '/test/sim_build/' "$SRC_PROJECT/" "$PROJECT/"
  cd "$PROJECT"

  if [ "$no_drc" = 1 ]; then
    log "setting \"RUN_MAGIC_DRC\": 0 in the copied src/config.json"
    sed -i '0,/^{/s//{\n  "RUN_MAGIC_DRC": 0,/' src/config.json
    grep -n '"RUN_MAGIC_DRC"' src/config.json
  fi

  # tt_tool.py --create-user-config reads the ports with yowasp-yosys, whose WASI sandbox mounts its
  # own temp dir over /tmp. A project that lives under /tmp is therefore invisible to it unless it is
  # mounted explicitly ("/" covers the relative ports.json the tool writes into the working directory).
  case "$PROJECT" in
    /tmp/*) export YOWASP_MOUNT="/=$PROJECT:$PROJECT=$PROJECT" ;;
  esac

  local t0 t1 t2
  t0=$(date +%s)
  log "tt_tool.py --create-user-config"
  ./tt/tt_tool.py --create-user-config --pdk "$PDK"
  t1=$(date +%s)

  log "tt_tool.py --harden --no-docker   (PDK_ROOT=$PDK_ROOT)"
  ./tt/tt_tool.py --harden --pdk "$PDK" --no-docker
  t2=$(date +%s)

  log "tt_tool.py --print-stats"
  ./tt/tt_tool.py --print-stats --pdk "$PDK" || true

  local out
  out="$RESULTS/$(date -u +%Y%m%dT%H%M%SZ)-$tag"
  mkdir -p "$RESULTS"
  cp -a runs/wokwi "$out"
  log "create-user-config: $((t1 - t0)) s   harden: $((t2 - t1)) s   total: $((t2 - t0)) s"
  log "GDS: $(ls "$out"/final/gds/*.gds)"
  log "run directory copied to $out"
}

case "${1:-}" in
  setup) setup ;;
  run)   shift; run "$@" ;;
  ""|--no-drc) setup; run "$@" ;;
  *) echo "usage: $0 [setup | run [--no-drc] | --no-drc]" >&2; exit 2 ;;
esac
