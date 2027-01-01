#!/usr/bin/env python3
"""Reconstruct exact audited local source tree from public pinned original blobs."""
import base64,hashlib,json,os,pathlib,shutil,subprocess,tempfile,zipfile,io,stat
ROOT=pathlib.Path.cwd()
EXPECTED="d593baadcf82b4f2e420167cb71520e6533e7eb0"
DIGEST="b4378aa8b6721b9f072f2001d85e81856b3262a23a6625457c7e15bfd45ad0d9"
def git(*args,cwd=ROOT):
    return subprocess.check_output(["git",*args],cwd=cwd)
raw=base64.b64decode("".join(p.read_text() for p in sorted((ROOT/"bootstrap").glob("part-*.txt"))),validate=True)
if hashlib.sha256(raw).hexdigest()!=DIGEST: raise SystemExit("Transfer digest mismatch")
with zipfile.ZipFile(io.BytesIO(raw)) as archive,tempfile.TemporaryDirectory() as tmp:
    workspace=pathlib.Path(tmp)
    manifest=json.loads(archive.read("manifest.json"))
    if manifest["expectedTree"]!=EXPECTED or len(manifest["files"])!=1407:raise SystemExit("Manifest mismatch")
    allowed={"backend":("https://github.com/The-Creator-Of-Tech/NetFusion-Backend.git","9e9cf65db858e09fc7a5f0e766b30b1c0d4fe137"),"frontend":("https://github.com/The-Creator-Of-Tech/NetFusion-Frontend.git","541059fa4f78ecf9c94c4ee861aaf4c8ac2bd38e")}
    for prefix,(url,sha) in allowed.items():
        source=manifest["source"][prefix]
        if source["url"]!=url or source["sha"]!=sha:raise SystemExit("Unexpected upstream")
        clone=workspace/prefix
        clone.mkdir()
        git("init","--bare",cwd=clone)
        git("fetch","--depth=1",url,sha,cwd=clone)
        if git("rev-parse","FETCH_HEAD",cwd=clone).decode().strip()!=sha:raise SystemExit("Upstream revision mismatch")
    assembled=workspace/"assembled"
    assembled.mkdir()
    git("init",cwd=assembled)
    git("config","core.autocrlf","false",cwd=assembled)
    for row in manifest["files"]:
        relative=pathlib.PurePosixPath(row["path"])
        if relative.is_absolute() or ".." in relative.parts or ".git" in relative.parts or "bootstrap" in relative.parts or row["mode"] not in ("100644","100755"):raise SystemExit("Invalid manifest path or mode")
        if row["source"]:
            prefix=row["source"]
            if prefix not in allowed or relative.parts[0]!=prefix:raise SystemExit("Unexpected source mapping")
            value=git("show",allowed[prefix][1]+":"+pathlib.PurePosixPath(*relative.parts[1:]).as_posix(),cwd=workspace/prefix)
        else:value=archive.read("overlay/"+relative.as_posix())
        blob=hashlib.sha1(b"blob "+str(len(value)).encode()+b"\0"+value).hexdigest()
        if blob!=row["blob"]:raise SystemExit("Blob integrity mismatch: "+row["path"])
        dest=assembled/relative
        dest.parent.mkdir(parents=True,exist_ok=True)
        dest.write_bytes(value)
        dest.chmod(0o755 if row["mode"]=="100755" else 0o644)
    git("add","-f",".",cwd=assembled)
    tree=git("write-tree",cwd=assembled).decode().strip()
    if tree!=EXPECTED:raise SystemExit("Audited tree mismatch: "+tree)
    for row in manifest["files"]:
        relative=pathlib.PurePosixPath(row["path"])
        dest=ROOT/relative
        dest.parent.mkdir(parents=True,exist_ok=True)
        shutil.copy2(assembled/relative,dest)
        git("add","-f","--",row["path"])
    print("Exact audited source tree verified:",tree)
