#!/usr/bin/env python3
"""Mirror engraved PDFs from build/scores/ into the committed pdf/ tree.

LilyPond stamps every PDF with the build time and a random ID, so a PDF is only
copied when the engraving itself changed (dates/IDs ignored). PDFs in pdf/ whose
source is gone are removed.
"""
import os, re, shutil

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(ROOT, "build/scores")
DST = os.path.join(ROOT, "pdf")
VOLATILE = re.compile(
    rb"/(CreationDate|ModDate)\s*\([^)]*\)|/ID\s*\[[^\]]*\]|"
    rb"(DocumentID|InstanceID)='[^']*'|<xmp:(CreateDate|ModifyDate|MetadataDate)>[^<]*<|"
    rb"xmp:(CreateDate|ModifyDate|MetadataDate)='[^']*'"
)

def norm(path):
    with open(path, "rb") as f:
        return VOLATILE.sub(b"", f.read())

copied = removed = kept = 0
if os.path.isdir(SRC):
    wanted = set()
    for d, dirs, files in os.walk(SRC):
        rel = os.path.relpath(d, SRC)
        for f in files:
            if not f.endswith(".pdf"):
                continue
            r = os.path.normpath(os.path.join(rel, f))
            wanted.add(r)
            s = os.path.join(d, f)
            t = os.path.join(DST, r)
            if os.path.exists(t) and norm(s) == norm(t):
                kept += 1
                continue
            os.makedirs(os.path.dirname(t), exist_ok=True)
            shutil.copy2(s, t)
            copied += 1
    if os.path.isdir(DST):
        for d, dirs, files in os.walk(DST, topdown=True):
            rel = os.path.relpath(d, DST)
            for f in files:
                r = os.path.normpath(os.path.join(rel, f))
                if f.endswith(".pdf") and r not in wanted:
                    os.remove(os.path.join(d, f))
                    removed += 1
        for d, dirs, files in os.walk(DST, topdown=False):
            if d != DST and not os.listdir(d):
                os.rmdir(d)
print(f"pdf/: {copied} updated, {kept} unchanged, {removed} removed")
