package com.github.luben.zstd;

import androidx.appcompat.widget.z;
import com.github.luben.zstd.util.Native;
import java.io.FilterInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public class ZstdInputStreamNoFinalizer extends FilterInputStream {
    private static final int srcBuffSize;
    private final BufferPool bufferPool;
    private long dstPos;
    private boolean frameFinished;
    private boolean isClosed;
    private boolean isContinuous;
    private boolean needRead;
    private final byte[] src;
    private final ByteBuffer srcByteBuffer;
    private long srcPos;
    private long srcSize;
    private final long stream;

    static {
        Native.load();
        srcBuffSize = (int) recommendedDInSize();
    }

    public ZstdInputStreamNoFinalizer(InputStream inputStream) throws IOException {
        this(inputStream, NoPool.INSTANCE);
    }

    public ZstdInputStreamNoFinalizer(InputStream inputStream, BufferPool bufferPool) throws IOException {
        super(inputStream);
        this.dstPos = 0L;
        this.srcPos = 0L;
        this.srcSize = 0L;
        this.needRead = true;
        this.isContinuous = false;
        this.frameFinished = true;
        this.isClosed = false;
        this.bufferPool = bufferPool;
        ByteBuffer arrayBackedBuffer = Zstd.getArrayBackedBuffer(bufferPool, srcBuffSize);
        this.srcByteBuffer = arrayBackedBuffer;
        this.src = arrayBackedBuffer.array();
        synchronized (this) {
            long jCreateDStream = createDStream();
            this.stream = jCreateDStream;
            initDStream(jCreateDStream);
        }
    }

    private static native long createDStream();

    private native int decompressStream(long j, byte[] bArr, int i10, byte[] bArr2, int i11);

    private static native int freeDStream(long j);

    private native int initDStream(long j);

    public static native long recommendedDInSize();

    public static native long recommendedDOutSize();

    @Override // java.io.FilterInputStream, java.io.InputStream
    public synchronized int available() throws IOException {
        if (this.isClosed) {
            throw new IOException("Stream closed");
        }
        if (!this.needRead) {
            return 1;
        }
        return ((FilterInputStream) this).in.available();
    }

    @Override // java.io.FilterInputStream, java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public synchronized void close() throws IOException {
        if (this.isClosed) {
            return;
        }
        this.isClosed = true;
        this.bufferPool.release(this.srcByteBuffer);
        freeDStream(this.stream);
        ((FilterInputStream) this).in.close();
    }

    public synchronized boolean getContinuous() {
        return this.isContinuous;
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public boolean markSupported() {
        return false;
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public synchronized int read() throws IOException {
        try {
            byte[] bArr = new byte[1];
            int internal = 0;
            while (internal == 0) {
                internal = readInternal(bArr, 0, 1);
            }
            if (internal != 1) {
                return -1;
            }
            return bArr[0] & 255;
        } catch (Throwable th2) {
            throw th2;
        }
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public synchronized int read(byte[] bArr, int i10, int i11) throws IOException {
        if (i10 >= 0) {
            if (i11 <= bArr.length - i10) {
                int internal = 0;
                if (i11 == 0) {
                    return 0;
                }
                while (internal == 0) {
                    internal = readInternal(bArr, i10, i11);
                }
                return internal;
            }
        }
        throw new IndexOutOfBoundsException("Requested length " + i11 + " from offset " + i10 + " in buffer of size " + bArr.length);
    }

    public int readInternal(byte[] bArr, int i10, int i11) throws IOException {
        if (this.isClosed) {
            throw new IOException("Stream closed");
        }
        if (i10 < 0 || i11 > bArr.length - i10) {
            StringBuilder sbF = z.f("Requested length ", i11, " from offset ", i10, " in buffer of size ");
            sbF.append(bArr.length);
            throw new IndexOutOfBoundsException(sbF.toString());
        }
        int i12 = i10 + i11;
        long j = i10;
        this.dstPos = j;
        long j10 = -1;
        while (true) {
            long j11 = this.dstPos;
            long j12 = i12;
            if (j11 >= j12 || j10 >= j11) {
                return (int) (j11 - j);
            }
            boolean z10 = false;
            if (this.needRead && (((FilterInputStream) this).in.available() > 0 || this.dstPos == j)) {
                long j13 = ((FilterInputStream) this).in.read(this.src, 0, srcBuffSize);
                this.srcSize = j13;
                this.srcPos = 0L;
                if (j13 < 0) {
                    this.srcSize = 0L;
                    if (this.frameFinished) {
                        return -1;
                    }
                    if (!this.isContinuous) {
                        throw new ZstdIOException(Zstd.errCorruptionDetected(), "Truncated source");
                    }
                    long j14 = (int) (this.dstPos - j);
                    this.srcSize = j14;
                    if (j14 > 0) {
                        return (int) j14;
                    }
                    return -1;
                }
                this.frameFinished = false;
            }
            long j15 = this.dstPos;
            int iDecompressStream = decompressStream(this.stream, bArr, i12, this.src, (int) this.srcSize);
            long j16 = iDecompressStream;
            if (Zstd.isError(j16)) {
                throw new ZstdIOException(j16);
            }
            if (iDecompressStream == 0) {
                this.frameFinished = true;
                this.needRead = this.srcPos == this.srcSize;
                return (int) (this.dstPos - j);
            }
            if (this.dstPos < j12) {
                z10 = true;
            }
            this.needRead = z10;
            j10 = j15;
        }
    }

    public synchronized ZstdInputStreamNoFinalizer setContinuous(boolean z10) {
        this.isContinuous = z10;
        return this;
    }

    public synchronized ZstdInputStreamNoFinalizer setDict(ZstdDictDecompress zstdDictDecompress) throws IOException {
        zstdDictDecompress.acquireSharedLock();
        try {
            long jLoadFastDictDecompress = Zstd.loadFastDictDecompress(this.stream, zstdDictDecompress);
            if (Zstd.isError(jLoadFastDictDecompress)) {
                throw new ZstdIOException(jLoadFastDictDecompress);
            }
            zstdDictDecompress.releaseSharedLock();
        } catch (Throwable th2) {
            zstdDictDecompress.releaseSharedLock();
            throw th2;
        }
        return this;
    }

    public synchronized ZstdInputStreamNoFinalizer setDict(byte[] bArr) throws IOException {
        long jLoadDictDecompress = Zstd.loadDictDecompress(this.stream, bArr, bArr.length);
        if (Zstd.isError(jLoadDictDecompress)) {
            throw new ZstdIOException(jLoadDictDecompress);
        }
        return this;
    }

    public synchronized ZstdInputStreamNoFinalizer setLongMax(int i10) throws IOException {
        long decompressionLongMax = Zstd.setDecompressionLongMax(this.stream, i10);
        if (Zstd.isError(decompressionLongMax)) {
            throw new ZstdIOException(decompressionLongMax);
        }
        return this;
    }

    public synchronized ZstdInputStreamNoFinalizer setRefMultipleDDicts(boolean z10) throws IOException {
        long refMultipleDDicts = Zstd.setRefMultipleDDicts(this.stream, z10);
        if (Zstd.isError(refMultipleDDicts)) {
            throw new ZstdIOException(refMultipleDDicts);
        }
        return this;
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public synchronized long skip(long j) throws IOException {
        int i10;
        if (this.isClosed) {
            throw new IOException("Stream closed");
        }
        if (j <= 0) {
            return 0L;
        }
        int iRecommendedDOutSize = (int) recommendedDOutSize();
        if (iRecommendedDOutSize > j) {
            iRecommendedDOutSize = (int) j;
        }
        ByteBuffer arrayBackedBuffer = Zstd.getArrayBackedBuffer(this.bufferPool, iRecommendedDOutSize);
        try {
            byte[] bArrArray = arrayBackedBuffer.array();
            long j10 = j;
            while (j10 > 0 && (i10 = read(bArrArray, 0, (int) Math.min(iRecommendedDOutSize, j10))) >= 0) {
                j10 -= (long) i10;
            }
            this.bufferPool.release(arrayBackedBuffer);
            return j - j10;
        } catch (Throwable th2) {
            this.bufferPool.release(arrayBackedBuffer);
            throw th2;
        }
    }
}
