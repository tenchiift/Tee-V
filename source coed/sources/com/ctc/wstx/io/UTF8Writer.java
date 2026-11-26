package com.ctc.wstx.io;

import com.ctc.wstx.api.WriterConfig;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import java.io.IOException;
import java.io.OutputStream;
import java.io.Writer;

/* JADX INFO: loaded from: classes.dex */
public final class UTF8Writer extends Writer implements CompletelyCloseable {
    private static final int DEFAULT_BUF_LEN = 4000;
    static final int SURR1_FIRST = 55296;
    static final int SURR1_LAST = 56319;
    static final int SURR2_FIRST = 56320;
    static final int SURR2_LAST = 57343;
    final boolean mAutoCloseOutput;
    final WriterConfig mConfig;
    final OutputStream mOut;
    byte[] mOutBuffer;
    final int mOutBufferLast;
    int mOutPtr;
    int mSurrogate = 0;

    public UTF8Writer(WriterConfig writerConfig, OutputStream outputStream, boolean z10) {
        this.mConfig = writerConfig;
        this.mAutoCloseOutput = z10;
        this.mOut = outputStream;
        byte[] bArrAllocFullBBuffer = writerConfig == null ? new byte[DEFAULT_BUF_LEN] : writerConfig.allocFullBBuffer(DEFAULT_BUF_LEN);
        this.mOutBuffer = bArrAllocFullBBuffer;
        this.mOutBufferLast = bArrAllocFullBBuffer.length - 4;
        this.mOutPtr = 0;
    }

    private final void _close(boolean z10) throws IOException {
        byte[] bArr = this.mOutBuffer;
        if (bArr != null) {
            this.mOutBuffer = null;
            int i10 = this.mOutPtr;
            if (i10 > 0) {
                this.mOut.write(bArr, 0, i10);
                this.mOutPtr = 0;
            }
            WriterConfig writerConfig = this.mConfig;
            if (writerConfig != null) {
                writerConfig.freeFullBBuffer(bArr);
            }
        }
        if (z10) {
            this.mOut.close();
        }
        int i11 = this.mSurrogate;
        if (i11 > 0) {
            this.mSurrogate = 0;
            throwIllegal(i11);
        }
    }

    private final int _convertSurrogate(int i10) throws IOException {
        int i11 = this.mSurrogate;
        this.mSurrogate = 0;
        if (i10 >= 56320 && i10 <= 57343) {
            return (i10 - 56320) + ((i11 - 55296) << 10) + 65536;
        }
        throw new IOException("Broken surrogate pair: first char 0x" + Integer.toHexString(i11) + ", second 0x" + Integer.toHexString(i10) + "; illegal combination");
    }

    private void throwIllegal(int i10) throws IOException {
        if (i10 > 1114111) {
            throw new IOException("Illegal character point (0x" + Integer.toHexString(i10) + ") to output; max is 0x10FFFF as per RFC 3629");
        }
        if (i10 < 55296) {
            throw new IOException("Illegal character point (0x" + Integer.toHexString(i10) + ") to output");
        }
        if (i10 <= 56319) {
            throw new IOException("Unmatched first part of surrogate pair (0x" + Integer.toHexString(i10) + ")");
        }
        throw new IOException("Unmatched second part of surrogate pair (0x" + Integer.toHexString(i10) + ")");
    }

    @Override // java.io.Writer, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        _close(this.mAutoCloseOutput);
    }

    @Override // com.ctc.wstx.io.CompletelyCloseable
    public void closeCompletely() throws IOException {
        _close(true);
    }

    @Override // java.io.Writer, java.io.Flushable
    public void flush() throws IOException {
        byte[] bArr;
        int i10 = this.mOutPtr;
        if (i10 > 0 && (bArr = this.mOutBuffer) != null) {
            this.mOut.write(bArr, 0, i10);
            this.mOutPtr = 0;
        }
        this.mOut.flush();
    }

    @Override // java.io.Writer
    public void write(int i10) throws IOException {
        int i11;
        if (this.mSurrogate > 0) {
            i10 = _convertSurrogate(i10);
        } else if (i10 >= 55296 && i10 <= 57343) {
            if (i10 > 56319) {
                throwIllegal(i10);
            }
            this.mSurrogate = i10;
            return;
        }
        int i12 = this.mOutPtr;
        if (i12 >= this.mOutBufferLast) {
            this.mOut.write(this.mOutBuffer, 0, i12);
            this.mOutPtr = 0;
        }
        if (i10 < 128) {
            byte[] bArr = this.mOutBuffer;
            int i13 = this.mOutPtr;
            this.mOutPtr = i13 + 1;
            bArr[i13] = (byte) i10;
            return;
        }
        int i14 = this.mOutPtr;
        if (i10 < 2048) {
            byte[] bArr2 = this.mOutBuffer;
            int i15 = i14 + 1;
            bArr2[i14] = (byte) ((i10 >> 6) | 192);
            i11 = i14 + 2;
            bArr2[i15] = (byte) ((i10 & 63) | 128);
        } else if (i10 <= 65535) {
            byte[] bArr3 = this.mOutBuffer;
            bArr3[i14] = (byte) ((i10 >> 12) | 224);
            int i16 = i14 + 2;
            bArr3[i14 + 1] = (byte) (((i10 >> 6) & 63) | 128);
            i11 = i14 + 3;
            bArr3[i16] = (byte) ((i10 & 63) | 128);
        } else {
            if (i10 > 1114111) {
                throwIllegal(i10);
            }
            byte[] bArr4 = this.mOutBuffer;
            bArr4[i14] = (byte) ((i10 >> 18) | ct.f14579i);
            bArr4[i14 + 1] = (byte) (((i10 >> 12) & 63) | 128);
            int i17 = i14 + 3;
            bArr4[i14 + 2] = (byte) (((i10 >> 6) & 63) | 128);
            i11 = i14 + 4;
            bArr4[i17] = (byte) ((i10 & 63) | 128);
        }
        this.mOutPtr = i11;
    }

    @Override // java.io.Writer
    public void write(String str) throws IOException {
        write(str, 0, str.length());
    }

    @Override // java.io.Writer
    public void write(String str, int i10, int i11) throws IOException {
        if (i11 < 2) {
            if (i11 == 1) {
                write(str.charAt(i10));
                return;
            }
            return;
        }
        if (this.mSurrogate > 0) {
            i11--;
            write(_convertSurrogate(str.charAt(i10)));
            i10++;
        }
        int i12 = this.mOutPtr;
        byte[] bArr = this.mOutBuffer;
        int i13 = this.mOutBufferLast;
        int i14 = i11 + i10;
        while (i10 < i14) {
            if (i12 >= i13) {
                this.mOut.write(bArr, 0, i12);
                i12 = 0;
            }
            int i15 = i10 + 1;
            char cCharAt = str.charAt(i10);
            if (cCharAt < 128) {
                int i16 = i12 + 1;
                bArr[i12] = (byte) cCharAt;
                int i17 = i14 - i15;
                int i18 = i13 - i16;
                if (i17 > i18) {
                    i17 = i18;
                }
                int i19 = i17 + i15;
                while (true) {
                    i10 = i15;
                    i12 = i16;
                    if (i10 >= i19) {
                        continue;
                    } else {
                        i15 = i10 + 1;
                        cCharAt = str.charAt(i10);
                        if (cCharAt < 128) {
                            i16 = i12 + 1;
                            bArr[i12] = (byte) cCharAt;
                        }
                    }
                }
            }
            if (cCharAt < 2048) {
                int i20 = i12 + 1;
                bArr[i12] = (byte) ((cCharAt >> 6) | 192);
                i12 += 2;
                bArr[i20] = (byte) ((cCharAt & '?') | 128);
            } else if (cCharAt < 55296 || cCharAt > 57343) {
                bArr[i12] = (byte) ((cCharAt >> '\f') | 224);
                int i21 = i12 + 2;
                bArr[i12 + 1] = (byte) (((cCharAt >> 6) & 63) | 128);
                i12 += 3;
                bArr[i21] = (byte) ((cCharAt & '?') | 128);
            } else {
                if (cCharAt > 56319) {
                    this.mOutPtr = i12;
                    throwIllegal(cCharAt);
                }
                this.mSurrogate = cCharAt;
                if (i15 >= i14) {
                    break;
                }
                i10 = i15 + 1;
                int i_convertSurrogate = _convertSurrogate(str.charAt(i15));
                if (i_convertSurrogate > 1114111) {
                    this.mOutPtr = i12;
                    throwIllegal(i_convertSurrogate);
                }
                bArr[i12] = (byte) ((i_convertSurrogate >> 18) | ct.f14579i);
                bArr[i12 + 1] = (byte) (((i_convertSurrogate >> 12) & 63) | 128);
                int i22 = i12 + 3;
                bArr[i12 + 2] = (byte) (((i_convertSurrogate >> 6) & 63) | 128);
                i12 += 4;
                bArr[i22] = (byte) ((i_convertSurrogate & 63) | 128);
            }
            i10 = i15;
        }
        this.mOutPtr = i12;
    }

    @Override // java.io.Writer
    public void write(char[] cArr) throws IOException {
        write(cArr, 0, cArr.length);
    }

    @Override // java.io.Writer
    public void write(char[] cArr, int i10, int i11) throws IOException {
        if (i11 < 2) {
            if (i11 == 1) {
                write(cArr[i10]);
                return;
            }
            return;
        }
        if (this.mSurrogate > 0) {
            i11--;
            write(_convertSurrogate(cArr[i10]));
            i10++;
        }
        int i12 = this.mOutPtr;
        byte[] bArr = this.mOutBuffer;
        int i13 = this.mOutBufferLast;
        int i14 = i11 + i10;
        while (i10 < i14) {
            if (i12 >= i13) {
                this.mOut.write(bArr, 0, i12);
                i12 = 0;
            }
            int i15 = i10 + 1;
            char c10 = cArr[i10];
            if (c10 < 128) {
                int i16 = i12 + 1;
                bArr[i12] = (byte) c10;
                int i17 = i14 - i15;
                int i18 = i13 - i16;
                if (i17 > i18) {
                    i17 = i18;
                }
                int i19 = i17 + i15;
                while (true) {
                    i10 = i15;
                    i12 = i16;
                    if (i10 >= i19) {
                        continue;
                    } else {
                        i15 = i10 + 1;
                        c10 = cArr[i10];
                        if (c10 < 128) {
                            i16 = i12 + 1;
                            bArr[i12] = (byte) c10;
                        }
                    }
                }
            }
            if (c10 < 2048) {
                int i20 = i12 + 1;
                bArr[i12] = (byte) ((c10 >> 6) | 192);
                i12 += 2;
                bArr[i20] = (byte) ((c10 & '?') | 128);
            } else if (c10 < 55296 || c10 > 57343) {
                bArr[i12] = (byte) ((c10 >> '\f') | 224);
                int i21 = i12 + 2;
                bArr[i12 + 1] = (byte) (((c10 >> 6) & 63) | 128);
                i12 += 3;
                bArr[i21] = (byte) ((c10 & '?') | 128);
            } else {
                if (c10 > 56319) {
                    this.mOutPtr = i12;
                    throwIllegal(c10);
                }
                this.mSurrogate = c10;
                if (i15 >= i14) {
                    break;
                }
                i10 = i15 + 1;
                int i_convertSurrogate = _convertSurrogate(cArr[i15]);
                if (i_convertSurrogate > 1114111) {
                    this.mOutPtr = i12;
                    throwIllegal(i_convertSurrogate);
                }
                bArr[i12] = (byte) ((i_convertSurrogate >> 18) | ct.f14579i);
                bArr[i12 + 1] = (byte) (((i_convertSurrogate >> 12) & 63) | 128);
                int i22 = i12 + 3;
                bArr[i12 + 2] = (byte) (((i_convertSurrogate >> 6) & 63) | 128);
                i12 += 4;
                bArr[i22] = (byte) ((i_convertSurrogate & 63) | 128);
            }
            i10 = i15;
        }
        this.mOutPtr = i12;
    }
}
