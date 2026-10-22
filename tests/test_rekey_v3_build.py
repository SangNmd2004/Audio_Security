"""Offline build plan guards: no V2/Vitis workspace mutation or implicit lab policy."""
from pathlib import Path
import json,subprocess,sys
ROOT=Path(__file__).resolve().parents[1]
def main():
    script=ROOT/'scripts/build_rekey_v3.py'
    assert script.exists(),'RED: V3 build script missing'
    plans=[]
    for extra in ([],['--nominal-lab']):
        p=json.loads(subprocess.check_output([sys.executable,str(script),'--plan',*extra],text=True))
        plans.append(p);assert p['workspace_mutation'] is False
        assert p['hardware_id']=='53454333' and p['bsp_pairing']=='compile-check; re-export V3 platform before board use'
        assert 'vitis_main_custom_board.c' not in ' '.join(p['sources'])
        for name in ['rekey_v3_main.c','rekey_v3_session.c','rekey_v3_hw.c','rekey_v3_audio.c',
                     'audio_sd_loopback.c','hop_diagnostic_uart.c']:
            assert any(Path(x).name==name for x in p['sources'])
        assert 'rekey_v3_firmware' in p['elf']
    assert plans[0]['elf']!=plans[1]['elf']
    assert '-DSECURITY_NOMINAL_LOOPBACK_TEST=1' not in plans[0]['flags']
    assert '-DSECURITY_NOMINAL_LOOPBACK_TEST=1' in plans[1]['flags']
    a=json.loads(subprocess.check_output([sys.executable,str(script),'--plan','--nominal-lab','--async-rekey'],text=True))
    assert a['elf'] not in [p['elf'] for p in plans] and 'rekey_async_firmware' in a['elf']
    assert '-DSECURITY_ASYNC_REPLAY=1' in a['flags']
    for name in ['audio_ram_file.c','rekey_async.c','rekey_async_dma.c','rekey_async_audio.c']:
        assert any(Path(x).name==name for x in a['sources'])
    sg=json.loads(subprocess.check_output([sys.executable,str(script),'--plan','--nominal-lab','--sg'],text=True))
    assert 'rekey_sg_firmware' in sg['elf'] and sg['sg'] and sg['async_rekey']
    assert '-DSECURITY_SG_REPLAY=1' in sg['flags'] and '-DSECURITY_ASYNC_REPLAY=1' in sg['flags']
    sources=[Path(s).name for s in sg['sources']]
    for name in ['sg_ownership.c','sg_xilinx.c','rekey_sg_dma.c','rekey_sg_audio.c']:assert name in sources
    assert 'rekey_async_dma.c' not in sources and 'rekey_async_audio.c' not in sources
    assert 'analog_board.c' not in sources and '-DSECURITY_CUSTOM_ANALOG_BOARD=1' not in sg['flags']
    analog=json.loads(subprocess.check_output([sys.executable,str(script),'--plan','--nominal-lab','--sg','--stream','--custom-analog'],text=True))
    assert analog['elf']!=sg['elf'] and 'rekey_sg_analog_firmware' in analog['elf']
    assert analog['custom_analog'] and analog['stream'] and analog['sg']
    assert '-DSECURITY_CUSTOM_ANALOG_BOARD=1' in analog['flags']
    assert [Path(s).name for s in analog['sources']].count('analog_board.c')==1
    assert 'vitis_main_custom_board.c' not in ' '.join(analog['sources'])
    for flags in ([],['--sg'],['--stream']):
        invalid=subprocess.run([sys.executable,str(script),'--plan','--custom-analog',*flags],capture_output=True,text=True)
        assert invalid.returncode!=0,'Analog profile requires SG streaming'
    print('PASS: V3 isolated build plan, explicit nominal policy, existing workspace unchanged')
if __name__=='__main__':main()
