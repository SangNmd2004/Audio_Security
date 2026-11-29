"""Public synthetic records exercise paired acquisition checks, not board evidence."""
import csv,math,tempfile,unittest
from pathlib import Path
from paired_capture_checker import verify


def phase(n):
    n&=0xffffffff;w=(n>>6)&1023
    return (32*w*(w-1)+(n&63)*w if (n>>17)&1 else (n&131071)*73)%1024


class Tests(unittest.TestCase):
    def fixture(self,path,mode,mutation=None):
        n=0xffff000f if mode=='sweep' else 0x10000400
        data=[]
        for i in range(4096):
            w=(n>>6)&1023 if (n>>17)&1 else 73
            q=min(1023,max(0,math.floor(511.5*(1+math.sin(math.tau*phase(n)/1024))+.5)))
            a=(1<<53)|(n<<21)|(w<<11)|q
            p=phase(n-7);y=round(2046*math.sin(math.tau*p/1024))
            b=(3<<44)|(p<<34)|(y&65535)
            if i==20:
                if mutation=='paper':a^=1
                if mutation=='phase':b^=1<<34
                if mutation=='metadata':a^=1<<11
                if mutation=='valid':b^=1<<44
                if mutation=='zero_dds':b&=~65535
            if mutation=='gain':b=(b&~65535)|((y//4)&65535)
            data.append([i,f'{a:016x}',f'{b:016x}'])
            n=(n+(32 if mode=='sweep' else 1))&0xffffffff
            if mode=='sweep' and not ((n>>17)&1):n=(n+131072)&0xffffffff
        if mutation=='gap':data[20]=data[21]
        if mutation=='short':data.pop()
        with path.open('w',newline='') as f:
            wr=csv.writer(f);wr.writerow(['Sample in Buffer','a[63:0]','b[63:0]'])
            wr.writerow(['Radix - UNSIGNED','HEX','HEX']);wr.writerows(data)

    def test_modes_and_corruption(self):
        with tempfile.TemporaryDirectory() as tmp:
            p=Path(tmp)/'fixture.csv'
            for mode in ['sweep','dense']:
                self.fixture(p,mode)
                self.assertEqual(verify(p,'a','b',mode)['data_pairs'],4096)
            for mut in ['paper','phase','metadata','valid','gain','gap','short']:
                self.fixture(p,'sweep',mut)
                with self.assertRaises((AssertionError,ValueError)):verify(p,'a','b','sweep')


if __name__=='__main__':unittest.main()
