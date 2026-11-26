package org.iq80.snappy;

import java.io.IOException;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes.dex */
public final class SnappyFramedOutputStream extends AbstractSnappyOutputStream {
    public static final int DEFAULT_BLOCK_SIZE = 65536;
    public static final double DEFAULT_MIN_COMPRESSION_RATIO = 0.85d;
    public static final int MAX_BLOCK_SIZE = 65536;

    public SnappyFramedOutputStream(OutputStream outputStream) throws IOException {
        this(outputStream, 65536, 0.85d);
    }

    public SnappyFramedOutputStream(OutputStream outputStream, int i10, double d10) throws IOException {
        super(outputStream, i10, d10);
        SnappyInternalUtils.checkArgument(i10 > 0 && i10 <= 65536, "blockSize must be in (0, 65536]", Integer.valueOf(i10));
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
        outputStream.write(!z10 ? 1 : 0);
        int i13 = i11 + 4;
        outputStream.write(i13);
        outputStream.write(i13 >>> 8);
        outputStream.write(i13 >>> 16);
        outputStream.write(i12);
        outputStream.write(i12 >>> 8);
        outputStream.write(i12 >>> 16);
        outputStream.write(i12 >>> 24);
        outputStream.write(bArr, i10, i11);
    }

    @Override // org.iq80.snappy.AbstractSnappyOutputStream
    public void writeHeader(OutputStream outputStream) throws IOException {
        outputStream.write(SnappyFramed.HEADER_BYTES);
    }
}
