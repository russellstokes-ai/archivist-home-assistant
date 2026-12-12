"""Transfer a checked Home Assistant package between repos using a small binary delta."""
import argparse
from pathlib import Path
import subprocess
import tempfile
import zipfile


def repack(source, destination, compression):
    # Normalise builder timestamps. The stored form lets bsdiff find matching bytes
    # in the executable regardless of their offsets or the archive's deflate stream.
    with zipfile.ZipFile(source) as src, zipfile.ZipFile(destination, "w") as dst:
        entries = sorted(src.infolist(), key=lambda item: item.filename)
        if len({e.filename for e in entries}) != len(entries):
            raise ValueError("Duplicate runtime package member")
        for entry in entries:
            out = zipfile.ZipInfo(entry.filename)
            out.create_system = entry.create_system
            out.external_attr = entry.external_attr
            dst.writestr(out, src.read(entry), compress_type=compression, compresslevel=6)


def transfer(mode, previous, patch, output, candidate):
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        base = root / "base" / "runtime.bin"
        base.parent.mkdir()
        repack(previous, base, zipfile.ZIP_STORED)
        if mode == "prepare":
            updated = root / "next" / "runtime.bin"
            updated.parent.mkdir()
            repack(candidate, updated, zipfile.ZIP_STORED)
            subprocess.run(["bsdiff", base, updated, patch], check=True)
            repack(updated, output, zipfile.ZIP_DEFLATED)
        else:
            rebuilt = root / "rebuilt.bin"
            subprocess.run(["bspatch", base, rebuilt, patch], check=True)
            repack(rebuilt, output, zipfile.ZIP_DEFLATED)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode", choices=("prepare", "apply"))
    parser.add_argument("previous", type=Path)
    parser.add_argument("patch", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("candidate", type=Path, nargs="?")
    args = parser.parse_args()
    if (args.mode == "prepare") != (args.candidate is not None):
        parser.error("Only prepare requires the candidate runtime archive")
    transfer(**vars(args))
