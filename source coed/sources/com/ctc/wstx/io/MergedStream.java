package com.ctc.wstx.io;

import com.ctc.wstx.api.ReaderConfig;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class MergedStream extends InputStream {
    private final ReaderConfig mConfig;
    private byte[] mData;
    private final int mEnd;
    private final InputStream mIn;
    private int mPtr;

    public MergedStream(ReaderConfig readerConfig, InputStream inputStream, byte[] bArr, int i10, int i11) {
        if (inputStream == null) {
            throw new IllegalArgumentException("InputStream `in` should not be `null`");
        }
        this.mConfig = readerConfig;
        this.mIn = inputStream;
        this.mData = bArr;
        this.mPtr = i10;
        this.mEnd = i11;
    }

    private void freeMergedBuffer() {
        byte[] bArr = this.mData;
        if (bArr != null) {
            this.mData = null;
            ReaderConfig readerConfig = this.mConfig;
            if (readerConfig != null) {
                readerConfig.freeFullBBuffer(bArr);
            }
        }
    }

    @Override // java.io.InputStream
    public int available() throws IOException {
        return this.mData != null ? this.mEnd - this.mPtr : this.mIn.available();
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        freeMergedBuffer();
        this.mIn.close();
    }

    @Override // java.io.InputStream
    public synchronized void mark(int i10) {
        if (this.mData == null) {
            this.mIn.mark(i10);
        }
    }

    @Override // java.io.InputStream
    public boolean markSupported() {
        return this.mData == null && this.mIn.markSupported();
    }

    @Override // java.io.InputStream
    public int read() throws IOException {
        byte[] bArr = this.mData;
        if (bArr == null) {
            return this.mIn.read();
        }
        int i10 = this.mPtr;
        int i11 = i10 + 1;
        this.mPtr = i11;
        int i12 = bArr[i10] & 255;
        if (i11 >= this.mEnd) {
            freeMergedBuffer();
        }
        return i12;
    }

    @Override // java.io.InputStream
    public int read(byte[] bArr) throws IOException {
        return read(bArr, 0, bArr.length);
    }

    @Override // java.io.InputStream
    public int read(byte[] bArr, int i10, int i11) throws IOException {
        byte[] bArr2 = this.mData;
        if (bArr2 == null) {
            return this.mIn.read(bArr, i10, i11);
        }
        int i12 = this.mEnd;
        int i13 = this.mPtr;
        int i14 = i12 - i13;
        if (i11 > i14) {
            i11 = i14;
        }
        System.arraycopy(bArr2, i13, bArr, i10, i11);
        int i15 = this.mPtr + i11;
        this.mPtr = i15;
        if (i15 >= this.mEnd) {
            freeMergedBuffer();
        }
        return i11;
    }

    @Override // java.io.InputStream
    public synchronized void reset() throws IOException {
        if (this.mData == null) {
            this.mIn.reset();
        }
    }

    @Override // java.io.InputStream
    public long skip(long j) throws IOException {
        long j10;
        if (this.mData != null) {
            int i10 = this.mEnd;
            int i11 = this.mPtr;
            j10 = i10 - i11;
            if (j10 > j) {
                this.mPtr = i11 + ((int) j);
                return j;
            }
            freeMergedBuffer();
            j -= j10;
        } else {
            j10 = 0;
        }
        return j > 0 ? this.mIn.skip(j) + j10 : j10;
    }
}
