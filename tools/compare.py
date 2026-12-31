"""Extract the actual update from tests/increment.kpl for the four compilers."""
import subprocess
from build import ROOT, SUFFIX, OUT


def main():
    lines = []
    OUT.mkdir(exist_ok=True)
    for version in range(1, 5):
        folder = ROOT / f'Code_Version{version}'
        dest = OUT / f'increment_v{version}.s'
        flags = ['-ir'] if version == 1 else []
        ir = subprocess.check_output([folder / ('kplc'+SUFFIX), ROOT / 'tests/increment.kpl',
                                      dest, *flags], text=True)
        if flags:
            lines += ['V1 - stack code for the entire program', ir.rstrip(), '']
        asm = [s.strip() for s in dest.read_text().splitlines()
               if s.startswith('    ') and not s.strip().startswith('#')]
        # V1..3 write x twice (input and update). V4 keeps x in a register.
        if version < 4:
            end = ['sw t6, 0(t5)', 'sw t5, 16(s0)', 'sw t0, 16(s0)'][version-1]
            start, stop = [i for i, op in enumerate(asm) if op == end]
        else:
            start, stop = asm.index('mv s1, a0'), asm.index('mv a0, s1')-1
        part = asm[start+1:stop+1]
        memory = sum(op.startswith(('lw ', 'sw ')) for op in part)
        lines += [f"V{version} - x := x + 1 | {len(part)} instruction{'s' if len(part) != 1 else ''} | {memory} lw/sw",
                  *('    '+op for op in part), '']
    result = '\n'.join(lines)
    print(result)
    (ROOT/'results').mkdir(exist_ok=True)
    (ROOT/'results/increment.txt').write_text(result, encoding='utf8')


if __name__ == '__main__':
    main()

