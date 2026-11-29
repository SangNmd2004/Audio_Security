"""Public synthetic fixtures test the verifier; not board evidence."""
import csv
import math
import tempfile
import unittest
from pathlib import Path
from capture_checker import verify


class CheckerTests(unittest.TestCase):
    def fixture(self,path,mode='qualified',mutation=None):
        step=32 if mode=='qualified' else 1
        values=[]
        for i in range(4096):
            n=(0xffff100f+i*step)&0xffffffff
            if mutation in ['first_trigger','bad_first_sample','missing_trigger']:
                n=(0xffff100f-5 if i==0 else 0xffff100f+(i-1)*step)&0xffffffff
            w=(n//64)%1024;b=(n//32)%2;r=n%64
            phase=(64*w*(w-1)//2+r*w+512*b)%1024
            sample=min(1023,max(0,int(math.floor(511.5*(1+math.sin(phase*math.tau/1024))+.5))))
            values.append(sample|(b<<10)|(w<<11)|(n<<21)|(1<<53))
        if mutation=='sample':values[8]^=1
        if mutation=='word':values[8]^=1<<11
        if mutation=='sel':values[8]^=1<<10
        if mutation=='valid':values[8]^=1<<53
        if mutation=='gap':values[8]=values[9]
        if mutation=='short':values.pop()
        if mutation=='bad_first_sample':values[0]^=1
        with path.open('w',newline='') as f:
            wr=csv.writer(f);wr.writerow(['Sample in Buffer','bench/harness_record[63:0]','TRIGGER'])
            wr.writerow(['Radix - UNSIGNED','HEX','UNSIGNED'])
            wr.writerows((i,f'{v:016x}',int(i==0 and mutation!='missing_trigger')) for i,v in enumerate(values))

    def test_accept_and_reject(self):
        with tempfile.TemporaryDirectory() as folder:
            path=Path(folder)/'fixture.csv'
            for mode in ['qualified','dense']:
                self.fixture(path,mode)
                result=verify(path,'bench/harness_record[63:0]',mode)
                self.assertEqual(result['records'],4096)
            for mutation in ['sample','word','sel','valid','gap','short']:
                self.fixture(path,mutation=mutation)
                with self.assertRaises((ValueError,AssertionError)):
                    verify(path,'bench/harness_record[63:0]','qualified')

    def test_explicit_trigger_record(self):
        with tempfile.TemporaryDirectory() as folder:
            path=Path(folder)/'fixture.csv'
            self.fixture(path,mutation='first_trigger')
            with self.assertRaises(AssertionError):verify(path,'bench/harness_record[63:0]','qualified')
            result=verify(path,'bench/harness_record[63:0]','qualified',allow_first_trigger=True)
            self.assertEqual(result['qualified_records'],4095)
            self.assertEqual(result['unqualified_trigger_records'],1)
            for mutation in ['bad_first_sample','missing_trigger','sample','gap','word','sel','valid']:
                self.fixture(path,mutation=mutation)
                with self.assertRaises((ValueError,AssertionError)):
                    verify(path,'bench/harness_record[63:0]','qualified',allow_first_trigger=True)


if __name__=='__main__':unittest.main()
