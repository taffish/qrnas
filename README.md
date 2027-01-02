# QRNAS

QRNAS refines three-dimensional structures of RNA, DNA and nucleic acid hybrids.

QRNAS is developed by the [QRNAS project](https://genesilico.pl/index.php/software/stand-alone/qrnas). [TAFFISH](https://taffish.com) maintains this package and its container images.

> If you find TAFFISH useful in your research, please [cite our paper](https://doi.org/10.1093/bioinformatics/btag825).

**TAFFISH Tool** · `qrnas` · `0.3.2-r1`

📖 **Documentation** — Find installation instructions and package help on [TAFFISH Hub](https://taffish.github.io/en/apps/qrnas/0.3.2-r1/).\
📦 **Container images** — Available on [Docker Hub](https://hub.docker.com/r/taffish/qrnas) and [GHCR](https://github.com/taffish/qrnas/pkgs/container/qrnas).

**[Installation](#installation) · [Quick Start](#quick-start) · [Usage](#usage) · [Inputs and Outputs](#inputs-and-outputs) · [Technical Details](#technical-details) · [Citation](#license-and-citation)**

## What's Included

QRNAS 0.3.2 provides the CPU-only `QRNA` command for refining existing 3D nucleic acid models. The complete force field is bundled and configured. The upstream usage banner shortens the version to 0.3.

## Installation

New to TAFFISH? [Install TAFFISH](https://github.com/taffish/taffish-docs/blob/main/en/quick-start.en.md#install-taffish) and prepare a supported container backend first.

Container platforms: `linux/amd64`, `linux/arm64`.

```sh
taf update
taf install qrnas 0.3.2-r1
```

## Quick Start

Use a nucleic acid structure in PDB format (`input.pdb`) and a fresh output path.

```sh
taf-qrnas-v0.3.2-r1 QRNA -i input.pdb -o refined.pdb
```

Check `refined.pdb` for the output structure and the terminal for progress and energy values.

## Usage

Show the upstream usage banner. QRNAS has no dedicated help option, so run its
command without arguments:

```sh
taf-qrnas QRNA
```

Refine a PDB structure with default parameters:

```sh
taf-qrnas QRNA -i input.pdb -o refined.pdb
```

Use a configuration file:

```sh
taf-qrnas QRNA -i input.pdb -o refined.pdb -c qrnas.conf
```

Add explicit restraints or enable positional restraints from PDB occupancy and
B-factor fields:

```sh
taf-qrnas QRNA -i input.pdb -o refined.pdb -m restraints.txt
taf-qrnas QRNA -i input.pdb -o refined.pdb -P
```

The default command can also receive option-leading arguments after the
TAFFISH separator:

```sh
taf-qrnas -- -i input.pdb -o refined.pdb -c qrnas.conf
```

### Command Mode

The two-line TAFFISH wrapper calls `QRNA` by default. Explicit command mode is
recommended in documentation because every useful upstream invocation begins
with an option:

```sh
taf-qrnas QRNA -i input.pdb -o refined.pdb
```

`taf-qrnas --help` and `taf-qrnas --version` describe the TAFFISH wrapper.
They do not invoke an upstream QRNAS help/version option.

### TAFFISH help

```sh
taf-qrnas-v0.3.2-r1 --help
```

See [this release on TAFFISH Hub](https://taffish.github.io/en/apps/qrnas/0.3.2-r1/) for the original help and, where available, structured guides, parameters and command previews.

## Inputs and Outputs

### Inputs

| Input | Meaning | Notes |
| --- | --- | --- |
| `-i FILE` | input nucleic-acid structure | PDB format |
| `-c FILE` | QRNAS configuration | can also define input, output, restraints, minimization, and threading parameters |
| `-m FILE` | explicit restraints | supports canonical `BASEPAIR` and atom-pair `DISTANCE` records |
| `-P` | positional restraints | reads restraint information from PDB occupancy and B-factor fields |

Command-line `-i`, `-o`, and `-m` values override conflicting file paths from
the configuration file. The upstream example files are available at
`/opt/qrnas/share/examples/configfile.txt` and
`/opt/qrnas/share/examples/restraints.txt` inside the container.

### Outputs

`-o FILE` selects the output PDB path. With `TRAJECTORY 0`, QRNAS overwrites
that path at each `WRITEFREQ` checkpoint. With `TRAJECTORY 1`, it writes
numbered checkpoint files. Without `-o`, QRNAS derives an output name from the
input PDB. Progress and energy values are written to the console, so redirect
stdout and stderr when a persistent run log is needed.

## Technical Details

Release: [v0.3.2-r1](https://github.com/taffish/qrnas/tree/v0.3.2-r1) · [Package manifest](https://github.com/taffish/qrnas/blob/7b11f17658e4a1a03bff6f00fa6dd718ffa8df0a/taffish.toml) · Image: `ghcr.io/taffish/qrnas:0.3.2-r1`

<details>
<summary>Package overview</summary>

`qrnas` packages [QRNAS](https://github.com/sunandanmukherjee/QRNAS) for
TAFFISH. QRNAS performs fine-grained energy minimization and restraint-guided
refinement of nucleic-acid three-dimensional structures.

Package identity:

- name: `qrnas`
- command: `taf-qrnas`
- kind: `tool`
- version: `0.3.2-r1`
- container image: `ghcr.io/taffish/qrnas:0.3.2-r1`
- default upstream command: `QRNA`
- TAFFISH app license: Apache-2.0
- upstream license: GPL-3.0-or-later
- upstream release: `v0.3.2`

</details>

<details>
<summary>What This App Packages</summary>

The image builds the official `v0.3.2` source as a portable static executable
with pthread support and provides the upstream `QRNA` command. The complete
version-matched QRNAS forcefield is installed under
`/opt/qrnas/share/forcefield`, and the container sets `QRNAS_FF_DIR`
automatically.

The image also retains the upstream README, example configuration and
restraints files, GPL license, source provenance, and verified source archive.
No TAFFISH-specific analysis wrapper changes QRNAS arguments or outputs.

</details>

<details>
<summary>Scope</summary>

This app supports the upstream QRNAS feature surface:

- RNA, DNA, chimeric, and hybrid nucleic-acid PDB structures
- the modified AMBER-derived forcefield, including upstream parameters for
  107 modified nucleotides
- default or configuration-file-driven minimization
- explicit base-pair and distance restraints through a restraints file
- dot-bracket secondary-structure restraints and PDB occupancy/B-factor based
  positional restraints
- pthread execution through `NUMTHREADS`; upstream currently parallelizes only
  electrostatic calculations
- native `linux/amd64` and `linux/arm64` images

</details>

<details>
<summary>Forcefield, Resources, and Platform</summary>

No external database, model download, or forcefield mount is required. The
complete upstream forcefield is bundled and `QRNAS_FF_DIR` points to it. User
PDB, configuration, and restraint files remain ordinary working-directory
inputs.

This is a CPU image. It is compiled in upstream parallel mode on both declared
architectures, but only electrostatic calculations use pthreads. Set
`NUMTHREADS` in the QRNAS configuration file; choose a value appropriate for
the CPUs made available to the container.

</details>

<details>
<summary>Boundaries</summary>

QRNAS refines an existing three-dimensional model. It does not predict a
structure from sequence, perform secondary-structure prediction, replace a
general AMBER molecular-dynamics installation, or provide independent model
quality validation. The QRNAS paper also cautions that improved local geometry
does not guarantee a systematic improvement in RMSD to the native structure.

The image preserves upstream behavior, including its unusual CLI contract:
unknown options print the usage banner, and many input errors still return exit
status zero. Workflows should therefore verify expected output PDB files and
inspect logs instead of relying only on the process exit code.

The upstream binary banner reports `version 0.3`; it does not expose the full
release patch number. This app's `0.3.2` identity is fixed by the official
`v0.3.2` tag, commit `2cb1e0ddcfebbe9d649356d5e1ed34cfd553dccf`, and source
SHA-256 recorded in the image.

</details>

<details>
<summary>Reproducibility</summary>

- upstream repository: <https://github.com/sunandanmukherjee/QRNAS>
- upstream release: <https://github.com/sunandanmukherjee/QRNAS/releases/tag/v0.3.2>
- upstream manual: <https://github.com/sunandanmukherjee/QRNAS/blob/v0.3.2/README.md>
- source SHA-256:
  `b6b76d00d7f95eecbcebced482ae9d7e03ec8732a5b0152bb9e999038bfa08fd`
- image provenance: `/opt/qrnas/share/doc/qrnas/source.txt`
- corresponding source: `/opt/qrnas/share/source/QRNAS-v0.3.2.tar.gz`

</details>

<details>
<summary>Testing</summary>

Independent offline smoke cases verify:

- the upstream `version 0.3` banner plus exact `v0.3.2` source provenance
- the executable, forcefield roots, upstream license, and corresponding source
- a real two-step PDB refinement using the bundled adenine fixture,
  configuration parsing, forcefield lookup, distance and positional restraints,
  output writing, and two pthreads
- static executable identity in the minimal shell runtime

These tiny tests establish package integrity and a core execution path. They do
not replace validation on production structures, every modified residue,
complex restraints, long minimizations, or scientific quality benchmarks.

</details>

## License and Citation

TAFFISH packaging: `Apache-2.0`.

Upstream license information: GPL-3.0-or-later.

TAFFISH app packaging is Apache-2.0. QRNAS source, binary, and forcefield are
distributed under GPL-3.0-or-later according to upstream; its license and exact
source archive are retained in the image.

Research using QRNAS should cite:

Stasiewicz J, Mukherjee S, Nithin C, Bujnicki JM. QRNAS: software tool for
refinement of nucleic acid structures. BMC Structural Biology. 2019;19:5.
doi: [`10.1186/s12900-019-0103-1`](https://doi.org/10.1186/s12900-019-0103-1).

### Citing TAFFISH

Han K et al. [TAFFISH: shell-native command-level reproducibility for bioinformatics](https://doi.org/10.1093/bioinformatics/btag825). *Bioinformatics*. 2026;42(12):btag825.
