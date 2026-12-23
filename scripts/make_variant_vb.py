#!/usr/bin/env python3
import hashlib, os, struct, sys

def patch_vendor_cmdline(src, dst, cmdline: str):
    d = bytearray(open(src, 'rb').read())
    assert d[:8] == b'VNDRBOOT', f"Bad magic: {d[:8]!r}"
    header_version, page_size = struct.unpack_from('<II', d, 8)
    assert header_version == 4, f"Unsupported vendor_boot header version: {header_version}"
    cmd = cmdline.encode('utf-8')
    max_len = 2048
    if len(cmd) >= max_len:
        raise SystemExit(f"cmdline too long ({len(cmd)} >= {max_len})")
    # vendor_cmdline starts at offset 28, length 2048
    d[28:28+max_len] = cmd + b'\x00' * (max_len - len(cmd))
    open(dst, 'wb').write(d)
    sha = hashlib.sha256(d).hexdigest()
    print(f"{os.path.basename(dst)}\tsize={len(d)}\tsha256={sha}")
    return sha

if __name__ == '__main__':
    # usage: make_variant_vb.py <src> <enforcing_out> <permissive_out> <enforcing_cmdline> <permissive_cmdline>
    src, enf_out, perm_out, enf_cmd, perm_cmd = sys.argv[1:6]
    patch_vendor_cmdline(src, enf_out, enf_cmd)
    patch_vendor_cmdline(src, perm_out, perm_cmd)
