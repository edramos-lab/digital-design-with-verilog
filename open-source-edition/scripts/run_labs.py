#!/usr/bin/env python3
"""Portable Icarus regression. Install Icarus separately; no third-party Python deps."""
import argparse, json, os, shutil, subprocess, sys, tempfile
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
LABS=json.loads((ROOT/'labs.json').read_text())
GATES=json.loads((ROOT/'gate_labs.json').read_text())
ALL_LABS=GATES+LABS
def label(lab):
    x=lab['id']
    if x==1: return '01H'
    if isinstance(x,str): return '0'+x.upper()
    return f'{x:02d}'
def run(cmd,cwd):
    return subprocess.run(cmd,cwd=cwd,text=True,stdout=subprocess.PIPE,
                          stderr=subprocess.STDOUT,timeout=60)
def evaluate(lab,folder,negative=False):
    iv=os.environ.get('IVERILOG','iverilog')
    vv=os.environ.get('VVP','vvp')
    c=run([iv,'-g2005','-Wall','-DVCD','-s',lab['tb'],'-o','sim.vvp',
           *lab['rtl'],lab['test']],folder)
    if c.returncode:
        return False,'COMPILE ERROR\n'+c.stdout
    r=run([vv,'sim.vvp'],folder)
    ok=(r.returncode==0 and ('PASS '+lab['tb']+' checks='+str(lab['checks'])) in r.stdout.splitlines()
        and 'FAIL' not in r.stdout)
    return ok,c.stdout+r.stdout
def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--lab',choices=['1','1a','1b','1c','1d','1e','1f','1g','1h',*[str(x) for x in range(2,10)]],help='1 runs the complete gate section, 1a–1h selects one gate exercise')
    parser.add_argument('--negative-control',action='store_true',
                        help='mutate only an isolated half-adder copy; expect FAIL')
    args=parser.parse_args()
    if args.lab=='1': selected=GATES+[LABS[0]]
    elif args.lab=='1h': selected=[LABS[0]]
    elif args.lab: selected=[x for x in ALL_LABS if str(x['id'])==args.lab]
    else: selected=ALL_LABS
    if args.negative_control:
        if args.lab not in (None,'2'): parser.error('negative control uses lab 2 only')
        selected=[LABS[1]]
    build=ROOT/'build'; build.mkdir(exist_ok=True)
    failures=0
    for lab in selected:
        # Always work in a new subfolder; original source remains immutable.
        d=Path(tempfile.mkdtemp(prefix=f"lab{label(lab)}_",dir=build))
        for f in [*lab['rtl'],lab['test']]:
            shutil.copy2(ROOT/lab['folder']/f,d/f)
        if args.negative_control:
            f=d/'half_adder.v'
            old=f.read_text()
            new=old.replace('a ^ b','a | b')
            if new==old: raise RuntimeError('Mutation target not found')
            f.write_text(new)
        try: ok,log=evaluate(lab,d,args.negative_control)
        except (OSError,subprocess.TimeoutExpired) as exc: ok,log=False,f'RUN ERROR: {exc}'
        (d/'simulation.log').write_text(log)
        if args.negative_control:
            # Compile/run must succeed enough to reach actual assertion failures.
            success=(not ok and 'FAIL tb_half_adder errors=' in log
                     and 'COMPILE ERROR' not in log and 'RUN ERROR' not in log)
        else: success=ok
        print(f"{'PASS' if success else 'FAIL'} LAB {label(lab)}"
              + (" (expected negative failure)" if args.negative_control else ""))
        print(log.strip()); print('Evidence:',d)
        failures+=not success
    return 1 if failures else 0
if __name__=='__main__': sys.exit(main())
