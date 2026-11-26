package org.iq80.snappy;

import java.io.IOException;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes.dex */
abstract class AbstractSnappyOutputStream extends OutputStream {
    private final int blockSize;
    private final byte[] buffer;
    private boolean closed;
    private final double minCompressionRatio;
    private final OutputStream out;
    private final byte[] outputBuffer;
    private int position;
    private final BufferRecycler recycler;

    public AbstractSnappyOutputStream(OutputStream outputStream, int i10, double d10) throws IOException {
        this.out = (OutputStream) SnappyInternalUtils.checkNotNull(outputStream, "out is null", new Object[0]);
        SnappyInternalUtils.checkArgument(d10 > 0.0d && d10 <= 1.0d, "minCompressionRatio %1s must be between (0,1.0].", Double.valueOf(d10));
        this.minCompressionRatio = d10;
        BufferRecycler bufferRecyclerInstance = BufferRecycler.instance();
        this.recycler = bufferRecyclerInstance;
        this.blockSize = i10;
        this.buffer = bufferRecyclerInstance.allocOutputBuffer(i10);
        this.outputBuffer = bufferRecyclerInstance.allocEncodingBuffer(Snappy.maxCompressedLength(i10));
        writeHeader(outputStream);
    }

    private void copyToBuffer(byte[] bArr, int i10, int i11) {
        System.arraycopy(bArr, i10, this.buffer, this.position, i11);
        this.position += i11;
    }

    private void flushBuffer() throws IOException {
        int i10 = this.position;
        if (i10 > 0) {
            writeCompressed(this.buffer, 0, i10);
            this.position = 0;
        }
    }

    private void writeCompressed(byte[] bArr, int i10, int i11) throws IOException {
        int iCalculateCRC32C = calculateCRC32C(bArr, i10, i11);
        int iCompress = Snappy.compress(bArr, i10, i11, this.outputBuffer, 0);
        if (((double) iCompress) / ((double) i11) <= this.minCompressionRatio) {
            writeBlock(this.out, this.outputBuffer, 0, iCompress, true, iCalculateCRC32C);
        } else {
            writeBlock(this.out, bArr, i10, i11, false, iCalculateCRC32C);
        }
    }

    public int calculateCRC32C(byte[] bArr, int i10, int i11) {
        return Crc32C.maskedCrc32c(bArr, i10, i11);
    }

    @Override // java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        if (this.closed) {
            return;
        }
        try {
            flush();
            this.out.close();
        } finally {
            this.closed = true;
            this.recycler.releaseOutputBuffer(this.outputBuffer);
            this.recycler.releaseEncodeBuffer(this.buffer);
        }
    }

    @Override // java.io.OutputStream, java.io.Flushable
    public final void flush() throws IOException {
        if (this.closed) {
            throw new IOException("Stream is closed");
        }
        flushBuffer();
        this.out.flush();
    }

    @Override // java.io.OutputStream
    public void write(int i10) throws IOException {
        if (this.closed) {
            throw new IOException("Stream is closed");
        }
        if (this.position >= this.blockSize) {
            flushBuffer();
        }
        byte[] bArr = this.buffer;
        int i11 = this.position;
        this.position = i11 + 1;
        bArr[i11] = (byte) i10;
    }

    @Override // java.io.OutputStream
    public void write(byte[] bArr, int i10, int i11) throws IOException {
        SnappyInternalUtils.checkNotNull(bArr, "input is null", new Object[0]);
        SnappyInternalUtils.checkPositionIndexes(i10, i10 + i11, bArr.length);
        if (this.closed) {
            throw new IOException("Stream is closed");
        }
        int i12 = this.blockSize;
        int i13 = this.position;
        int i14 = i12 - i13;
        if (i14 >= i11) {
            copyToBuffer(bArr, i10, i11);
            return;
        }
        if (i13 > 0) {
            copyToBuffer(bArr, i10, i14);
            flushBuffer();
            i10 += i14;
            i11 -= i14;
        }
        while (true) {
            int i15 = this.blockSize;
            if (i11 < i15) {
                copyToBuffer(bArr, i10, i11);
                return;
            }
            writeCompressed(bArr, i10, i15);
            int i16 = this.blockSize;
            i10 += i16;
            i11 -= i16;
        }
    }

    public abstract void writeBlock(OutputStream outputStream, byte[] bArr, int i10, int i11, boolean z10, int i12) throws IOException;

    public abstract void writeHeader(OutputStream outputStream) throws IOException;
}
