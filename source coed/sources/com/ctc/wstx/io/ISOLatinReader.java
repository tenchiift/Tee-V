package com.ctc.wstx.io;

import com.ctc.wstx.api.ReaderConfig;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class ISOLatinReader extends BaseReader {
    int mByteCount;
    boolean mXml11;

    public ISOLatinReader(ReaderConfig readerConfig, InputStream inputStream, byte[] bArr, int i10, int i11, boolean z10) {
        super(readerConfig, inputStream, bArr, i10, i11, z10);
        this.mXml11 = false;
        this.mByteCount = 0;
    }

    @Override // com.ctc.wstx.io.BaseReader, java.io.Reader, java.io.Closeable, java.lang.AutoCloseable
    public /* bridge */ /* synthetic */ void close() throws IOException {
        super.close();
    }

    @Override // com.ctc.wstx.io.BaseReader, java.io.Reader
    public /* bridge */ /* synthetic */ int read() throws IOException {
        return super.read();
    }

    @Override // java.io.Reader
    public int read(char[] cArr, int i10, int i11) throws IOException {
        if (i10 < 0 || i10 + i11 > cArr.length) {
            reportBounds(cArr, i10, i11);
        }
        if (this.mByteBuffer == null) {
            return -1;
        }
        if (i11 < 1) {
            return 0;
        }
        int i12 = this.mByteBufferEnd;
        int bytes = i12 - this.mBytePtr;
        if (bytes <= 0) {
            this.mByteCount += i12;
            bytes = readBytes();
            if (bytes <= 0) {
                if (bytes == 0) {
                    reportStrangeStream();
                }
                freeBuffers();
                return -1;
            }
        }
        if (i11 > bytes) {
            i11 = bytes;
        }
        int i13 = this.mBytePtr;
        int i14 = i13 + i11;
        if (this.mXml11) {
            while (i13 < i14) {
                int i15 = i13 + 1;
                char c10 = (char) (this.mByteBuffer[i13] & 255);
                if (c10 >= 127 && c10 <= 159) {
                    if (c10 == 133) {
                        c10 = '\n';
                    } else {
                        int i16 = this.mByteCount + i15;
                        reportInvalidXml11(c10, i16, i16);
                    }
                }
                cArr[i10] = c10;
                i10++;
                i13 = i15;
            }
        } else {
            while (i13 < i14) {
                cArr[i10] = (char) (this.mByteBuffer[i13] & 255);
                i10++;
                i13++;
            }
        }
        this.mBytePtr = i14;
        return i11;
    }

    @Override // com.ctc.wstx.io.BaseReader
    public void setXmlCompliancy(int i10) {
        this.mXml11 = i10 == 272;
    }
}
