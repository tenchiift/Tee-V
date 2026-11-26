package com.ctc.wstx.io;

import a0.g;
import androidx.appcompat.widget.z;
import com.ctc.wstx.api.ReaderConfig;
import java.io.CharConversionException;
import java.io.IOException;
import java.io.InputStream;
import java.io.Reader;

/* JADX INFO: loaded from: classes.dex */
abstract class BaseReader extends Reader {
    static final char CHAR_DEL = 127;
    protected static final char CONVERT_LSEP_TO = '\n';
    protected static final char CONVERT_NEL_TO = '\n';
    protected static final char NULL_BYTE = 0;
    protected static final char NULL_CHAR = 0;
    protected byte[] mByteBuffer;
    protected int mByteBufferEnd;
    protected int mBytePtr;
    protected final ReaderConfig mConfig;
    private InputStream mIn;
    private final boolean mRecycleBuffer;
    protected char[] mTmpBuf = null;

    public BaseReader(ReaderConfig readerConfig, InputStream inputStream, byte[] bArr, int i10, int i11, boolean z10) {
        this.mConfig = readerConfig;
        this.mIn = inputStream;
        this.mByteBuffer = bArr;
        this.mBytePtr = i10;
        this.mByteBufferEnd = i11;
        this.mRecycleBuffer = z10;
    }

    public final boolean canModifyBuffer() {
        return this.mRecycleBuffer;
    }

    @Override // java.io.Reader, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        InputStream inputStream = this.mIn;
        if (inputStream != null) {
            this.mIn = null;
            freeBuffers();
            inputStream.close();
        }
    }

    public final void freeBuffers() {
        byte[] bArr;
        if (!this.mRecycleBuffer || (bArr = this.mByteBuffer) == null) {
            return;
        }
        this.mByteBuffer = null;
        ReaderConfig readerConfig = this.mConfig;
        if (readerConfig != null) {
            readerConfig.freeFullBBuffer(bArr);
        }
    }

    public final InputStream getStream() {
        return this.mIn;
    }

    @Override // java.io.Reader
    public int read() throws IOException {
        if (this.mTmpBuf == null) {
            this.mTmpBuf = new char[1];
        }
        if (read(this.mTmpBuf, 0, 1) < 1) {
            return -1;
        }
        return this.mTmpBuf[0];
    }

    public final int readBytes() throws IOException {
        this.mBytePtr = 0;
        this.mByteBufferEnd = 0;
        InputStream inputStream = this.mIn;
        if (inputStream == null) {
            return -1;
        }
        byte[] bArr = this.mByteBuffer;
        int i10 = inputStream.read(bArr, 0, bArr.length);
        if (i10 > 0) {
            this.mByteBufferEnd = i10;
        }
        return i10;
    }

    public final int readBytesAt(int i10) throws IOException {
        InputStream inputStream = this.mIn;
        if (inputStream == null) {
            return -1;
        }
        byte[] bArr = this.mByteBuffer;
        int i11 = inputStream.read(bArr, i10, bArr.length - i10);
        if (i11 > 0) {
            this.mByteBufferEnd += i11;
        }
        return i11;
    }

    public void reportBounds(char[] cArr, int i10, int i11) throws IOException {
        throw new ArrayIndexOutOfBoundsException(g.c(z.f("read(buf,", i10, ",", i11, "), cbuf["), cArr.length, "]"));
    }

    public void reportInvalidXml11(int i10, int i11, int i12) throws IOException {
        StringBuilder sb2 = new StringBuilder("Invalid character 0x");
        sb2.append(Integer.toHexString(i10));
        sb2.append(", can only be included in xml 1.1 using character entities (at char #");
        sb2.append(i12);
        sb2.append(", byte #");
        throw new CharConversionException(g.c(sb2, i11, ")"));
    }

    public void reportStrangeStream() throws IOException {
        throw new IOException("Strange I/O stream, returned 0 bytes on read");
    }

    public abstract void setXmlCompliancy(int i10);
}
