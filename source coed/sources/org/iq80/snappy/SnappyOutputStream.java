package org.iq80.snappy;

import java.io.IOException;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes.dex */
public class SnappyOutputStream extends AbstractSnappyOutputStream {
    static final int MAX_BLOCK_SIZE = 32768;
    public static final double MIN_COMPRESSION_RATIO = 0.875d;
    static final byte[] STREAM_HEADER = {115, 110, 97, 112, 112, 121, 0};
    private final boolean calculateChecksum;

    public SnappyOutputStream(OutputStream outputStream) throws IOException {
        this(outputStream, true);
    }

    private SnappyOutputStream(OutputStream outputStream, boolean z10) throws IOException {
        super(outputStream, MAX_BLOCK_SIZE, 0.875d);
        this.calculateChecksum = z10;
    }

    public static SnappyOutputStream newChecksumFreeBenchmarkOutputStream(OutputStream outputStream) throws IOException {
        return new SnappyOutputStream(outputStream, false);
    }

    @Override // org.iq80.snappy.AbstractSnappyOutputStream
    public int calculateCRC32C(byte[] bArr, int i10, int i11) {
        if (this.calculateChecksum) {
            return super.calculateCRC32C(bArr, i10, i11);
        }
        return 0;
    }

    @Override // org.iq80.snappy.AbstractSnappyOutputStream, java.io.OutputStream
    public /* bridge */ /* synthetic */ void write(int i10) throws IOException {
        super.write(i10);
    }

    @Override // org.iq80.snappy.AbstractSnappyOutputStream, java.io.OutputStream
    public /* bridge */ /* synthetic */ void write(byte[] bArr, int i10, int i11) throws IOException {
        super.write(bArr, i10, i11);
    }

    @Override // org.iq80.snappy.AbstractSnappyOutputStream
    public void writeBlock(OutputStream outputStream, byte[] bArr, int i10, int i11, boolean z10, int i12) throws IOException {
        outputStream.write(z10 ? 1 : 0);
        outputStream.write(i11 >>> 8);
        outputStream.write(i11);
        outputStream.write(i12 >>> 24);
        outputStream.write(i12 >>> 16);
        outputStream.write(i12 >>> 8);
        outputStream.write(i12);
        outputStream.write(bArr, i10, i11);
    }

    @Override // org.iq80.snappy.AbstractSnappyOutputStream
    public void writeHeader(OutputStream outputStream) throws IOException {
        outputStream.write(STREAM_HEADER);
    }
}
