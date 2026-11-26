package org.codehaus.stax2.ri.typed;

import org.codehaus.stax2.typed.Base64Variant;

/* JADX INFO: loaded from: classes.dex */
public class SimpleValueEncoder {
    protected final char[] mBuffer = new char[500];
    protected final ValueEncoderFactory mEncoderFactory = new ValueEncoderFactory();

    public String encode(AsciiValueEncoder asciiValueEncoder) {
        char[] cArr = this.mBuffer;
        int iEncodeMore = asciiValueEncoder.encodeMore(cArr, 0, cArr.length);
        if (asciiValueEncoder.isCompleted()) {
            return new String(this.mBuffer, 0, iEncodeMore);
        }
        StringBuffer stringBuffer = new StringBuffer(this.mBuffer.length << 1);
        stringBuffer.append(this.mBuffer, 0, iEncodeMore);
        do {
            char[] cArr2 = this.mBuffer;
            stringBuffer.append(this.mBuffer, 0, asciiValueEncoder.encodeMore(cArr2, 0, cArr2.length));
        } while (!asciiValueEncoder.isCompleted());
        return stringBuffer.toString();
    }

    public String encodeAsString(Base64Variant base64Variant, byte[] bArr, int i10, int i11) {
        return encode(this.mEncoderFactory.getEncoder(base64Variant, bArr, i10, i11));
    }

    public String encodeAsString(double[] dArr, int i10, int i11) {
        return encode(this.mEncoderFactory.getEncoder(dArr, i10, i11));
    }

    public String encodeAsString(float[] fArr, int i10, int i11) {
        return encode(this.mEncoderFactory.getEncoder(fArr, i10, i11));
    }

    public String encodeAsString(int[] iArr, int i10, int i11) {
        return encode(this.mEncoderFactory.getEncoder(iArr, i10, i11));
    }

    public String encodeAsString(long[] jArr, int i10, int i11) {
        return encode(this.mEncoderFactory.getEncoder(jArr, i10, i11));
    }
}
