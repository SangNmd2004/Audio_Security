"""Read-only XSA/run inspection; does not invoke Vivado or a compiler."""
from pathlib import Path
import argparse, hashlib, json, re, zipfile, xml.etree.ElementTree as ET

ROOT=Path(__file__).resolve().parents[1]
def audit(path):
    with zipfile.ZipFile(path) as z:
        assert z.testzip() is None, 'Corrupt XSA archive'
        h=ET.fromstring(z.read('design_1.hwh'))
        metadata=json.loads(z.read('xsa.json'))
        ps=next(m for m in h.iter('MODULE') if m.get('MODTYPE')=='processing_system7')
        params={p.get('NAME'):p.get('VALUE') for p in ps.iter('PARAMETER')}
        addresses={m.get('INSTANCE'):m.get('BASEVALUE') for m in h.iter('MEMRANGE') if m.get('MEMTYPE')=='REGISTER'}
        expected={'axi_dma_0':'0x40000000','ADPCMEnco_ip_0':'0x40010000',
                  'aes_ccm_stream_wrapp_0':'0x40020000','loopback_rx_wrapper_0':'0x40030000',
                  'ADPCMDeco_ip_0':'0x40040000','prf_hopper_top_0':'0x43C00000'}
        clocks=[float(params['PCW_ACT_FPGA%d_PERIPHERAL_FREQMHZ'%i]) for i in (0,1)]
        bit=z.read('design_1_wrapper.bit')
        runbit=ROOT/'project_3.runs/impl_1/design_1_wrapper.bit'
        matching=runbit.exists() and runbit.read_bytes()==bit
        result={'xsa':str(path.resolve()),'sha256':hashlib.sha256(path.read_bytes()).hexdigest(),
                'part':metadata['board']['part'],'clocks_MHz':clocks,'addresses':addresses,
                'firmware_map_matches':all(addresses.get(k)==v for k,v in expected.items()),
                'bit_sha256':hashlib.sha256(bit).hexdigest(),'bit_matches_root_impl_run':matching,
                'trng_present':any('trng' in k.lower() for k in addresses)}
        assert clocks==[20.,200.], 'Clock mismatch'
        assert result['part']=='xc7z020clg484-1', 'Part mismatch'
        assert result['firmware_map_matches'], 'Address mismatch'
        if matching:
            timing=(ROOT/'project_3.runs/impl_1/route_report_timing_summary_0.rpt').read_text()
            row=re.search(r'\n\s*(-?\d+\.\d+)\s+(-?\d+\.\d+)\s+(\d+)\s+(\d+)\s+(-?\d+\.\d+)\s+(-?\d+\.\d+)\s+(\d+)\s+(\d+)',timing)
            if row: result['timing']={'WNS_ns':float(row[1]),'WHS_ns':float(row[5]),'setup_failing':int(row[3]),'hold_failing':int(row[7])}
            result['missing_io_delays']={k:int(re.search(r'checking '+k+r' \((\d+)\)',timing)[1]) for k in ['no_input_delay','no_output_delay']}
            drc=(ROOT/'project_3.runs/impl_1/route_report_drc_0.rpt').read_text()
            rows=re.findall(r'^\|\s*([\w-]+)\s*\|\s*(Warning|Advisory|Error)\s*\|.*?\|\s*(\d+)\s*\|',drc,re.M)
            result['drc']={severity:sum(int(n) for _,s,n in rows if s==severity) for severity in ['Error','Warning','Advisory']}
        return result

if __name__=='__main__':
    parser=argparse.ArgumentParser(); parser.add_argument('xsa',nargs='?',default=str(ROOT/'design_1_wrapper.xsa'))
    parser.add_argument('--output',type=Path)
    args=parser.parse_args(); result=audit(Path(args.xsa)); report=json.dumps(result,indent=2)
    if args.output: args.output.parent.mkdir(parents=True,exist_ok=True); args.output.write_text(report+'\n')
    print(report)
