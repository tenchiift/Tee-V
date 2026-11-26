package org.iq80.snappy;

import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
abstract class AbstractSnappyInputStream extends InputStream {
    private byte[] buffer;
    private boolean closed;
    private boolean eof;
    private final byte[] frameHeader;
    private final InputStream in;
    private byte[] input;
    private int position;
    private final BufferRecycler recycler = BufferRecycler.instance();
    private byte[] uncompressed;
    private int valid;
    private final boolean verifyChecksums;

    public enum FrameAction {
        RAW,
        SKIP,
        UNCOMPRESS
    }

    public static final class FrameData {
        final int checkSum;
        final int offset;

        public FrameData(int i10, int i11) {
            this.checkSum = i10;
            this.offset = i11;
        }
    }

    public static final class FrameMetaData {
        final FrameAction frameAction;
        final int length;

        public FrameMetaData(FrameAction frameAction, int i10) {
            this.frameAction = frameAction;
            this.length = i10;
        }
    }

    public AbstractSnappyInputStream(InputStream inputStream, int i10, int i11, boolean z10, byte[] bArr) throws IOException {
        this.in = inputStream;
        this.verifyChecksums = z10;
        allocateBuffersBasedOnSize(i10 + 5);
        this.frameHeader = new byte[i11];
        int length = bArr.length;
        byte[] bArr2 = new byte[length];
        if (SnappyInternalUtils.readBytes(inputStream, bArr2, 0, length) < bArr.length) {
            throw new EOFException("encountered EOF while reading stream header");
        }
        if (!Arrays.equals(bArr, bArr2)) {
            throw new IOException("invalid stream header");
        }
    }

    private void allocateBuffersBasedOnSize(int i10) {
        this.input = this.recycler.allocInputBuffer(i10);
        this.uncompressed = this.recycler.allocDecodeBuffer(i10);
    }

    private boolean ensureBuffer() throws IOException {
        if (available() > 0) {
            return true;
        }
        if (this.eof) {
            return false;
        }
        if (!readBlockHeader()) {
            this.eof = true;
            return false;
        }
        FrameMetaData frameMetaData = getFrameMetaData(this.frameHeader);
        if (FrameAction.SKIP == frameMetaData.frameAction) {
            SnappyInternalUtils.skip(this.in, frameMetaData.length);
            return ensureBuffer();
        }
        int i10 = frameMetaData.length;
        if (i10 > this.input.length) {
            allocateBuffersBasedOnSize(i10);
        }
        int bytes = SnappyInternalUtils.readBytes(this.in, this.input, 0, frameMetaData.length);
        if (bytes != frameMetaData.length) {
            throw new EOFException("unexpectd EOF when reading frame");
        }
        FrameData frameData = getFrameData(this.frameHeader, this.input, bytes);
        if (FrameAction.UNCOMPRESS == frameMetaData.frameAction) {
            int uncompressedLength = Snappy.getUncompressedLength(this.input, frameData.offset);
            if (uncompressedLength > this.uncompressed.length) {
                this.uncompressed = this.recycler.allocDecodeBuffer(uncompressedLength);
            }
            byte[] bArr = this.input;
            int i11 = frameData.offset;
            this.valid = Snappy.uncompress(bArr, i11, bytes - i11, this.uncompressed, 0);
            this.buffer = this.uncompressed;
            this.position = 0;
        } else {
            this.position = frameData.offset;
            this.buffer = this.input;
            this.valid = bytes;
        }
        if (this.verifyChecksums) {
            byte[] bArr2 = this.buffer;
            int i12 = this.position;
            if (frameData.checkSum != Crc32C.maskedCrc32c(bArr2, i12, this.valid - i12)) {
                throw new IOException("Corrupt input: invalid checksum");
            }
        }
        return true;
    }

    private boolean readBlockHeader() throws IOException {
        InputStream inputStream = this.in;
        byte[] bArr = this.frameHeader;
        int bytes = SnappyInternalUtils.readBytes(inputStream, bArr, 0, bArr.length);
        if (bytes == -1) {
            return false;
        }
        if (bytes >= this.frameHeader.length) {
            return true;
        }
        throw new EOFException("encountered EOF while reading block header");
    }

    @Override // java.io.InputStream
    public int available() throws IOException {
        if (this.closed) {
            return 0;
        }
        return this.valid - this.position;
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        try {
            this.in.close();
        } finally {
            if (!this.closed) {
                this.closed = true;
                this.recycler.releaseInputBuffer(this.input);
                this.recycler.releaseDecodeBuffer(this.uncompressed);
            }
        }
    }

    public abstract FrameData getFrameData(byte[] bArr, byte[] bArr2, int i10);

    public abstract FrameMetaData getFrameMetaData(byte[] bArr) throws IOException;

    @Override // java.io.InputStream
    public int read() throws IOException {
        if (this.closed || !ensureBuffer()) {
            return -1;
        }
        byte[] bArr = this.buffer;
        int i10 = this.position;
        this.position = i10 + 1;
        return bArr[i10] & 255;
    }

    @Override // java.io.InputStream
    public int read(byte[] bArr, int i10, int i11) throws IOException {
        SnappyInternalUtils.checkNotNull(bArr, "output is null", new Object[0]);
        SnappyInternalUtils.checkPositionIndexes(i10, i10 + i11, bArr.length);
        if (this.closed) {
            throw new IOException("Stream is closed");
        }
        if (i11 == 0) {
            return 0;
        }
        if (!ensureBuffer()) {
            return -1;
        }
        int iMin = Math.min(i11, available());
        System.arraycopy(this.buffer, this.position, bArr, i10, iMin);
        this.position += iMin;
        return iMin;
    }
}
