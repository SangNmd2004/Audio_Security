"""Independent integer model of the current generated codec and 51-tap FIR.

Exact integer equality was checked against the vendor FIR RTL simulation. This
models the project's sign/adaptive-delta codec, not an IMA/G.726 file format.
"""
import numpy as np

COEFFICIENTS = [70,95,115,90,6,-129,-280,-390,-398,-267,-10,301,551,615,412,-48,
                -645,-1160,-1341,-976,21,1560,3379,5098,6328,6774,6328,5098,3379,
                1560,21,-976,-1341,-1160,-645,-48,412,615,551,301,-10,-267,-398,
                -390,-280,-129,6,90,115,95,70]
def saturate32(n): return max(-2**31,min(2**31-1,n))
def model_raw(pcm16, total=None):
    count=len(pcm16)
    if total is None: total=(count+64+31)&~31
    if total<count: raise ValueError('Total is shorter than input')
    prediction=np.zeros(total,dtype=np.int64)
    integral=0; step=104858; previous=0
    for i in range(total):
        sample=int(pcm16[i])*32 if i<count else 0
        pred=saturate32((1038090*integral)//(1<<20))
        prediction[i]=pred
        difference=saturate32(sample-pred)
        code=(difference>0)-(difference<0)
        step=max(10486,min(524288,step*2 if code==previous else step//2))
        integral=saturate32(pred+code*step); previous=code
    # Decoder arithmetic retains two enabled-sample pipeline stages relative
    # to the encoder's predictor; predictor itself is one sample causal.
    decoded=np.zeros(total,dtype=np.int64); decoded[2:]=prediction[:-2]
    quantized=np.array(COEFFICIENTS,dtype=np.int64)*4
    return np.convolve(decoded,quantized)[:total]//(1<<18)
def model_pcm(pcm16):
    raw=model_raw(pcm16)
    return np.clip(raw[28:28+len(pcm16)]//16,-32768,32767).astype('<i2')
