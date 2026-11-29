"""Synthetic records test checker rejection; not physical measurement evidence."""
import csv,math,tempfile,unittest
from pathlib import Path
from matched_capture_checker import verify


def phase(n):
    n&=0xffffffff;m=(n>>17)&7;w=(n>>6)&1023
    return ((n&131071)*[53,73,151][m] if m<3 else 32*w*(w-1)+(n&63)*w)%1024


class Tests(unittest.TestCase):
    def fixture(self,path,mode,mutation=None):
        segment={'tone53':0,'tone73':1,'tone151':2}.get(mode)
        n=0xfff7000f if mode=='sweep' else segment*131072+1024
        golden=[round(510*math.sin(math.tau*i/1024))&1023 for i in range(1024)]
        rows=[]
        for i in range(4096):
            m=(n>>17)&7;w=[53,73,151][m] if m<3 else (n>>6)&1023
            q=min(1023,max(0,math.floor(511.5*(1+math.sin(math.tau*phase(n)/1024))+.5)))
            a=(1<<53)|(n<<21)|(w<<11)|q;p=phase(n-1)
            b=(3<<44)|(p<<16)|golden[p]
            if i==17:
                if mutation=='paper':a^=1
                if mutation=='phase':b^=1<<16
                if mutation=='IP_bit':b^=1
                if mutation=='word':a^=1<<11
                if mutation=='valid':b^=1<<44
                if mutation=='reserved':b^=1<<28
            rows.append([i,f'{a:016x}',f'{b:016x}'])
            n=(n+(32 if mode=='sweep' else 1))&0xffffffff
            if mode=='sweep' and ((n>>17)&7)!=3:n=(n+7*131072)&0xffffffff
        if mutation=='gap':rows[17]=rows[18]
        if mutation=='short':rows.pop()
        with path.open('w',newline='') as f:
            w=csv.writer(f);w.writerow(['Sample in Buffer','a[63:0]','b[63:0]']);w.writerow(['Radix - UNSIGNED','HEX','HEX']);w.writerows(rows)
        return golden

    def test_all_modes_and_corruption(self):
        with tempfile.TemporaryDirectory() as tmp:
            p=Path(tmp)/'capture.csv'
            for mode in ['sweep','tone53','tone73','tone151']:
                golden=self.fixture(p,mode);self.assertEqual(verify(p,'a','b',mode,golden)['data_pairs'],4096)
            for mut in ['paper','phase','IP_bit','word','valid','reserved','gap','short']:
                golden=self.fixture(p,'sweep',mut)
                with self.assertRaises((AssertionError,ValueError)):verify(p,'a','b','sweep',golden)


if __name__=='__main__':unittest.main()

