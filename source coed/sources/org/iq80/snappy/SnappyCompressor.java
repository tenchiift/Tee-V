package org.iq80.snappy;

import java.nio.ByteOrder;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
final class SnappyCompressor {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final int BLOCK_LOG = 15;
    private static final int BLOCK_SIZE = 32768;
    private static final int INPUT_MARGIN_BYTES = 15;
    private static final int MAX_HASH_TABLE_BITS = 14;
    private static final int MAX_HASH_TABLE_SIZE = 16384;
    private static final boolean NATIVE_LITTLE_ENDIAN;

    static {
        NATIVE_LITTLE_ENDIAN = ByteOrder.nativeOrder() == ByteOrder.LITTLE_ENDIAN;
    }

    private static int bytesBetweenHashLookups(int i10) {
        return i10 >>> 5;
    }

    public static int compress(byte[] bArr, int i10, int i11, byte[] bArr2, int i12) {
        int iWriteUncompressedLength = writeUncompressedLength(bArr2, i12, i11);
        int hashTableSize = getHashTableSize(i11);
        BufferRecycler bufferRecyclerInstance = BufferRecycler.instance();
        short[] sArrAllocEncodingHash = bufferRecyclerInstance.allocEncodingHash(hashTableSize);
        int iCompressFragment = iWriteUncompressedLength;
        for (int i13 = 0; i13 < i11; i13 += BLOCK_SIZE) {
            Arrays.fill(sArrAllocEncodingHash, (short) 0);
            iCompressFragment = compressFragment(bArr, i10 + i13, Math.min(i11 - i13, BLOCK_SIZE), bArr2, iCompressFragment, sArrAllocEncodingHash);
        }
        bufferRecyclerInstance.releaseEncodingHash(sArrAllocEncodingHash);
        return iCompressFragment - i12;
    }

    private static int compressFragment(byte[] bArr, int i10, int i11, byte[] bArr2, int i12, short[] sArr) {
        int i13;
        int i14;
        int i15 = i11;
        int i16 = i10 + i15;
        int iLog2Floor = 32 - log2Floor(getHashTableSize(i15));
        if (i15 >= 15) {
            int i17 = i16 - 15;
            i13 = i10;
            int i18 = i12;
            while (i13 <= i17) {
                int[] iArrFindCandidate = findCandidate(bArr, i13, i17, i10, iLog2Floor, sArr, 32);
                int i19 = iArrFindCandidate[0];
                int i20 = iArrFindCandidate[1];
                if (bytesBetweenHashLookups(iArrFindCandidate[2]) + i19 > i17) {
                    break;
                }
                int[] iArrEmitCopies = emitCopies(bArr, i10, i15, i19, bArr2, emitLiteral(bArr2, i18, bArr, i13, i19 - i13, true), sArr, iLog2Floor, i20);
                i13 = iArrEmitCopies[0];
                i18 = iArrEmitCopies[1];
                i15 = i11;
            }
            i14 = i18;
        } else {
            i13 = i10;
            i14 = i12;
        }
        if (i13 >= i16) {
            return i14;
        }
        return emitLiteral(bArr2, i14, bArr, i13, i16 - i13, false);
    }

    private static int[] emitCopies(byte[] bArr, int i10, int i11, int i12, byte[] bArr2, int i13, short[] sArr, int i14, int i15) {
        int iLoadInt;
        int iLoadInt2;
        while (true) {
            int i16 = i10 + i11;
            int iFindMatchLength = findMatchLength(bArr, i15 + 4, bArr, i12 + 4, i16) + 4;
            int i17 = i12 - i15;
            i12 += iFindMatchLength;
            i13 = emitCopy(bArr2, i13, i17, iFindMatchLength);
            if (i12 >= i16 - 15) {
                return new int[]{i12, i13};
            }
            if (SnappyInternalUtils.HAS_UNSAFE) {
                long jLoadLong = SnappyInternalUtils.loadLong(bArr, i12 - 1);
                iLoadInt = (int) jLoadLong;
                iLoadInt2 = (int) (jLoadLong >>> 8);
            } else {
                iLoadInt = SnappyInternalUtils.loadInt(bArr, i12 - 1);
                iLoadInt2 = SnappyInternalUtils.loadInt(bArr, i12);
            }
            int i18 = i12 - i10;
            sArr[hashBytes(iLoadInt, i14)] = (short) (i18 - 1);
            int iHashBytes = hashBytes(iLoadInt2, i14);
            int i19 = sArr[iHashBytes] + i10;
            sArr[iHashBytes] = (short) i18;
            if (iLoadInt2 != SnappyInternalUtils.loadInt(bArr, i19)) {
                return new int[]{i12, i13};
            }
            i15 = i19;
        }
    }

    private static int emitCopy(byte[] bArr, int i10, int i11, int i12) {
        while (i12 >= 68) {
            i10 = emitCopyLessThan64(bArr, i10, i11, 64);
            i12 -= 64;
        }
        if (i12 > 64) {
            i10 = emitCopyLessThan64(bArr, i10, i11, 60);
            i12 -= 60;
        }
        return emitCopyLessThan64(bArr, i10, i11, i12);
    }

    private static int emitCopyLessThan64(byte[] bArr, int i10, int i11, int i12) {
        if (i12 < 12 && i11 < 2048) {
            int i13 = i10 + 1;
            bArr[i10] = (byte) (((i12 - 4) << 2) | 1 | ((i11 >>> 8) << 5));
            int i14 = i10 + 2;
            bArr[i13] = (byte) i11;
            return i14;
        }
        bArr[i10] = (byte) (((i12 - 1) << 2) | 2);
        int i15 = i10 + 2;
        bArr[i10 + 1] = (byte) i11;
        int i16 = i10 + 3;
        bArr[i15] = (byte) (i11 >>> 8);
        return i16;
    }

    private static int emitLiteral(byte[] bArr, int i10, byte[] bArr2, int i11, int i12, boolean z10) {
        int i13;
        int i14;
        int i15 = i11 + i12;
        SnappyInternalUtils.checkPositionIndexes(i11, i15, bArr2.length);
        int i16 = i12 - 1;
        if (i16 < 60) {
            i14 = i10 + 1;
            bArr[i10] = (byte) (i16 << 2);
            if (z10 && i12 <= 16) {
                SnappyInternalUtils.copyLong(bArr2, i11, bArr, i14);
                SnappyInternalUtils.copyLong(bArr2, i11 + 8, bArr, i10 + 9);
            }
            return i14 + i12;
        }
        if (i16 < 256) {
            bArr[i10] = -16;
            i14 = i10 + 2;
            bArr[i10 + 1] = (byte) i16;
        } else {
            if (i16 < 65536) {
                bArr[i10] = -12;
                int i17 = i10 + 2;
                bArr[i10 + 1] = (byte) i16;
                i13 = i10 + 3;
                bArr[i17] = (byte) (i16 >>> 8);
            } else if (i16 < 16777216) {
                bArr[i10] = -8;
                bArr[i10 + 1] = (byte) i16;
                bArr[i10 + 2] = (byte) (i16 >>> 8);
                i14 = i10 + 4;
                bArr[i10 + 3] = (byte) (i16 >>> 16);
            } else {
                bArr[i10] = -4;
                bArr[i10 + 1] = (byte) i16;
                bArr[i10 + 2] = (byte) (i16 >>> 8);
                int i18 = i10 + 4;
                bArr[i10 + 3] = (byte) (i16 >>> 16);
                i13 = i10 + 5;
                bArr[i18] = (byte) (i16 >>> 24);
            }
            i14 = i13;
        }
        SnappyInternalUtils.checkPositionIndexes(i11, i15, bArr2.length);
        System.arraycopy(bArr2, i11, bArr, i14, i12);
        return i14 + i12;
    }

    private static int[] findCandidate(byte[] bArr, int i10, int i11, int i12, int i13, short[] sArr, int i14) {
        int iBytesBetweenHashLookups = i10 + 1;
        int i15 = 0;
        while (bytesBetweenHashLookups(i14) + iBytesBetweenHashLookups <= i11) {
            int iLoadInt = SnappyInternalUtils.loadInt(bArr, iBytesBetweenHashLookups);
            int iHashBytes = hashBytes(iLoadInt, i13);
            int i16 = sArr[iHashBytes] + i12;
            sArr[iHashBytes] = (short) (iBytesBetweenHashLookups - i12);
            if (iLoadInt == SnappyInternalUtils.loadInt(bArr, i16)) {
                i15 = i16;
                break;
            }
            iBytesBetweenHashLookups += bytesBetweenHashLookups(i14);
            i14++;
            i15 = i16;
        }
        return new int[]{iBytesBetweenHashLookups, i15, i14};
    }

    private static int findMatchLength(byte[] bArr, int i10, byte[] bArr2, int i11, int i12) {
        int i13;
        int i14;
        int i15 = 0;
        if (!SnappyInternalUtils.HAS_UNSAFE) {
            int i16 = i12 - i11;
            while (i15 < i16) {
                if (bArr[i10 + i15] != bArr2[i11 + i15]) {
                    return i15;
                }
                i15++;
            }
            return i16;
        }
        while (true) {
            i13 = i11 + i15;
            i14 = i12 - 4;
            if (i13 > i14 || SnappyInternalUtils.loadInt(bArr2, i13) != SnappyInternalUtils.loadInt(bArr, i10 + i15)) {
                break;
            }
            i15 += 4;
        }
        if (NATIVE_LITTLE_ENDIAN && i13 <= i14) {
            return i15 + (Integer.numberOfTrailingZeros(SnappyInternalUtils.loadInt(bArr, i10 + i15) ^ SnappyInternalUtils.loadInt(bArr2, i13)) >> 3);
        }
        while (true) {
            int i17 = i11 + i15;
            if (i17 >= i12 || bArr[i10 + i15] != bArr2[i17]) {
                break;
            }
            i15++;
        }
        return i15;
    }

    private static int getHashTableSize(int i10) {
        int i11 = 256;
        while (i11 < 16384 && i11 < i10) {
            i11 <<= 1;
        }
        return i11;
    }

    private static int hashBytes(int i10, int i11) {
        return (i10 * 506832829) >>> i11;
    }

    private static int log2Floor(int i10) {
        if (i10 == 0) {
            return -1;
        }
        return Integer.numberOfLeadingZeros(i10) ^ 31;
    }

    public static int maxCompressedLength(int i10) {
        return (i10 / 6) + i10 + 32;
    }

    private static int writeUncompressedLength(byte[] bArr, int i10, int i11) {
        if (i11 < 128 && i11 >= 0) {
            int i12 = i10 + 1;
            bArr[i10] = (byte) i11;
            return i12;
        }
        if (i11 < 16384 && i11 > 0) {
            int i13 = i10 + 1;
            bArr[i10] = (byte) (i11 | 128);
            int i14 = i10 + 2;
            bArr[i13] = (byte) (i11 >>> 7);
            return i14;
        }
        if (i11 < 2097152 && i11 > 0) {
            bArr[i10] = (byte) (i11 | 128);
            int i15 = i10 + 2;
            bArr[i10 + 1] = (byte) (128 | (i11 >>> 7));
            int i16 = i10 + 3;
            bArr[i15] = (byte) (i11 >>> 14);
            return i16;
        }
        if (i11 < 268435456 && i11 > 0) {
            bArr[i10] = (byte) (i11 | 128);
            bArr[i10 + 1] = (byte) ((i11 >>> 7) | 128);
            int i17 = i10 + 3;
            bArr[i10 + 2] = (byte) (128 | (i11 >>> 14));
            int i18 = i10 + 4;
            bArr[i17] = (byte) (i11 >>> 21);
            return i18;
        }
        bArr[i10] = (byte) (i11 | 128);
        bArr[i10 + 1] = (byte) ((i11 >>> 7) | 128);
        bArr[i10 + 2] = (byte) ((i11 >>> 14) | 128);
        int i19 = i10 + 4;
        bArr[i10 + 3] = (byte) (128 | (i11 >>> 21));
        int i20 = i10 + 5;
        bArr[i19] = (byte) (i11 >>> 28);
        return i20;
    }
}
