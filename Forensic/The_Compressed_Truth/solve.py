#!/usr/bin/env python3
"""Recover answers for HTB 'The Compressed Truth' from 7-Zip registry traces."""

import argparse
import ntpath
import tempfile
import zipfile
from pathlib import Path


DEFAULT_ZIP = Path(__file__).resolve().parents[1] / "a245ade4-851f-4e47-8d4e-be53d1b81cd4-1784201538.zip"


def decode_multi_sz(value):
    if isinstance(value, str):
        return [value]
    text = value.decode("utf-16le", errors="ignore")
    return [item for item in text.split("\x00") if item]


def timestamp(key):
    return key.timestamp().strftime("%Y-%m-%d %H:%M:%S")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("evidence", nargs="?", type=Path, default=DEFAULT_ZIP, help="Evidence ZIP containing registry hives")
    args = parser.parse_args()

    try:
        from Registry import Registry
    except ImportError as exc:
        raise SystemExit("Missing dependency: install python-registry (e.g. pip install python-registry in a venv)") from exc

    with tempfile.TemporaryDirectory(prefix="compressed_truth_") as tmpdir:
        with zipfile.ZipFile(args.evidence) as archive:
            archive.extractall(tmpdir)

        ntuser = Path(tmpdir) / "C" / "Users" / "vmarr" / "NTUSER.DAT"
        hive = Registry.Registry(str(ntuser))

        extraction = hive.open(r"Software\7-Zip\Extraction")
        fm = hive.open(r"Software\7-Zip\FM")
        compression = hive.open(r"Software\7-Zip\Compression")

        extraction_paths = decode_multi_sz(extraction.value("PathHistory").value())
        folder_history = decode_multi_sz(fm.value("FolderHistory").value())
        copy_history = decode_multi_sz(fm.value("CopyHistory").value())
        arc_history = decode_multi_sz(compression.value("ArcHistory").value())

        tool_path = extraction_paths[0]
        tool_name = ntpath.basename(tool_path.rstrip("\\/"))
        archive_path = arc_history[0]
        archive_name = ntpath.basename(archive_path)
        archive_enumerations = [path for path in folder_history if ".zip\\" in path.lower()]
        deepest_archive_folder = max(archive_enumerations, key=len)
        master_store_folder = next(path for path in folder_history if "ShardKeepass_FirstMark" in path)
        final_7zip_folder = fm.value("PanelPath0").value()

        answers = [
            ("Tool name", tool_name),
            ("Tool extracted", timestamp(extraction)),
            ("Deepest archive folder", deepest_archive_folder),
            ("Staging folder", copy_history[0]),
            ("Exfil archive name", archive_name),
            ("Master store folder", master_store_folder),
            ("Final 7-Zip folder", final_7zip_folder),
        ]

        for label, answer in answers:
            print(f"[+] {label}: {answer}")


if __name__ == "__main__":
    main()
