qrnas 0.3.2-r1

Purpose:
  Fine-grained energy minimization and restraint-guided refinement of existing
  RNA, DNA, hybrid, chimeric, and modified-nucleotide PDB structures.

Upstream command:
  QRNA

Usage:
  taf-qrnas QRNA
  taf-qrnas QRNA -i INPUT.pdb -o REFINED.pdb
  taf-qrnas QRNA -i INPUT.pdb -o REFINED.pdb -c CONFIG.txt
  taf-qrnas QRNA -i INPUT.pdb -o REFINED.pdb -m RESTRAINTS.txt
  taf-qrnas QRNA -i INPUT.pdb -o REFINED.pdb -P
  taf-qrnas -- -i INPUT.pdb -o REFINED.pdb

Upstream options:
  -i FILE    Input nucleic-acid structure in PDB format.
  -o FILE    Output PDB path.
  -c FILE    QRNAS configuration file.
  -m FILE    Base-pair and distance-restraints file.
  -P         Use occupancy and B-factor positional restraints.

Configuration highlights:
  NSTEPS       Maximum minimization steps.
  WRITEFREQ    Output checkpoint frequency.
  TRAJECTORY   Write numbered checkpoints when set to 1.
  NUMTHREADS   pthread count; only electrostatics is parallelized.
  USEBORN      Enable generalized Born implicit solvent.
  ELECTR       Enable electrostatic interactions.
  VDW          Enable van der Waals interactions.
  HBONDS       Enable hydrogen-bond terms.
  SSDETECT     Detect secondary structure automatically.
  SSCONSTR     Apply detected secondary-structure constraints.
  RESTRFILE    Restraints file path.

Examples:
  taf-qrnas QRNA -i model.pdb -o model_refined.pdb
  taf-qrnas QRNA -i model.pdb -o model_refined.pdb -c qrnas.conf
  taf-qrnas QRNA -i model.pdb -o model_refined.pdb -m restraints.txt

Inputs and outputs:
  Command-line -i, -o, and -m override conflicting paths in CONFIG.txt.
  With TRAJECTORY 0, QRNAS overwrites the selected output at WRITEFREQ.
  With TRAJECTORY 1, QRNAS writes numbered checkpoint PDB files.
  Progress and energies are printed to the console; redirect them for a log.

Forcefield and platform:
  The complete QRNAS forcefield is bundled; no database download or mount is
  required. QRNAS_FF_DIR is preset to /opt/qrnas/share/forcefield.
  Native linux/amd64 and linux/arm64 images are provided. This is CPU-only.

Important upstream behavior:
  QRNAS has no dedicated --help or --version option. Run taf-qrnas QRNA with
  no arguments for its usage banner. That banner says version 0.3 even for the
  official v0.3.2 source used here. Input failures may still exit with status
  zero, so verify the output PDB and inspect the run log.

Boundaries:
  QRNAS refines an existing 3D model. It does not predict structure from
  sequence, replace full AMBER molecular dynamics, or validate model quality.
  Better local geometry does not guarantee lower RMSD to the native structure.

Bundled references:
  Example config:     /opt/qrnas/share/examples/configfile.txt
  Example restraints: /opt/qrnas/share/examples/restraints.txt
  Upstream README:    /opt/qrnas/share/doc/qrnas/README.md
  Upstream license:   /opt/qrnas/share/doc/qrnas/LICENSE.upstream
  Source provenance:  /opt/qrnas/share/doc/qrnas/source.txt

Documentation:
  https://github.com/sunandanmukherjee/QRNAS/blob/v0.3.2/README.md

Wrapper options:
  taf-qrnas --help       Show this TAFFISH help.
  taf-qrnas --version    Show TAFFISH wrapper version.
  taf-qrnas --compile    Compile the TAFFISH wrapper.
  taf-qrnas -- -i ...    Pass option-leading arguments to default QRNA.

License and citation:
  TAFFISH packaging: Apache-2.0. Upstream QRNAS: GPL-3.0-or-later.
  Cite Stasiewicz et al., BMC Structural Biology 19:5 (2019),
  doi:10.1186/s12900-019-0103-1.
