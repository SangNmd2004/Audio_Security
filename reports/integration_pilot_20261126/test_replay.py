"""Synthetic UART corruption tests; not physical board evidence."""
import copy,unittest
from replay import verify_text


class Tests(unittest.TestCase):
    def fixture(self,rekeys):
        r=dict(status='BOARD_STREAMING_PASS',samples=1248533,sample_rate=48000,blocks=305,
               rekeys=rekeys,input_crc32='91b24bc7',output_crc32='8c2eec53',auth_ok=39040,
               auth_err=0,last_seq=39039,elapsed_us=2800000,max_gap_us=15000,
               published_file='0:/AR0120.WAV',kem_calls=1,board_quiesced=True,rekey_events=[])
        lines=['SESSION_READY SINGLE_NODE KEM_CALLS=1 KEYGEN_US=1636 ENCAPS_US=1827 DECAPS_US=2063 KEM_US=5527 INIT_KDF_US=200 EPOCH=1']
        for i in range(rekeys):
            event=dict(epoch=i+2,target=65+16*i,observed_slot=65+16*i,arm_busy=3,switch_busy=3,wait_us=10)
            r['rekey_events'].append(event)
            lines.append('STREAM_V1 REKEY '+' '.join(f'{k}={v}' for k,v in event.items()))
        keys=['samples','blocks','rekeys','input_crc32','output_crc32','auth_ok','auth_err','last_seq','elapsed_us','max_gap_us']
        lines.append('STREAM_V1 COMPLETE '+' '.join(f'{k}={r[k]}' for k in keys)+' rate=48000 file='+r['published_file'])
        lines.append(f'KEM_CALLS=1 SW_EPOCH={rekeys+1} TX_EPOCH={rekeys+1} RX_EPOCH={rekeys+1}')
        lines.append('TX_STATUS=00000001 RX_STATUS=00000001')
        return '\n'.join(lines),r

    def test_good_and_bad(self):
        for k in [0,3]:
            text,r=self.fixture(k);verify_text(text,r,k)
        text,r=self.fixture(3)
        for old,new in [('auth_err=0','auth_err=1'),('observed_slot=65','observed_slot=69'),
                        ('arm_busy=3','arm_busy=1'),('output_crc32=8c2eec53','output_crc32=00000000'),
                        ('TX_EPOCH=4','TX_EPOCH=3'),('TX_STATUS=00000001','TX_STATUS=00000003')]:
            with self.assertRaises((AssertionError,ValueError)):verify_text(text.replace(old,new),r,3)
        altered=copy.deepcopy(r);altered['elapsed_us']+=1
        with self.assertRaises(AssertionError):verify_text(text,altered,3)
        altered=copy.deepcopy(r);altered['board_quiesced']=False
        with self.assertRaises(AssertionError):verify_text(text,altered,3)
        with self.assertRaises(AssertionError):verify_text(text+'\n'+text,r,3)


if __name__=='__main__':unittest.main()
