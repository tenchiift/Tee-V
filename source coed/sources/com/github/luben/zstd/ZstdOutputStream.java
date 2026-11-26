package com.github.luben.zstd;

import java.io.FilterOutputStream;
import java.io.IOException;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes.dex */
public class ZstdOutputStream extends FilterOutputStream {
    private ZstdOutputStreamNoFinalizer inner;

    public ZstdOutputStream(OutputStream outputStream) throws IOException {
        this(outputStream, NoPool.INSTANCE);
    }

    public ZstdOutputStream(OutputStream outputStream, int i10) throws IOException {
        this(outputStream, NoPool.INSTANCE);
        this.inner.setLevel(i10);
    }

    @Deprecated
    public ZstdOutputStream(OutputStream outputStream, int i10, boolean z10) throws IOException {
        super(outputStream);
        ZstdOutputStreamNoFinalizer zstdOutputStreamNoFinalizer = new ZstdOutputStreamNoFinalizer(outputStream, i10);
        this.inner = zstdOutputStreamNoFinalizer;
        zstdOutputStreamNoFinalizer.setCloseFrameOnFlush(z10);
    }

    @Deprecated
    public ZstdOutputStream(OutputStream outputStream, int i10, boolean z10, boolean z11) throws IOException {
        super(outputStream);
        ZstdOutputStreamNoFinalizer zstdOutputStreamNoFinalizer = new ZstdOutputStreamNoFinalizer(outputStream, i10);
        this.inner = zstdOutputStreamNoFinalizer;
        zstdOutputStreamNoFinalizer.setCloseFrameOnFlush(z10);
        this.inner.setChecksum(z11);
    }

    public ZstdOutputStream(OutputStream outputStream, BufferPool bufferPool) throws IOException {
        super(outputStream);
        this.inner = new ZstdOutputStreamNoFinalizer(outputStream, bufferPool);
    }

    public ZstdOutputStream(OutputStream outputStream, BufferPool bufferPool, int i10) throws IOException {
        this(outputStream, bufferPool);
        this.inner.setLevel(i10);
    }

    public static long recommendedCOutSize() {
        return ZstdOutputStreamNoFinalizer.recommendedCOutSize();
    }

    @Override // java.io.FilterOutputStream, java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.inner.close();
    }

    public void finalize() throws Throwable {
        close();
    }

    @Override // java.io.FilterOutputStream, java.io.OutputStream, java.io.Flushable
    public void flush() throws IOException {
        this.inner.flush();
    }

    public ZstdOutputStream setChainLog(int i10) throws IOException {
        this.inner.setChainLog(i10);
        return this;
    }

    public ZstdOutputStream setChecksum(boolean z10) throws IOException {
        this.inner.setChecksum(z10);
        return this;
    }

    public ZstdOutputStream setCloseFrameOnFlush(boolean z10) {
        this.inner.setCloseFrameOnFlush(z10);
        return this;
    }

    public ZstdOutputStream setDict(ZstdDictCompress zstdDictCompress) throws IOException {
        this.inner.setDict(zstdDictCompress);
        return this;
    }

    public ZstdOutputStream setDict(byte[] bArr) throws IOException {
        this.inner.setDict(bArr);
        return this;
    }

    @Deprecated
    public void setFinalize(boolean z10) {
    }

    public ZstdOutputStream setHashLog(int i10) throws IOException {
        this.inner.setHashLog(i10);
        return this;
    }

    public ZstdOutputStream setJobSize(int i10) throws IOException {
        this.inner.setJobSize(i10);
        return this;
    }

    public ZstdOutputStream setLevel(int i10) throws IOException {
        this.inner.setLevel(i10);
        return this;
    }

    public ZstdOutputStream setLong(int i10) throws IOException {
        this.inner.setLong(i10);
        return this;
    }

    public ZstdOutputStream setMinMatch(int i10) throws IOException {
        this.inner.setMinMatch(i10);
        return this;
    }

    public ZstdOutputStream setOverlapLog(int i10) throws IOException {
        this.inner.setOverlapLog(i10);
        return this;
    }

    public ZstdOutputStream setSearchLog(int i10) throws IOException {
        this.inner.setSearchLog(i10);
        return this;
    }

    public ZstdOutputStream setStrategy(int i10) throws IOException {
        this.inner.setStrategy(i10);
        return this;
    }

    public ZstdOutputStream setTargetLength(int i10) throws IOException {
        this.inner.setTargetLength(i10);
        return this;
    }

    public ZstdOutputStream setWindowLog(int i10) throws IOException {
        this.inner.setWindowLog(i10);
        return this;
    }

    public ZstdOutputStream setWorkers(int i10) throws IOException {
        this.inner.setWorkers(i10);
        return this;
    }

    @Override // java.io.FilterOutputStream, java.io.OutputStream
    public void write(int i10) throws Throwable {
        this.inner.write(i10);
    }

    @Override // java.io.FilterOutputStream, java.io.OutputStream
    public void write(byte[] bArr, int i10, int i11) throws Throwable {
        this.inner.write(bArr, i10, i11);
    }
}
