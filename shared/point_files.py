# Second task of job "<dataset> - apply settings", after stage_conf.
# Points every source path in the staged onboarding.yml at a raw.files.
# point_to_prod false: the dataset's own, so nothing really changes.
# point_to_prod true: prod's, which has no catalog prefix, so the catalog is
# the dataset's name. Staging does this, and keeps its own raw.files empty.
import argparse
import re
from pathlib import Path

parser = argparse.ArgumentParser()
parser.add_argument("--onboarding_file", required=True)
parser.add_argument("--catalog", required=True)
parser.add_argument("--dataset", required=True)
parser.add_argument("--point_to_prod", required=True)
args = parser.parse_args()

path = Path(args.onboarding_file)
catalog = args.dataset if args.point_to_prod.lower() == "true" else args.catalog
files = f"/Volumes/{catalog}/raw/files/"
text, n = re.subn(r'[^"\s]*/\.\./\.\./\.\./raw/files/', files, path.read_text(encoding="utf-8"))
if n == 0:
    raise ValueError(f"{path}: no source path ends in ../../../raw/files/")
path.write_text(text, encoding="utf-8")
print(f"📂 {n} source paths read {files}")
