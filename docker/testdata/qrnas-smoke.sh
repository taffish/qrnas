#!/bin/sh
set -eu

case "${1:-}" in
  identity)
    output=$(QRNA 2>&1)
    printf '%s\n' "$output" | grep -F 'QRNAS: software tool for refinement of nucleic acid structures (version 0.3)' >/dev/null
    printf '%s\n' "$output" | grep -F 'QRNA -i <input PDBfile>' >/dev/null
    grep -Fx 'version=0.3.2' /opt/qrnas/share/doc/qrnas/source.txt >/dev/null
    grep -Fx 'tag=v0.3.2' /opt/qrnas/share/doc/qrnas/source.txt >/dev/null
    grep -Fx 'commit=2cb1e0ddcfebbe9d649356d5e1ed34cfd553dccf' /opt/qrnas/share/doc/qrnas/source.txt >/dev/null
    for directory in ATOMS VDW BONDS ANGLE IMPRO DIHED PDB PREPI; do
      test -d "$QRNAS_FF_DIR/$directory"
    done
    test -f "$QRNAS_FF_DIR/ATOMS/gen_atoms.dat"
    test -f "$QRNAS_FF_DIR/VDW/gen_vdw.dat"
    test -f "$QRNAS_FF_DIR/PDB/A.pdb"
    test -s /opt/qrnas/share/doc/qrnas/LICENSE.upstream
    test -s /opt/qrnas/share/doc/qrnas/README.md
    test -s /opt/qrnas/share/examples/configfile.txt
    test -s /opt/qrnas/share/examples/restraints.txt
    archive_hash=$(sha256sum /opt/qrnas/share/source/QRNAS-v0.3.2.tar.gz)
    test "${archive_hash%% *}" = 'b6b76d00d7f95eecbcebced482ae9d7e03ec8732a5b0152bb9e999038bfa08fd'
    ;;
  refinement)
    tmp="${TMPDIR:-/tmp}/taf-qrnas-smoke.$$"
    rm -rf "$tmp"
    mkdir -p "$tmp"
    trap 'rm -rf "$tmp"' 0 HUP INT TERM
    awk '
      /^ATOM/ {
        line = substr($0, 1, 21) "A" substr($0, 23)
        if (!seen++) {
          line = substr(line, 1, 54) "  0.00" substr(line, 61)
        }
        print line
        next
      }
      { print }
    ' "$QRNAS_FF_DIR/PDB/A.pdb" > "$tmp/input.pdb"
    cp /opt/qrnas/share/testdata/qrnas-smoke.conf "$tmp/config.txt"
    printf '%s\n' 'DISTANCE A/1/P A/1/OP1 1.4 1.6 10' > "$tmp/restraints.txt"
    (
      cd "$tmp"
      QRNA -P -i input.pdb -o refined.pdb -c config.txt -m restraints.txt >run.log 2>&1
    )
    test -s "$tmp/refined.pdb"
    grep -F 'Number of parallel threads: 2' "$tmp/run.log" >/dev/null
    grep -F 'Number of spring restraints:     1' "$tmp/run.log" >/dev/null
    grep -F 'Number of positional restraints: 1' "$tmp/run.log" >/dev/null
    grep -F 'Performing minimization step: 2.' "$tmp/run.log" >/dev/null
    grep -F 'Writing PDB file: refined.pdb' "$tmp/run.log" >/dev/null
    grep -F 'Number of molecules (chains) read: 1' "$tmp/run.log" >/dev/null
    grep '^ATOM' "$tmp/refined.pdb" >/dev/null
    ;;
  *)
    printf '%s\n' 'usage: qrnas-smoke.sh identity|refinement' >&2
    exit 2
    ;;
esac
