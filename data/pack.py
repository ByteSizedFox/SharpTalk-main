# Usage: pack.py out.tar file... (fixed owner and date, so the tar is reproducible)
import os
import sys
import tarfile

# No padding to 10 KB records
tarfile.RECORDSIZE = tarfile.BLOCKSIZE

with tarfile.open(sys.argv[1], "w", format=tarfile.USTAR_FORMAT) as tar:
    for path in sys.argv[2:]:
        info = tarfile.TarInfo(os.path.basename(path))
        info.size = os.path.getsize(path)
        with open(path, "rb") as f:
            tar.addfile(info, f)
