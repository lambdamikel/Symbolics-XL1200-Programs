#!/usr/bin/env python3
"""Write the files of a pack made by pack-binaries.lisp back as files.

usage: unpack-binaries.py PACK DIRECTORY [TYPE]

Each file goes to DIRECTORY/its directory below the packed one/NAME.TYPE
(TYPE defaults to ibin), as 16-bit bytes, low byte first: the form that
distfile.py reads binary files in.  Prints the files and their sizes.
"""
import os, sys


def unpack(pack, directory, type_="ibin"):
    data = open(pack, "rb").read()
    i, count = 0, 0
    while i < len(data):
        end = data.index(b"\n", i)
        name = data[i:end].decode("ascii")
        i = end + 1
        end = data.index(b"\n", i)
        words = int(data[i:end])
        i = end + 1
        body = data[i:i + 2 * words]
        if len(body) != 2 * words:
            raise ValueError("%s: pack ends inside %s" % (pack, name))
        i += 2 * words
        path = os.path.join(directory, *name.split(">")) + "." + type_
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, "wb") as f:
            f.write(body)
        print("%8d %s" % (len(body), os.path.relpath(path, directory)))
        count += 1
    return count


if __name__ == "__main__":
    if len(sys.argv) not in (3, 4):
        sys.exit(__doc__)
    n = unpack(*sys.argv[1:])
    print("%d files" % n)
