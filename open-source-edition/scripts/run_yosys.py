#!/usr/bin/env python3
"""Isolated generic Yosys synthesis. No FPGA bitstream or hardware programming."""
import argparse,json,os,shutil,subprocess,tempfile,sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
GATES=json.loads((ROOT/'gate_labs.json').read_text())
LABS=json.loads((ROOT/'labs.json').read_text())
def label(lab):
    x=lab['id']
    return '01H' if x==1 else ('0'+x.upper() if isinstance(x,str) else f'{x:02d}')
def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--lab',choices=['1','1a','1b','1c','1d','1e','1f','1g','1h',*[str(x) for x in range(2,10)]])
    a=p.parse_args()
    selected=GATES+LABS if a.lab is None else GATES+[LABS[0]] if a.lab=='1' else [LABS[0]] if a.lab=='1h' else [x for x in GATES+LABS if str(x['id'])==a.lab]
    build=ROOT/'build'/'synthesis';build.mkdir(parents=True,exist_ok=True)
    fails=0
    for lab in selected:
        directory=Path(tempfile.mkdtemp(prefix=f'lab{label(lab)}_',dir=build))
        for f in lab['rtl']+['synth.ys']:
            shutil.copy2(ROOT/lab['folder']/f,directory/f)
        try:
            result=subprocess.run([os.environ.get('YOSYS','yosys'),'-Q','-T','-l','synthesis.log','-s','synth.ys'],cwd=directory,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=120)
            (directory/'console.log').write_text(result.stdout,encoding='utf-8')
            passed=result.returncode==0 and all((directory/f).is_file() for f in ['synthesis.log','netlist.json','netlist.dot'])
            if passed:
                top=json.loads((directory/'netlist.json').read_text())['modules'][lab['top']]
                print(f"PASS LAB {label(lab)}: {len(top['cells'])} top-module cells")
            else:
                print(f'FAIL LAB {label(lab)} See log.')
        except (OSError,ValueError,KeyError,subprocess.TimeoutExpired) as exc:
            passed=False
            (directory/'console.log').write_text(str(exc),encoding='utf-8')
            print(f'FAIL LAB {label(lab)}: {exc}')
        fails+=not passed
        print('Evidence:',directory)
    return 1 if fails else 0
if __name__=='__main__':sys.exit(main())
