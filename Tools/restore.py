"""Create a separate EFI using an existing, trusted Precision 3551 config."""
import argparse
import os
from pathlib import Path
import plistlib
import shutil
import uuid

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('saved_config', type=Path)
    parser.add_argument('destination', type=Path, help='New directory outside the checkout')
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[1]
    dest = args.destination.resolve()
    if dest == root or root in dest.parents or dest.exists():
        parser.error('Choose a new directory outside this repository.')
    rel = 'OC/config.plist'
    cfg = plistlib.loads((root/'EFI'/rel).read_bytes())
    old = plistlib.loads(args.saved_config.read_bytes())['PlatformInfo']
    src = old['Generic']
    if src['SystemProductName'] != 'MacBookPro16,1' or not (src['MLB'] and src['SystemSerialNumber'] and uuid.UUID(src['SystemUUID']).int and len(src['ROM']) == 6 and any(src['ROM'])):
        parser.error('Expected a populated MacBookPro16,1 identity.')
    platform = cfg['PlatformInfo']
    for key in ('SystemSerialNumber','SystemUUID','MLB','ROM'):
        platform['Generic'][key] = src[key]
    if old.get('CustomMemory'):
        platform['Memory'] = old['Memory']
    else:
        platform['CustomMemory'] = False
    os.umask(0o077)
    dest.mkdir(mode=0o700)
    shutil.copytree(root/'EFI', dest/'EFI')
    (dest/'EFI'/rel).write_bytes(plistlib.dumps(cfg,sort_keys=False))
    print('Private EFI created. Validate it before testing on USB.')

if __name__ == '__main__':
    main()
