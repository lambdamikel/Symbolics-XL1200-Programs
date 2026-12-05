#!/bin/sh
# Builds the distribution files in dist/ from the programs' repositories, at the
# commits in programs.txt, and their binaries compiled on a Lisp machine:
#
#   ./build.sh PACKS [NAME...]        e.g.  ./build.sh ~/packs gened visco
#
# PACKS is a local directory with NAME.pack for each program: its compiled
# files, packed on the machine by tools/pack-binaries.lisp (see README.md,
# "Rebuilding the distributions").  Without NAMEs, all programs are built.
#
# For each program, build.sh checks out the commit, lays the files out as the
# program's genera-upload.sh copies them to the machine (genera-upload.sh
# --stage), adds the binaries, and writes dist/NAME.dist with distfile.py of
# the XL1200 core, to SYS:CONTRIBUTED;NAME;.  The sources get the commit's
# date and the binaries an hour more, so that a loader finds the binaries
# newer than their sources and doesn't compile again.
set -e
PACKS=$(cd "${1:?usage: $0 PACKS [NAME...]}" && pwd); shift
HUB=$(cd "$(dirname "$0")" && pwd)
BUILD=$HUB/build
CORE_REPO=https://github.com/MiSTer-devel/Symbolics-XL1200_MiSTer.git
CORE_COMMIT=582b299
mkdir -p "$BUILD" "$HUB/dist"

checkout() {   # checkout REPOSITORY COMMIT DIRECTORY
  [ -d "$3/.git" ] || git clone -q "$1" "$3"
  git -C "$3" cat-file -e "$2^{commit}" 2>/dev/null || git -C "$3" fetch -q origin
  git -C "$3" -c advice.detachedHead=false checkout -q "$2"
}

checkout "$CORE_REPO" "$CORE_COMMIT" "$BUILD/core"
DISTFILE=$BUILD/core/tools/distfile.py

grep -v '^#' "$HUB/programs.txt" | while read -r name repo commit stage title; do
  [ -n "$name" ] || continue
  if [ $# -gt 0 ]; then
    case " $* " in *" $name "*) ;; *) continue ;; esac
  fi
  echo "== $name: $repo $commit"
  checkout "https://github.com/$repo.git" "$commit" "$BUILD/repos/$name"
  src=$BUILD/repos/$name
  out=$BUILD/stage/$name
  rm -rf "$out"; mkdir -p "$out"
  case "$stage" in
    *.sh) sh "$src/$stage" --stage "$out" >/dev/null ;;
    *)    cp "$src/$stage" "$out/$(basename "$stage" | tr 'A-Z' 'a-z')" ;;
  esac
  date=$(git -C "$src" log -1 --format=%ct)
  find "$out" -type f -exec touch -d "@$date" {} +
  python3 "$HUB/tools/unpack-binaries.py" "$PACKS/$name.pack" "$out" >/dev/null
  # only the binaries of the sources here, of any type (VISCO compiles
  # sqd/def1.sqd); the machine's directory may have more
  find "$out" -type f -name '*.ibin' | while read -r f; do
    keep=
    for source in "${f%.ibin}".*; do
      case "$source" in *.ibin) ;; *) keep=1 ;; esac
    done
    [ -n "$keep" ] || rm "$f"
  done
  find "$out" -type f -name '*.ibin' -exec touch -d "@$((date + 3600))" {} +
  python3 "$DISTFILE" make "$HUB/dist/$name.dist" "$title" \
    "$out=SYS:CONTRIBUTED;$(echo "$name" | tr 'a-z' 'A-Z');=$(echo "$name" | tr 'a-z' 'A-Z')"
done
