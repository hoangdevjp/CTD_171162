"""Generate a deterministic batch of bounded expression trees, with a Python oracle."""
import random
import subprocess as sp
from build import OUT, ROOT, SUFFIX
from check import JVM, run

rng=random.Random(3323)
def expression(depth):
    if not depth or rng.random() < .17:
        return rng.choice([('x', 7), ('y', -3), ('Double(x)',14), ('Double(y)',-6),
                           ('m(.1.)', 5), (str(0),0), (str(2),2), ('2048',2048)])
    a,x=expression(depth-1)
    b,y=expression(depth-1)
    op=rng.choice('+-*/')
    if op=='/' and y==0: op='+'
    result={'+':x+y,'-':x-y,'*':x*y,'/':int(x/(y or 1))}[op]
    if abs(result)>10000000: op='-';result=x-y
    if abs(result)>10000000: return 'x',7
    return f'({a} {op} {b})',result

def main():
    OUT.mkdir(exist_ok=True)
    inputs=[expression(rng.randint(1,5)) for _ in range(120)]
    program="""program Stress;
var x: integer; y: integer; m: array(.2.) of integer;
function Double(n: integer): integer;
begin Double := n * 2 end;
begin x := 7; y := -3; m(.1.) := 5;
""" + ';\n'.join(f'call WRITEI({expr}); call WRITELN' for expr,_ in inputs) + '\nend.\n'
    oracle=''.join(f'{val}\n' for _,val in inputs)
    p=OUT/'stress.kpl'
    p.write_text(program,encoding='ascii')
    binary=OUT/'stress.bin'
    output,_=run([OUT/('stackc'+SUFFIX),p,binary])
    if output: raise RuntimeError(output)
    vm,_=run([OUT/('stackvm'+SUFFIX),binary,'-c=10000'])
    if vm.replace('\nPress any key to exit...','')!=oracle:
        raise RuntimeError('Reference VM differs from independent arithmetic oracle')
    for v in range(1,5):
        asm=OUT/f'stress{v}.s'
        run([ROOT/f'Code_Version{v}'/('kplc'+SUFFIX),p,asm])
        actual,log=run([*JVM,asm])
        if actual!=oracle:
            for i,(a,b) in enumerate(zip(actual.splitlines(),oracle.splitlines())):
                if a!=b: print(inputs[i],a,b)
            raise RuntimeError(f'V{v}: output mismatch\n{log}')
        print(f'V{v}: 120/120 (seed 3323)')

if __name__=='__main__': main()
