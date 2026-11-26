package org.iq80.snappy;

import androidx.mediarouter.media.x;

/* JADX INFO: loaded from: classes.dex */
final class SnappyDecompressor {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final int MAX_INCREMENT_COPY_OVERFLOW = 20;
    private static final int[] wordmask = {0, SnappyFramed.STREAM_IDENTIFIER_FLAG, 65535, 16777215, -1};
    private static final short[] opLookupTable = {1, 2052, 4097, 8193, 2, 2053, 4098, 8194, 3, 2054, 4099, 8195, 4, 2055, 4100, 8196, 5, 2056, 4101, 8197, 6, 2057, 4102, 8198, 7, 2058, 4103, 8199, 8, 2059, 4104, 8200, 9, 2308, 4105, 8201, 10, 2309, 4106, 8202, 11, 2310, 4107, 8203, 12, 2311, 4108, 8204, 13, 2312, 4109, 8205, 14, 2313, 4110, 8206, 15, 2314, 4111, 8207, 16, 2315, 4112, 8208, 17, 2564, 4113, 8209, 18, 2565, 4114, 8210, 19, 2566, 4115, 8211, 20, 2567, 4116, 8212, 21, 2568, 4117, 8213, 22, 2569, 4118, 8214, 23, 2570, 4119, 8215, 24, 2571, 4120, 8216, 25, 2820, 4121, 8217, 26, 2821, 4122, 8218, 27, 2822, 4123, 8219, 28, 2823, 4124, 8220, 29, 2824, 4125, 8221, 30, 2825, 4126, 8222, 31, 2826, 4127, 8223, 32, 2827, 4128, 8224, 33, 3076, 4129, 8225, 34, 3077, 4130, 8226, 35, 3078, 4131, 8227, 36, 3079, 4132, 8228, 37, 3080, 4133, 8229, 38, 3081, 4134, 8230, 39, 3082, 4135, 8231, 40, 3083, 4136, 8232, 41, 3332, 4137, 8233, 42, 3333, 4138, 8234, 43, 3334, 4139, 8235, 44, 3335, 4140, 8236, 45, 3336, 4141, 8237, 46, 3337, 4142, 8238, 47, 3338, 4143, 8239, 48, 3339, 4144, 8240, 49, 3588, 4145, 8241, 50, 3589, 4146, 8242, 51, 3590, 4147, 8243, 52, 3591, 4148, 8244, 53, 3592, 4149, 8245, 54, 3593, 4150, 8246, 55, 3594, 4151, 8247, 56, 3595, 4152, 8248, 57, 3844, 4153, 8249, 58, 3845, 4154, 8250, 59, 3846, 4155, 8251, 60, 3847, 4156, 8252, 2049, 3848, 4157, 8253, 4097, 3849, 4158, 8254, 6145, 3850, 4159, 8255, 8193, 3851, 4160, 8256};

    private static void copyLiteral(byte[] bArr, int i10, byte[] bArr2, int i11, int i12) throws CorruptionException {
        int length = bArr2.length - i11;
        int length2 = bArr.length - i10;
        if (length2 < i12 || length < i12) {
            throw new CorruptionException("Corrupt literal length");
        }
        if (i12 <= 16 && length >= 16 && length2 >= 16) {
            SnappyInternalUtils.copyLong(bArr, i10, bArr2, i11);
            SnappyInternalUtils.copyLong(bArr, i10 + 8, bArr2, i11 + 8);
            return;
        }
        int i13 = i12 & (-8);
        if (i13 > 64) {
            SnappyInternalUtils.copyMemory(bArr, i10, bArr2, i11, i12);
            return;
        }
        for (int i14 = 0; i14 < i13; i14 += 8) {
            SnappyInternalUtils.copyLong(bArr, i10 + i14, bArr2, i11 + i14);
        }
        int i15 = i12 & 7;
        for (int i16 = 0; i16 < i15; i16++) {
            bArr2[i11 + i13 + i16] = bArr[i10 + i13 + i16];
        }
    }

    private static int decompressAllTags(byte[] bArr, int i10, int i11, byte[] bArr2, int i12) throws CorruptionException {
        int length = bArr2.length;
        int i13 = i11 + i10;
        int i14 = i12;
        while (i10 < i13 - 5) {
            int i15 = i10 + 1;
            int iLoadByte = SnappyInternalUtils.loadByte(bArr, i10);
            int iLookupShort = SnappyInternalUtils.lookupShort(opLookupTable, iLoadByte);
            int i16 = iLookupShort >>> 11;
            int trailer = readTrailer(bArr, i15, i16);
            int i17 = i15 + i16;
            int i18 = iLookupShort & SnappyFramed.STREAM_IDENTIFIER_FLAG;
            if ((iLoadByte & 3) == 0) {
                i18 += trailer;
                copyLiteral(bArr, i17, bArr2, i14, i18);
                i17 += i18;
            } else {
                int i19 = (iLookupShort & 1792) + trailer;
                int i20 = length - i14;
                int i21 = i14 - i19;
                if (i21 < i12) {
                    throw new CorruptionException("Invalid copy offset for opcode starting at " + ((i17 - i16) - 1));
                }
                if (i18 <= 16 && i19 >= 8 && i20 >= 16) {
                    SnappyInternalUtils.copyLong(bArr2, i21, bArr2, i14);
                    SnappyInternalUtils.copyLong(bArr2, i21 + 8, bArr2, i14 + 8);
                } else if (i20 >= i18 + 20) {
                    incrementalCopyFastPath(bArr2, i21, i14, i18);
                } else {
                    incrementalCopy(bArr2, i21, bArr2, i14, i18);
                }
            }
            i14 += i18;
            i10 = i17;
        }
        int i22 = i10;
        int i23 = i14;
        while (i22 < i13) {
            byte[] bArr3 = bArr;
            int[] iArrDecompressTagSlow = decompressTagSlow(bArr3, i22, bArr2, length, i12, i23);
            i22 = iArrDecompressTagSlow[0];
            i23 = iArrDecompressTagSlow[1];
            bArr = bArr3;
        }
        return i23 - i12;
    }

    private static int[] decompressTagSlow(byte[] bArr, int i10, byte[] bArr2, int i11, int i12, int i13) throws CorruptionException {
        int i14 = i10 + 1;
        int iLoadByte = SnappyInternalUtils.loadByte(bArr, i10);
        int iLookupShort = SnappyInternalUtils.lookupShort(opLookupTable, iLoadByte);
        int i15 = iLookupShort >>> 11;
        int i16 = 0;
        if (i15 == 1) {
            i16 |= bArr[i14] & SnappyFramed.STREAM_IDENTIFIER_FLAG;
        } else {
            if (i15 != 2) {
                if (i15 != 3) {
                    i16 = i15 == 4 ? (bArr[i10 + 4] & SnappyFramed.STREAM_IDENTIFIER_FLAG) << 24 : 0;
                }
                i16 |= (bArr[i10 + 3] & SnappyFramed.STREAM_IDENTIFIER_FLAG) << 16;
            }
            i16 |= (bArr[i10 + 2] & SnappyFramed.STREAM_IDENTIFIER_FLAG) << 8;
            i16 |= bArr[i14] & SnappyFramed.STREAM_IDENTIFIER_FLAG;
        }
        int i17 = i14 + i15;
        int i18 = iLookupShort & SnappyFramed.STREAM_IDENTIFIER_FLAG;
        if ((iLoadByte & 3) == 0) {
            i18 += i16;
            copyLiteral(bArr, i17, bArr2, i13, i18);
            i17 += i18;
        } else {
            int i19 = (iLookupShort & 1792) + i16;
            int i20 = i11 - i13;
            int i21 = i13 - i19;
            if (i21 < i12) {
                throw new CorruptionException("Invalid copy offset for opcode starting at " + ((i17 - i15) - 1));
            }
            if (i18 <= 16 && i19 >= 8 && i20 >= 16) {
                SnappyInternalUtils.copyLong(bArr2, i21, bArr2, i13);
                SnappyInternalUtils.copyLong(bArr2, i21 + 8, bArr2, i13 + 8);
            } else if (i20 >= i18 + 20) {
                incrementalCopyFastPath(bArr2, i21, i13, i18);
            } else {
                incrementalCopy(bArr2, i21, bArr2, i13, i18);
            }
        }
        return new int[]{i17, i13 + i18};
    }

    public static int getUncompressedLength(byte[] bArr, int i10) throws CorruptionException {
        return readUncompressedLength(bArr, i10)[0];
    }

    private static void incrementalCopy(byte[] bArr, int i10, byte[] bArr2, int i11, int i12) {
        while (true) {
            int i13 = i11 + 1;
            int i14 = i10 + 1;
            bArr2[i11] = bArr[i10];
            i12--;
            if (i12 <= 0) {
                return;
            }
            i11 = i13;
            i10 = i14;
        }
    }

    private static void incrementalCopyFastPath(byte[] bArr, int i10, int i11, int i12) {
        int i13;
        int i14 = 0;
        while (true) {
            i13 = i11 + i14;
            int i15 = i13 - i10;
            if (i15 >= 8) {
                break;
            }
            SnappyInternalUtils.copyLong(bArr, i10, bArr, i13);
            i14 += i15;
        }
        for (int i16 = 0; i16 < i12 - i14; i16 += 8) {
            SnappyInternalUtils.copyLong(bArr, i10 + i16, bArr, i13 + i16);
        }
    }

    private static int readTrailer(byte[] bArr, int i10, int i11) {
        return SnappyInternalUtils.loadInt(bArr, i10) & wordmask[i11];
    }

    private static int[] readUncompressedLength(byte[] bArr, int i10) throws CorruptionException {
        int i11;
        int i12 = bArr[i10];
        int i13 = i12 & 127;
        if ((i12 & 128) != 0) {
            int i14 = bArr[i10 + 1];
            i13 |= (i14 & 127) << 7;
            if ((i14 & 128) != 0) {
                int i15 = bArr[i10 + 2];
                i13 |= (i15 & 127) << 14;
                if ((i15 & 128) != 0) {
                    int i16 = bArr[i10 + 3];
                    i13 |= (i16 & 127) << 21;
                    i11 = 4;
                    if ((i16 & 128) != 0) {
                        int i17 = bArr[i10 + 4];
                        i13 |= (i17 & 127) << 28;
                        if ((i17 & 128) != 0) {
                            throw new CorruptionException("last byte of compressed length int has high bit set");
                        }
                        i11 = 5;
                    }
                } else {
                    i11 = 3;
                }
            } else {
                i11 = 2;
            }
        } else {
            i11 = 1;
        }
        return new int[]{i13, i11};
    }

    public static int uncompress(byte[] bArr, int i10, int i11, byte[] bArr2, int i12) throws CorruptionException {
        int[] uncompressedLength = readUncompressedLength(bArr, i10);
        int i13 = uncompressedLength[0];
        int i14 = uncompressedLength[1];
        int i15 = i10 + i14;
        int i16 = i11 - i14;
        SnappyInternalUtils.checkArgument(i13 <= bArr2.length - i12, "Uncompressed length %s must be less than %s", Integer.valueOf(i13), Integer.valueOf(bArr2.length - i12));
        int iDecompressAllTags = decompressAllTags(bArr, i15, i16, bArr2, i12);
        if (i13 == iDecompressAllTags) {
            return i13;
        }
        throw new CorruptionException(x.c("Recorded length is ", i13, " bytes but actual length after decompression is ", iDecompressAllTags, " bytes "));
    }

    public static byte[] uncompress(byte[] bArr, int i10, int i11) throws CorruptionException {
        int[] uncompressedLength = readUncompressedLength(bArr, i10);
        int i12 = uncompressedLength[0];
        int i13 = uncompressedLength[1];
        int i14 = i10 + i13;
        int i15 = i11 - i13;
        byte[] bArr2 = new byte[i12];
        int iDecompressAllTags = decompressAllTags(bArr, i14, i15, bArr2, 0);
        if (i12 == iDecompressAllTags) {
            return bArr2;
        }
        throw new CorruptionException(x.c("Recorded length is ", i12, " bytes but actual length after decompression is ", iDecompressAllTags, " bytes "));
    }
}
