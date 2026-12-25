#!/usr/bin/env python3
"""Check the three resource requests that previously blocked character loading.

Run against a test instance, optionally once with upstream enabled and again
with it disabled to verify that its saved cache remains available offline.
"""
import argparse
import struct
import urllib.request
import zlib

PATHS = (
    "image/bomb/blastOut/blastOut121.swf",
    "image/bomb/crater/121/craterBrink.png",
    "image/equip/f/head/head13/1/game.png",
)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--base", default="http://127.0.0.1:16400")
    args = parser.parse_args()
    for path in PATHS:
        url = args.base.rstrip("/") + "/resource/" + path
        with urllib.request.urlopen(urllib.request.Request(url, method="HEAD"), timeout=70) as response:
            assert response.status == 200, path
        with urllib.request.urlopen(url + "?lv=resource-check", timeout=70) as response:
            assert response.status == 200, path
            data = response.read()
            length = response.headers.get("Content-Length")
            if length:
                assert len(data) == int(length), path
        if path.endswith(".png"):
            assert data.startswith(b"\x89PNG\r\n\x1a\n"), path
            assert all(struct.unpack(">II", data[16:24])), path
        else:
            assert data[:3] in (b"CWS", b"FWS"), path
            body = zlib.decompress(data[8:]) if data[:3] == b"CWS" else data[8:]
            assert len(body) + 8 == int.from_bytes(data[4:8], "little"), path
        print("PASS", path, len(data), "bytes")

if __name__ == "__main__":
    main()
