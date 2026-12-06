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

New to the machine? The [XL1200 MiSTer Tutorial](#xl1200-mister-tutorial) below
explains how to start Genera, the Lisp Listener, the mouse and the keys, the
documentation, the editor, files, and how to stop it.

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

## XL1200 MiSTer Tutorial

This is for readers who know Common Lisp but have never sat at a Lisp machine.
The core's [README](https://github.com/MiSTer-devel/Symbolics-XL1200_MiSTer)
explains how to set up the MiSTer, the disk image and the network; this section
is about working with the machine. Keys go by their Symbolics names, with the
PC key in parentheses; the core's [keyboard
page](https://github.com/MiSTer-devel/Symbolics-XL1200_MiSTer/blob/master/docs/keyboard.md)
has the whole map.

### Starting Genera

1. Start XL1200 from the MiSTer's Computer menu. The machine's boot monitor,
   the FEP (front-end processor), answers with `FEP Command:`.
2. Type `Hello`. It runs `FEP7:>Hello.boot`, which prepares the machine and
   sets its network address.
3. Type `Boot`. It runs `FEP7:>Boot.boot`, which loads the Genera world from
   the disk and starts it.
4. When Genera is up, type `Login Lisp-Machine` in the Lisp Listener. Log in
   before you compile files or connect by FTP.
5. For big programs (MiDeLoRa, DLMAPS), start the garbage collector for
   short-lived objects: `Start GC :Ephemeral Yes :Dynamic No`. Genera doesn't
   collect the rest, and each large compilation leaves several megawords
   behind: after two or three, boot again, or Genera stops with "Out of paging
   space".

The big window is the Lisp Listener. Under it, the mouse documentation line
says what each mouse button would do where the pointer is: `L:` left, `M:`
middle, `R:` right. Under that, the status line shows the date and time, the
user, the current package, and what the selected program is doing: `User
Input` while it waits for you, `Run` while it computes. Genera 8.3 doesn't take
dates after 1999, so the clock runs 28 years back: 2026 shows as 1998.

### The Lisp Listener

At `Command:` you type Genera commands or Lisp:

- Commands are words with arguments, e.g. `Show Directory XL1200:>lispm>*.*`,
  `Show File`, `Edit File`, `Load File`, `Compile File`, `Copy File`,
  `Delete File`. Help (F9) shows what can come next, and Complete (F8)
  completes a command or a file name.
- A line that starts with `(` is Lisp: `(+ 1 2)`. On the PC keyboard, `(` and
  `)` are the `[` and `]` keys, as on the Symbolics keyboard, which has keys of
  its own for them; `|` is Insert.
- Output is mouse-sensitive: the documentation line shows what a click on it
  does.
- After an error, the debugger lists what you can do. Abort (F6) goes back to
  `Command:`.

### The mouse

The mouse documentation line always says what the buttons would do where the
pointer is; read it before you click.

- Left (L) selects or does the obvious thing with what is under the pointer,
  e.g. a command, a file name, a button.
- Right (R) is the context menu: the commands that apply to what is under the
  pointer (the line says `R: Menu`).
- Shift and right (sh-R), or right twice, is the System menu: start programs,
  select, create, move and reshape windows.
- Middle (M) does a second, less common thing; the line says which.

### Keys

| Symbolics key | PC key | What it does |
|---|---|---|
| Select | F1 | Followed by a letter: go to a program (see below) |
| Function | F3 | Followed by a key: a system function (see below) |
| Abort | F6 | Throws away what you are typing, or stops a command that waits for input |
| c-Abort | Control-F6 | Stops a running computation, e.g. a long Tangram search |
| m-Abort | Left Alt-F6 | Aborts all the way, out of nested debuggers too |
| Help | F9 | What you can type now |
| Complete | F8 | Completes commands and file names |
| End | End | Ends input, e.g. confirms a dialog |
| Rubout | Backspace | Deletes the character before the cursor |
| Meta, Super, Hyper | Left Alt, Windows key, Menu key | Modifiers, like Control |

Select keys (F1, then the letter):

- L: Lisp Listener. E: Zmacs, the editor. D: Document Examiner, Genera's
  manuals. P: Peek (processes, memory, network). I: Inspector. X: Flavor
  Examiner. F: File System Operations. T: Terminal (telnet). M: Zmail. C:
  Converse (messages). N: Notifications. Q: Frame-Up.
- This repository's programs, once loaded: V: GenEd. Y: the Petri net editor.
  R: VISCO. 7: the Tangram solver.
- Select Help (F1 F9) lists them all. With Control on the letter (F1,
  Control-L), Select starts a new copy of the program instead of going back to
  the one you had.

Function keys (F3, then the key):

- Function Help (F3 F9) lists them all.
- Function Refresh (F3 Home) redraws the screen.
- Function S (F3 S) goes back to the window you used before. Function 0 S (F3
  0 S) goes to a window that wants attention, e.g. a background program that
  had an error or prints something.
- Function C (F3 C) switches between black on white and white on black.

### Looking things up: the Document Examiner

Genera's manuals, the whole Symbolics documentation set, are on the machine as
hypertext. Concordia is the system they were written with; the Document
Examiner is the reader.

- Select D opens it. The big pane on the left shows a topic; on the right are
  the Current Candidates (topics found) and your Bookmarks; at the bottom are
  its commands, as a menu and a command line.
- `Show Candidates` with a word lists the topics that mention it, e.g.
  `Show Candidates select key`; click one to read it. `Show Documentation`
  with a topic name shows that topic (Complete, F8, completes topic names).
- In the text, topic names are links: click them. The topics you read are
  listed under Bookmarks, so you can go back to them.
- Help (F9) lists the Document Examiner's commands; `Document Examiner
  Documentation` explains it.
- In a Lisp Listener, `Show Documentation` with a topic shows it right there.

### The editor: Zmacs

Zmacs is the Lisp machine's Emacs. Select E or `Edit File
XL1200:>lispm>foo.lisp` opens it. Control is the PC's Control, Meta is the
left Alt.

- Control-X Control-F opens a file, Control-X Control-S saves, Meta-X runs a
  command by name.
- Rubout (Backspace) deletes the character before the cursor.
- Abort (F6) cancels what Zmacs is asking for at the bottom of the screen, e.g.
  a file name. Control-G beeps and cancels a half-typed key sequence, like a
  Control-X with nothing after it yet. End finishes an answer at the bottom.
- In a Lisp buffer, Control-Shift-A shows the argument list of the function at
  the cursor, and Control-Shift-D its documentation.
- Help (F9) explains Zmacs's commands and keys.
- To leave, press Select L (or another Select key): Zmacs keeps its buffers,
  and Select E brings them back. Control-Z is Zmacs's Quit ("Return from the
  top-level edit").

### Files

- `XL1200:>lispm>mike.tan` is the file `mike.tan` in the directory `>lispm>`
  on the host `XL1200`; `>` separates directories, and `>lispm>` is the home
  directory of `Lisp-Machine`. Each save makes a new version (`mike.tan.1`,
  `mike.tan.2`, ...); without a version, a pathname means the newest.
- `SYS:CONTRIBUTED;TANGRAM;` is a logical pathname: it stands for
  `>sys>contributed>tangram>`, where the programs of this repository go.
- Files from a PC go over FTP, in active mode (`curl -P -`), as `lisp-machine`,
  with password `x`. Log in at the console first: an FTP connection made
  earlier hangs until you press Function 0 S at the console.
  - A text file: `curl -P - -B --crlf --limit-rate 64k -u lisp-machine:x -T
    foo.lisp "ftp://<address>/%3Elispm%3Efoo.lisp"`. Send text in ASCII mode
    (`-B`): Genera decides between text and binary by how a file was written,
    and Load and the editor don't take a text file written as binary.
  - A binary file, e.g. a distribution: the same without `-B --crlf`.
  - Back to the PC: `curl -P - -B -u lisp-machine:x
    "ftp://<address>/%3Elispm%3Efoo.lisp" | tr -d '\r'`. Genera's compiled
    files (`.ibin`) have 16-bit bytes, which its FTP server doesn't send.
  - Go easy on FTP: during the ports, with the core of December 2026, Genera
    stopped at about the 92nd FTP connection since boot, and fast uploads made
    it stop sooner. Keep the rate down, as above, and boot again after about
    70 connections.

### Stopping

- In a Lisp Listener, type `Halt Machine`, then `Yes`. Genera stops, the
  screen shows "Lisp stopped itself" and `FEP Command:`, and the status line
  says `Machine Halt`. Now you can switch the MiSTer off or change cores; the
  core writes to the disk image, so do this first. At the FEP prompt,
  `Continue` goes back to Genera where you were.
- Menu, Control and F3 together, the Symbolics h-c-Function, stop Genera from
  anywhere, in the same way.
- If Genera stops by itself (`Lisp stopped itself` and `FEP Command:` at the
  top of the screen), type `Hello` and `Boot` to start it again. If the FEP
  doesn't understand them, first clear its input line with Backspace.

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
