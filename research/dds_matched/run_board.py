"""Bounded digital measurement; restore the sealed production baseline afterward."""
import csv
import hashlib
import json
import re
import subprocess
import sys
import zipfile
from datetime import datetime
from pathlib import Path
import serial
from matched_capture_checker import verify

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[1]
OUT=ROOT/'reports/dds_matched_board_20261126'
BASE=ROOT/'reports/new_image_board_20261125_231625/manifest.json'
VIVADO='D:/Xilinx/Vivado/2020.2/bin/vivado.bat'
XSCT='D:/Xilinx/Vitis/2020.2/bin/xsct.bat'


def run(cmd,log,timeout):
    with (OUT/log).open('w',encoding='utf-8') as stream:
        p=subprocess.Popen(cmd,cwd=ROOT,stdout=stream,stderr=subprocess.STDOUT)
        try:return p.wait(timeout=timeout)
        except subprocess.TimeoutExpired:
            subprocess.run(['taskkill','/PID',str(p.pid),'/T','/F'],capture_output=True)
            p.wait(timeout=15)
            raise


def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    if (OUT/'result.json').exists():raise ValueError('Measurement receipt already exists')
    assert (OUT/'build_ready.txt').is_file(),'No exported build receipt'
    assert sha(ROOT/'research/paper_bpsk/beritelli_bpsk.v')=='8de7b0bc20640071fe5cfb99a358f9daddae462647ca0c42bed8e5bd0076c531','Core changed'
    manifest=json.loads((ROOT/'reports/dds_matched_20261126/artifact_hashes.json').read_text())
    key='research/dds_matched/matched_harness.v'
    assert sha(ROOT/key)==manifest[key], 'Paired harness changed since simulation'
    golden=json.loads((OUT/'ip_golden.json').read_text())
    assert golden['source_sha256']==manifest['reports/dds_matched_20261126/samples.hex']
    bundle=json.loads(BASE.read_text())
    for a in bundle['artifacts'].values():assert sha(Path(a['path']))==a['sha256']
    with zipfile.ZipFile(OUT/'bench.xsa') as archive:
        bits=[n for n in archive.namelist() if n.lower().endswith('.bit')]
        init=[n for n in archive.namelist() if n.endswith('ps7_init.tcl')]
        assert len(bits)==len(init)==1,'Ambiguous exported bit/init'
        assert hashlib.sha256(archive.read(bits[0])).hexdigest()==sha(OUT/'bench.bit')
        (OUT/'ps7_init.tcl').write_bytes(archive.read(init[0]))
    commands=['connect -url tcp:127.0.0.1:3121',
              'if {[llength [targets -target-properties -filter {name =~ "APU*"}]]!=1} {error "Expected one APU"}',
              'targets -set -nocase -filter {name =~ "APU*"}','rst -system','after 1000',
              'targets -set -nocase -filter {name =~ "ARM*#1"}','catch {stop}',
              'targets -set -nocase -filter {name =~ "ARM*#0"}','catch {stop}',
              'fpga -file {'+str(OUT/'bench.bit').replace('\\','/')+'}',
              'source {'+str(OUT/'ps7_init.tcl').replace('\\','/')+'}',
              'ps7_init','ps7_post_config','puts "PAPER_FIXTURE_PROGRAMMED"','disconnect']
    script='if {[catch {\n'+'\n'.join(commands)+'\n} msg]} {puts "PAPER_PROGRAM_ERROR=$msg";exit 1}\nexit 0\n'
    (OUT/'program_bench.tcl').write_text(script)
    result={'status':'FAIL','started':datetime.now().isoformat(),'board':True,
            'author_RTL':False,'core_sha256':sha(ROOT/'research/paper_bpsk/beritelli_bpsk.v'),
            'bit_sha256':sha(OUT/'bench.bit'),'xsa_bit_pairing':True,
            'nominal_sample_clock_Hz':200000000,'SD_used_by_fixture':False}
    try:
        assert run([XSCT,str(OUT/'program_bench.tcl')],'program_console.txt',120)==0,'Fixture programming failed'
        assert 'PAPER_FIXTURE_PROGRAMMED' in (OUT/'program_console.txt').read_text(errors='replace')
        print('PHYSICAL_FIXTURE_PROGRAMMED',flush=True)
        assert run([VIVADO,'-mode','batch','-notrace','-nolog','-nojournal','-source',str(HERE/'capture_board.tcl')],
                   'capture_console.txt',180)==0,'Physical ILA acquisition failed'
        with (OUT/'live_probes.tsv').open() as stream:probes=list(csv.DictReader(stream,delimiter='\t'))
        record=[p['name'] for p in probes if p['port']=='0' and p['width']=='64']
        second=[p['name'] for p in probes if p['port']=='1' and p['width']=='64']
        assert len(record)==len(second)==1
        result['captures']={}
        for name in ['sweep_a','tone53_a','tone73_a','tone151_a','sweep_b','tone53_b','tone73_b','tone151_b']:
            result['captures'][name]=verify(OUT/(name+'.csv'),record[0],second[0],name.rsplit('_',1)[0],golden['raw10_by_phase'])
        result['status']='BOARD_MATCHED_DDS_DIGITAL_PASS'
        print(result['status'],flush=True)
    except Exception as exc:
        result['error']=repr(exc);print('BOARD_MEASUREMENT_ERROR '+repr(exc),flush=True)
    finally:
        try:
            print('RESTORING_PRODUCTION_BASELINE',flush=True)
            rc=run([sys.executable,str(ROOT/'scripts/run_streaming_hardened.py'),'--bundle',str(BASE),'--rekeys','0'],
                   'restore_console.txt',180)
            text=(OUT/'restore_console.txt').read_text(errors='replace')
            receipts=re.findall(r'Receipt: (.+)',text)
            result['baseline_restored']=False
            if receipts:
                path=Path(receipts[-1].strip());restored=json.loads(path.read_text())
                result['restore_receipt']=str(path);result['restore']=restored
                result['baseline_restored']=rc==0 and restored.get('status')=='BOARD_STREAMING_PASS' and restored.get('board_quiesced') is True
        except Exception as exc:result.update(baseline_restored=False,restore_error=repr(exc))
        try:
            with serial.Serial('COM3',115200,timeout=.1):pass
            result['COM3_reopened_and_released']=True
        except Exception as exc:result['COM3_error']=repr(exc)
        result['finished']=datetime.now().isoformat()
        (OUT/'result.json').write_text(json.dumps(result,indent=2),encoding='utf-8')
    print('BASELINE_RESTORED='+str(result.get('baseline_restored')),flush=True)
    return 0 if result['status']=='BOARD_MATCHED_DDS_DIGITAL_PASS' and result.get('baseline_restored') else 1


if __name__=='__main__':sys.exit(main())
