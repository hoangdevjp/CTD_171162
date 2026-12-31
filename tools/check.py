"""Compare observable KPL output, then measure assembled .text (RARS 1.6)."""
from concurrent.futures import ThreadPoolExecutor
import argparse
import csv
import json
from pathlib import Path
import re
import subprocess as sp
import sys
from build import ROOT, LAB, OUT, SUFFIX

TEST = ROOT/'tests'
RESULT = ROOT/'results'
JAR = ROOT/'tools'/'rars1_6.jar'
JVM = ['java', '-Djava.util.logging.config.file='+str(ROOT/'tools'/'logging.properties'),
       '-jar', JAR, 'nc','me','ae1','se2','ic','2000000']
V = range(1,5)


def run(cmd, data=''):
    r = sp.run(cmd, input=data, text=True, capture_output=True, timeout=35, cwd=ROOT)
    if r.returncode:
        raise RuntimeError(f'{cmd}\n{r.stdout}\n{r.stderr}')
    return r.stdout, r.stderr


def reference(name, data):
    binary = OUT/(name+'.bin')
    out,_ = run([OUT/('stackc'+SUFFIX), TEST/(name+'.kpl'), binary])
    if out: raise RuntimeError(out)
    # RARS reads one line per READC. The C VM consumes individual bytes.
    if name=='example3': data=data.replace('\n','')
    text,_ = run([OUT/('stackvm'+SUFFIX),binary,'-c=10000','-s=2048'],data)
    return text.replace('\nPress any key to exit...', '', 1)


def task(job):
    name,v,inputs,refs=job
    folder=ROOT/f'Code_Version{v}'
    asm=folder/'asm'/(name+'.s')
    asm.parent.mkdir(exist_ok=True)
    run([folder/('kplc'+SUFFIX),TEST/(name+'.kpl'),asm])
    binary=OUT/f'{name}_v{v}.text'
    rows=[]
    for n,(data,expected) in enumerate(zip(inputs,refs),1):
        binary.unlink(missing_ok=True)
        actual,log=run([*JVM,'dump','.text','Binary',binary,asm],data)
        match=re.search(r'(\d+)\s*$',log)
        if 'Program terminated by calling exit' not in log or not match or not binary.exists():
            raise RuntimeError(f'{asm}: {log}')
        size=binary.stat().st_size
        if not size or size%4: raise ValueError(f'Bad dump: {binary}')
        status='PASS' if actual==expected else 'FAIL'
        # SUM in the supplied example4 never assigns its result. Compare
        # the defined prefix, keep the complete observed values in the CSV.
        if name=='example4' and actual.startswith('4\n5\n6\n') and expected.startswith('4\n5\n6\n'):
            status='UNDEFINED'
        rows.append([name,n,v,size,size//4,int(match.group(1)),status,
                     json.dumps(data),json.dumps(expected),json.dumps(actual)])
    print(f'{name} V{v} {size} B '+','.join(r[6] for r in rows),flush=True)
    return rows


def negative():
    cases=['program Bad; begin x := 4 end.',
           "program Bad; var n: integer; begin n := 'a' end.",
           'program Bad; begin call WRITEI(1,2) end.',
           'program Bad; procedure P(var a: integer); begin end; begin call P(5) end.',
           'program Bad; begin if 2 = 2 call WRITELN end.']
    for i,source in enumerate(cases):
        p=OUT/'invalid.kpl'
        p.write_text(source,encoding='ascii')
        message,_=run([OUT/('stackc'+SUFFIX),p,OUT/'invalid.bin'])
        if not message.strip(): raise RuntimeError('Reference accepted '+source)
        for v in V:
            r=sp.run([ROOT/f'Code_Version{v}'/('kplc'+SUFFIX),p,OUT/'invalid.s'],
                     text=True,capture_output=True,timeout=8)
            if not r.returncode or r.stdout!=message:
                raise RuntimeError(f'Unexpected diagnostic V{v}: {source}\n{r.stdout}')
    print(f'{len(cases)*4} matching diagnostics',flush=True)


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('names',nargs='*',help='Optional case names without .kpl')
    p.add_argument('--jobs',type=int,default=3)
    args=p.parse_args()
    if not JAR.is_file(): p.error('Missing tools/rars1_6.jar')
    if not (OUT/('stackvm'+SUFFIX)).exists(): p.error('Run python tools/build.py --reference')
    OUT.mkdir(exist_ok=True)
    RESULT.mkdir(exist_ok=True)
    cases=json.loads((TEST/'cases.json').read_text(encoding='utf8'))
    for v in V:
        folder=ROOT/f'Code_Version{v}'
        if v>1:
            for f in [*folder.glob('*.c'),*folder.glob('*.h')]:
                if f.stem in ('instructions','codegen','layout') or re.search(
                    r'\b(CodeBlock|Instruction|CodeAddress|gen[A-Z]{2,3}|OP_[A-Z]+)\b',
                    f.read_text(encoding='utf8')):
                    raise RuntimeError(f'Unexpected stack interface: {f}')
        for unit in ('parser','scanner','semantics','symtab','reader','charcode','token'):
            if v>1 and unit in ('parser','symtab'): continue
            for ext in ('.c','.h'):
                file=unit+ext
                if (LAB/file).read_bytes()!=(ROOT/f'Code_Version{v}'/file).read_bytes():
                    raise RuntimeError('Front end changed: '+file)
    negative()
    jobs=[]
    for name in (args.names or cases):
        inputs=cases[name]
        refs=[reference(name,data) for data in inputs]
        jobs.extend((name,v,inputs,refs) for v in V)
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        rows=[r for group in pool.map(task,jobs) for r in group]
    dest=OUT if args.names else RESULT
    with (dest/'runs.csv').open('w',encoding='utf8',newline='') as f:
        w=csv.writer(f)
        w.writerow(['program','case','version','bytes','basic','executed','status','RARS_input','VM','RARS'])
        w.writerows(rows)
    sizes={}
    for name,_,v,size,*_ in rows:
        if name=='example4': continue
        sizes.setdefault(name,[0]*4)[v-1]=size
    if sizes:
        sizes['TOTAL']=[sum(col) for col in zip(*sizes.values())]
        with (dest/'size.csv').open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f)
            w.writerow(['program','V1_bytes','V2_bytes','V3_bytes','V4_bytes','reduction_pct'])
            for name,x in sizes.items():
                w.writerow([name,*x,round(100*(1-x[3]/x[0]),2)])
    print({k:sum(r[6]==k for r in rows) for k in ('PASS','FAIL','UNDEFINED')})
    return int(any(r[6]=='FAIL' for r in rows))


if __name__=='__main__':
    sys.exit(main())
