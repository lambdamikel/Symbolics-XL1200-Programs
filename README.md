# Symbolics XL1200 Programs

Six of my Common Lisp and CLIM programs from 1996 to 2005, ported in 2026 to
Genera 8.3 and its CLIM 2.0, the operating system of the Symbolics Lisp
machines. They were tested on the [Symbolics XL1200 core for the MiSTer
FPGA](https://github.com/MiSTer-devel/Symbolics-XL1200_MiSTer), and should work on
a real XL1200 or another Ivory machine with Genera 8.3 and CLIM.

This repository has a ready-to-install distribution of each program: its sources
and the compiled files, in the format of Genera's `Restore Distribution`
command. The sources, and what the port to Genera needed, are in each program's
own repository.

| Program | What it is | Written | Distribution | Start |
|---|---|---|---|---|
| [GenEd](https://github.com/lambdamikel/GenEd) | An editor for visual languages with generic semantics, defined by Description Logics | 1996 | [`dist/gened.dist`](dist/gened.dist) | Select V |
| [Petri net editor](https://github.com/lambdamikel/PetriNets-CLIM-Demo) | A small Petri net editor and simulator, the running example of a CLIM lecture | 2003 | [`dist/petri.dist`](dist/petri.dist) | Select Y |
| [VISCO](https://github.com/lambdamikel/VISCO) | A visual spatial query language for city maps | 1997–1998 | [`dist/visco.dist`](dist/visco.dist) | Select R |
| [MiDeLoRa](https://github.com/lambdamikel/MiDeLoRa) | A framework for building Description Logic reasoners | 2003–2005 | [`dist/midelora.dist`](dist/midelora.dist) | Lisp Listener |
| [DLMAPS](https://github.com/lambdamikel/DLMAPS) | Ontology-based spatial queries to digital city maps | 2003–2005 | [`dist/dlmaps.dist`](dist/dlmaps.dist) | `(fcl-user::dlmaps-demo)` |
| [Tangram solver](https://github.com/lambdamikel/Common-Lisp-Tangram-Solver) | A solver for Tangram and other geometric tiling puzzles, with a problem editor | 2003 | [`dist/tangram.dist`](dist/tangram.dist) | Select 7 |

![GenEd on Genera 8.3: the petri4 scene, with the topological relations from the Spatial menu in the info pane](pics/gened.png)

*GenEd: a Petri net scene with the topological relations between its objects.*

![The Petri net editor on Genera 8.3, after Activate Transition](pics/petri.png)

*The Petri net editor.*

![VISCO's inspector after running the Picnic2 query: three matches, one shown in close-up and on the map](pics/visco.png)

*VISCO: the matches of a query, and where they are on the map.*

![MiDeLoRa on Genera 8.3 in a Lisp Listener](pics/midelora.png)

*MiDeLoRa: Description Logic reasoning in a Lisp Listener.*

![DLMAPS: an answer of query q7 in the Result Inspector](pics/dlmaps.png)

*DLMAPS: a stream that flows from a residential area into a pond in a park.*

![The Tangram solver on Genera 8.3: a solution of the first problem of megaproblem.tan](pics/tangram.png)

*The Tangram solver: a solution of a seven-tile problem, found in about 15 minutes.*

![The Tangram solver on Genera 8.3: a problem made on the XL1200, solved there](pics/tangram-2.png)

*A problem made and saved on the XL1200, solved there in about 10 minutes.*

![The Tangram solver on Genera 8.3: the bat problem with one of its solutions and its known solutions](pics/tangram-3.png)

*The bat problem with one of its solutions; the Known Solutions pane lists the solutions stored with it.*

## Installing a program

1. Copy the distribution file to the machine, as a binary file. Over FTP, for
   example to the home directory of the `Lisp-Machine` user:

       curl -P - -u lisp-machine:x -T dist/gened.dist "ftp://<address>/%3Elispm%3Egened.dist"

2. In a Lisp Listener, after `Login Lisp-Machine`:

       Restore Distribution :Use Disk Yes

   and give it the file, `XL1200:>lispm>gened.dist` (with your machine's
   name). It puts the files in `SYS:CONTRIBUTED;GENED;`, which is
   `>sys>contributed>gened>` on the machine's file system.

3. Load and start the program:

   | Program | In a Lisp Listener |
   |---|---|
   | GenEd | `Load File SYS:CONTRIBUTED;GENED;SRC;GENED-GENERA-SYSDCL.LISP`, then `(fcl-user::load-gened)`. Select V starts GenEd. |
   | Petri net editor | `Load File SYS:CONTRIBUTED;PETRI;PETRI-GENERA.IBIN`. Select Y starts the editor. |
   | VISCO | `Load File SYS:CONTRIBUTED;VISCO;VISCO-GENERA-SYSDCL.LISP`, then `(fcl-user::load-visco)`. Select R starts VISCO and its map viewer. |
   | MiDeLoRa | `Start GC :Ephemeral Yes :Dynamic No`, `Load File SYS:CONTRIBUTED;MIDELORA;MIDELORA-GENERA-SYSDCL.LISP`, then `(fcl-user::load-midelora :to "prover;abox-queries3")`. |
   | DLMAPS | `Start GC :Ephemeral Yes :Dynamic No`, `Load File SYS:CONTRIBUTED;DLMAPS;DLMAPS-GENERA-SYSDCL.LISP`, then `(fcl-user::load-dlmaps)` (about ten minutes), then `(fcl-user::dlmaps-demo)`. |
   | Tangram solver | `Load File SYS:CONTRIBUTED;TANGRAM;TANGRAM-GENERA-SYSDCL.LISP`, then `(fcl-user::load-tangram)`. Select 7 starts Tangram (making its tile set takes about four minutes). Set Show Thinking and All Solutions to No before Solve!. Making a problem from an arrangement of tiles (Problem) takes about a minute, without a sign of progress. |

   Each program's repository says what to do then: GenEd's scenes, VISCO's
   queries, MiDeLoRa's examples, DLMAPS's map and queries, Tangram's problems.

The loaders find the program in the directory they were loaded from, so a
program can also be restored or copied somewhere else. They compile a file when
its source is newer than its binary, or when it has no binary of the machine's
type.

Load one program per boot: GenEd, VISCO, DLMAPS and Tangram each patch the same
CLIM method in their own way.

### Open Genera

The distributions should also work on Open Genera (Genera 8.5 on a virtual Lisp
machine), but this is untested. Its binaries have another type (`.vbin`), so the
loaders compile each program from its sources the first time.

## Rebuilding the distributions

`build.sh` builds `dist/` from the programs' repositories, at the commits in
`programs.txt`, and from their binaries compiled on a Lisp machine.

1. Copy a program's sources to the machine with its `genera-upload.sh` and
   compile them with its loader, as its repository describes.
2. Copy `tools/pack-binaries.lisp` to the machine, and pack the binaries into
   one file. Genera's FTP server doesn't send files of 16-bit bytes, like the
   `.ibin` files; the pack has 8-bit bytes:

       Compile File XL1200:>lispm>pack-binaries.lisp
       Load File XL1200:>lispm>pack-binaries.ibin
       (fcl-user::pack-binaries "XL1200:>lispm>gened>" "XL1200:>lispm>gened.pack")
       (fcl-user::source-checksums "XL1200:>lispm>gened>" "XL1200:>lispm>gened.sums")

3. Fetch `gened.pack` (binary) and `gened.sums` to a directory on the PC, for
   example `~/packs`, then

       ./build.sh ~/packs gened

   `tools/compare-sources.py build/stage/gened ~/packs/gened.sums` checks that
   the machine's sources are those of the commit.

`build.sh` uses `tools/distfile.py` of the [XL1200
core](https://github.com/MiSTer-devel/Symbolics-XL1200_MiSTer), which it
checks out to `build/`.

The port and this repository were done with Claude Code (Claude Opus 5.5),
which drove the machine over the network: typing at the Listener, reading
screenshots, and fixing what came up.
