package org.iq80.snappy;

import java.io.IOException;
import java.io.InputStream;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class Snappy {
    static final int COPY_1_BYTE_OFFSET = 1;
    static final int COPY_2_BYTE_OFFSET = 2;
    static final int COPY_4_BYTE_OFFSET = 3;
    static final int LITERAL = 0;
    private static final int MAX_HEADER_LENGTH = Math.max(SnappyOutputStream.STREAM_HEADER.length, SnappyFramed.HEADER_BYTES.length);

    private Snappy() {
    }

    public static int compress(byte[] bArr, int i10, int i11, byte[] bArr2, int i12) {
        return SnappyCompressor.compress(bArr, i10, i11, bArr2, i12);
    }

    public static byte[] compress(byte[] bArr) {
        byte[] bArr2 = new byte[maxCompressedLength(bArr.length)];
        return Arrays.copyOf(bArr2, compress(bArr, 0, bArr.length, bArr2, 0));
    }

    public static InputStream determineSnappyInputStream(InputStream inputStream, boolean z10) throws IOException {
        SnappyInternalUtils.checkNotNull(inputStream, "source is null", new Object[0]);
        SnappyInternalUtils.checkArgument(inputStream.markSupported(), "source does not support mark/reset", new Object[0]);
        int i10 = MAX_HEADER_LENGTH;
        inputStream.mark(i10);
        byte[] bArr = new byte[i10];
        int bytes = SnappyInternalUtils.readBytes(inputStream, bArr, 0, i10);
        inputStream.reset();
        byte[] bArr2 = SnappyOutputStream.STREAM_HEADER;
        if (bytes == bArr2.length) {
            byte[] bArr3 = SnappyFramed.HEADER_BYTES;
            if (bytes == bArr3.length) {
                if (bArr[0] == bArr3[0]) {
                    SnappyInternalUtils.checkArgument(Arrays.equals(Arrays.copyOf(bArr, bArr3.length), bArr3), "invalid header", new Object[0]);
                    return new SnappyFramedInputStream(inputStream, z10);
                }
                SnappyInternalUtils.checkArgument(Arrays.equals(Arrays.copyOf(bArr, bArr2.length), bArr2), "invalid header", new Object[0]);
                return new SnappyInputStream(inputStream, z10);
            }
        }
        throw new IllegalArgumentException("invalid header");
    }

    public static int getUncompressedLength(byte[] bArr, int i10) throws CorruptionException {
        return SnappyDecompressor.getUncompressedLength(bArr, i10);
    }

    public static int maxCompressedLength(int i10) {
        return SnappyCompressor.maxCompressedLength(i10);
    }

    public static int uncompress(byte[] bArr, int i10, int i11, byte[] bArr2, int i12) throws CorruptionException {
        return SnappyDecompressor.uncompress(bArr, i10, i11, bArr2, i12);
    }

    public static byte[] uncompress(byte[] bArr, int i10, int i11) throws CorruptionException {
        return SnappyDecompressor.uncompress(bArr, i10, i11);
    }
}
