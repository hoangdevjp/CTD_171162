"""Build standalone compilers and, optionally, the lab reference VM."""
import argparse
import os
from pathlib import Path
import subprocess
from concurrent.futures import ThreadPoolExecutor

ROOT = Path(__file__).resolve().parents[1]
LAB = ROOT / 'kplc-complete' / 'kplc-complete'
OUT = ROOT / 'build'
SUFFIX = '.exe' if os.name == 'nt' else ''
CC = os.environ.get('CC', 'gcc')


def build(version):
    folder = ROOT / f'Code_Version{version}'
    files = sorted(p.name for p in folder.glob('*.c'))
    subprocess.run([CC, '-std=c11', '-O2', '-Wall', '-Wextra', *files, '-o', 'kplc'+SUFFIX],
                   cwd=folder, check=True)
    print(f'V{version} OK', flush=True)


def reference():
    OUT.mkdir(exist_ok=True)
    subprocess.run([CC, '-std=c11', '-O0', *sorted(p.name for p in LAB.glob('*.c')),
                    '-o', OUT / ('stackc'+SUFFIX)], cwd=LAB, check=True)
    vm = LAB / 'interpreter'
    # Windows text mode misreads 0x1a and CRLF in the bytecode. Only the
    # temporary copy of the loader opens the program as a binary file.
    main = (vm / 'main.c').read_bytes().replace(b'fopen(argv[1],"r")', b'fopen(argv[1],"rb")')
    loader = OUT / 'vm_loader.c'
    loader.write_bytes(main)
    subprocess.run([CC, '-std=c11', '-O0', '-I.', loader, 'VM_duongnn.c', 'instructions.c',
                    '-o', OUT / ('stackvm'+SUFFIX)], cwd=vm, check=True)
    print('Reference VM OK',flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('versions', nargs='*', type=int)
    p.add_argument('--reference', action='store_true')
    options=p.parse_args()
    versions=options.versions or range(1,5)
    if not all(v in range(1,5) for v in versions):
        p.error('Use version numbers 1..4')
    with ThreadPoolExecutor(max_workers=3) as pool:
        list(pool.map(build, sorted(set(versions))))
    if options.reference:
        reference()
