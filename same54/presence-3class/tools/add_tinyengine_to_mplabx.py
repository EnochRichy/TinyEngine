#!/usr/bin/env python3
"""Add the TinyEngine / ML sources and include dirs from user.cmake to the
MPLAB X project (SAME54_OV7670.X/nbproject/configurations.xml).

The CMake build (VS Code / MPLAB extension) takes these from
cmake/SAME54_OV7670/default/user.cmake; the MPLAB X IDE project has its own
list. CLOSE THE PROJECT IN MPLAB X FIRST: the IDE writes its in-memory copy
back over configurations.xml and would undo this edit.

Usage (from the vww0 folder):  python tools/add_tinyengine_to_mplabx.py [configurations.xml]
Safe to re-run: files and include dirs already present are skipped.
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
USER_CMAKE = ROOT / "cmake/SAME54_OV7670/default/user.cmake"
CONF = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "SAME54_OV7670.X/nbproject/configurations.xml"
FOLDER = "TinyEngine"

paths = re.findall(r'"\$\{SRC\}/([^"]+)"', USER_CMAKE.read_text(encoding="utf-8"))
srcs = [p for p in paths if p.endswith((".c", ".cpp"))]
incs = [p for p in paths if not p.endswith((".c", ".cpp"))]

raw = open(CONF, encoding="utf-8", newline="").read()
crlf = "\r\n" in raw
s = raw.replace("\r\n", "\n")

# 1) sources -> a "TinyEngine" logical folder under Source Files
existing = set(re.findall(r"<itemPath>\.\./src/([^<]+)</itemPath>", s))
new_srcs = [p for p in srcs if p not in existing]
anchor = re.search(r'<logicalFolder name="SourceFiles"[^>]*>\n', s)
if not anchor:
    sys.exit("SourceFiles logical folder not found")
if new_srcs:
    folder = (f'      <logicalFolder name="{FOLDER}" displayName="TinyEngine (from user.cmake)" projectFiles="true">\n'
              + "".join(f"        <itemPath>../src/{p}</itemPath>\n" for p in new_srcs)
              + "      </logicalFolder>\n")
    s = s[:anchor.end()] + folder + s[anchor.end():]

# 2) include dirs -> C (C32) and C++ (C32CPP) "extra-include-directories"
n_inc = 0
def add_incs(m):
    global n_inc
    cur = m.group(2).split(";") if m.group(2) else []
    add = ["../src/" + i for i in incs if "../src/" + i not in cur]
    n_inc += len(add)
    return m.group(1) + ";".join(cur + add) + m.group(3)
s, n_props = re.subn(r'(<property key="extra-include-directories"\s+value=")([^"]*)("/>)', add_incs, s)
if n_props < 2:
    sys.exit(f"expected C and C++ include properties, found {n_props}")

out = s.replace("\n", "\r\n") if crlf else s
if out != raw:
    open(CONF, "w", encoding="utf-8", newline="").write(out)
print(f"{CONF.name}: added {len(new_srcs)} source files, {n_inc} include entries "
      f"({len(srcs) - len(new_srcs)} sources already present)")
