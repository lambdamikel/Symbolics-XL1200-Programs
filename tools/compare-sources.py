#!/usr/bin/env python3
"""Compare the sources of a staged program with the machine's checksums.

usage: compare-sources.py STAGED-DIRECTORY CHECKSUMS

CHECKSUMS is the file that SOURCE-CHECKSUMS (pack-binaries.lisp) wrote on the
machine.  Compares the staged files of the types that CHECKSUMS has (.lisp by
default).  Prints the files whose contents differ, and those that are only on
one side; exits with 1 if a staged file differs or isn't on the machine.
"""
import os, sys


def checksum(path):
    h = 0
    for b in open(path, "rb").read():
        if 33 <= b <= 126:
            h = (31 * h + b) % 16777216
    return h


def main(staged, sums):
    machine = {}
    # lines end in LF (an ASCII-mode FTP transfer) or Genera's Return (binary)
    for line in open(sums, "rb").read().replace(b"\x8d", b"\n").decode("latin-1").splitlines():
        if line.strip():
            h, path = line.split(" ", 1)
            machine[path.strip()] = int(h)
    types = {os.path.splitext(path)[1] for path in machine}
    local = {}
    for d, _, files in os.walk(staged):
        for f in files:
            p = os.path.join(d, f)
            if os.path.splitext(f.lower())[1] in types:
                local[os.path.relpath(p, staged).replace(os.sep, ">").lower()] = checksum(p)
    bad = 0
    for path in sorted(set(local) | set(machine)):
        if path not in machine:
            print("only staged:     " + path); bad += 1
        elif path not in local:
            print("only on machine: " + path)
        elif local[path] != machine[path]:
            print("differs:         " + path); bad += 1
    print("%d staged, %d on the machine, %d to fix" % (len(local), len(machine), bad))
    return 1 if bad else 0


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    sys.exit(main(*sys.argv[1:]))
