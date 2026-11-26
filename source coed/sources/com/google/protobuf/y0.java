package com.google.protobuf;

import com.applovin.shadow.okio.Utf8;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import java.nio.ByteBuffer;
import java.nio.charset.Charset;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class y0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final b f12613a;

    public static class a {
        public static void a(byte b10, byte b11, byte b12, byte b13, char[] cArr, int i10) throws InvalidProtocolBufferException {
            if (!d(b11)) {
                if ((((b11 + 112) + (b10 << 28)) >> 30) == 0 && !d(b12) && !d(b13)) {
                    int i11 = ((b10 & 7) << 18) | ((b11 & Utf8.REPLACEMENT_BYTE) << 12) | ((b12 & Utf8.REPLACEMENT_BYTE) << 6) | (b13 & Utf8.REPLACEMENT_BYTE);
                    cArr[i10] = (char) ((i11 >>> 10) + Utf8.HIGH_SURROGATE_HEADER);
                    cArr[i10 + 1] = (char) ((i11 & 1023) + 56320);
                    return;
                }
            }
            throw InvalidProtocolBufferException.invalidUtf8();
        }

        public static void b(byte b10, byte b11, char[] cArr, int i10) throws InvalidProtocolBufferException {
            if (b10 < -62 || d(b11)) {
                throw InvalidProtocolBufferException.invalidUtf8();
            }
            cArr[i10] = (char) (((b10 & 31) << 6) | (b11 & Utf8.REPLACEMENT_BYTE));
        }

        public static void c(byte b10, byte b11, byte b12, char[] cArr, int i10) throws InvalidProtocolBufferException {
            if (d(b11) || ((b10 == -32 && b11 < -96) || ((b10 == -19 && b11 >= -96) || d(b12)))) {
                throw InvalidProtocolBufferException.invalidUtf8();
            }
            cArr[i10] = (char) (((b10 & 15) << 12) | ((b11 & Utf8.REPLACEMENT_BYTE) << 6) | (b12 & Utf8.REPLACEMENT_BYTE));
        }

        public static boolean d(byte b10) {
            return b10 > -65;
        }
    }

    public static abstract class b {
        public static String b(ByteBuffer byteBuffer, int i10, int i11) throws InvalidProtocolBufferException {
            if ((i10 | i11 | ((byteBuffer.limit() - i10) - i11)) < 0) {
                throw new ArrayIndexOutOfBoundsException(String.format("buffer limit=%d, index=%d, limit=%d", Integer.valueOf(byteBuffer.limit()), Integer.valueOf(i10), Integer.valueOf(i11)));
            }
            int i12 = i10 + i11;
            char[] cArr = new char[i11];
            int i13 = 0;
            while (i10 < i12) {
                byte b10 = byteBuffer.get(i10);
                if (b10 < 0) {
                    break;
                }
                i10++;
                cArr[i13] = (char) b10;
                i13++;
            }
            int i14 = i13;
            while (i10 < i12) {
                int i15 = i10 + 1;
                byte b11 = byteBuffer.get(i10);
                if (b11 >= 0) {
                    int i16 = i14 + 1;
                    cArr[i14] = (char) b11;
                    while (i15 < i12) {
                        byte b12 = byteBuffer.get(i15);
                        if (b12 < 0) {
                            break;
                        }
                        i15++;
                        cArr[i16] = (char) b12;
                        i16++;
                    }
                    i14 = i16;
                    i10 = i15;
                } else if (b11 < -32) {
                    if (i15 >= i12) {
                        throw InvalidProtocolBufferException.invalidUtf8();
                    }
                    i10 += 2;
                    a.b(b11, byteBuffer.get(i15), cArr, i14);
                    i14++;
                } else if (b11 < -16) {
                    if (i15 >= i12 - 1) {
                        throw InvalidProtocolBufferException.invalidUtf8();
                    }
                    int i17 = i10 + 2;
                    i10 += 3;
                    a.c(b11, byteBuffer.get(i15), byteBuffer.get(i17), cArr, i14);
                    i14++;
                } else {
                    if (i15 >= i12 - 2) {
                        throw InvalidProtocolBufferException.invalidUtf8();
                    }
                    byte b13 = byteBuffer.get(i15);
                    int i18 = i10 + 3;
                    byte b14 = byteBuffer.get(i10 + 2);
                    i10 += 4;
                    a.a(b11, b13, b14, byteBuffer.get(i18), cArr, i14);
                    i14 += 2;
                }
            }
            return new String(cArr, 0, i14);
        }

        public static void e(CharSequence charSequence, ByteBuffer byteBuffer) {
            int length = charSequence.length();
            int iPosition = byteBuffer.position();
            int i10 = 0;
            while (i10 < length) {
                try {
                    char cCharAt = charSequence.charAt(i10);
                    if (cCharAt >= 128) {
                        break;
                    }
                    byteBuffer.put(iPosition + i10, (byte) cCharAt);
                    i10++;
                } catch (IndexOutOfBoundsException unused) {
                }
            }
            if (i10 == length) {
                byteBuffer.position(iPosition + i10);
                return;
            }
            iPosition += i10;
            while (i10 < length) {
                char cCharAt2 = charSequence.charAt(i10);
                if (cCharAt2 < 128) {
                    byteBuffer.put(iPosition, (byte) cCharAt2);
                } else if (cCharAt2 < 2048) {
                    int i11 = iPosition + 1;
                    try {
                        byteBuffer.put(iPosition, (byte) ((cCharAt2 >>> 6) | 192));
                        byteBuffer.put(i11, (byte) ((cCharAt2 & '?') | 128));
                        iPosition = i11;
                    } catch (IndexOutOfBoundsException unused2) {
                        iPosition = i11;
                    }
                } else {
                    if (cCharAt2 >= 55296 && 57343 >= cCharAt2) {
                        int i12 = i10 + 1;
                        if (i12 != length) {
                            try {
                                char cCharAt3 = charSequence.charAt(i12);
                                if (Character.isSurrogatePair(cCharAt2, cCharAt3)) {
                                    int codePoint = Character.toCodePoint(cCharAt2, cCharAt3);
                                    int i13 = iPosition + 1;
                                    try {
                                        byteBuffer.put(iPosition, (byte) ((codePoint >>> 18) | ct.f14579i));
                                        int i14 = iPosition + 2;
                                        try {
                                            byteBuffer.put(i13, (byte) (((codePoint >>> 12) & 63) | 128));
                                            iPosition += 3;
                                            byteBuffer.put(i14, (byte) (((codePoint >>> 6) & 63) | 128));
                                            byteBuffer.put(iPosition, (byte) ((codePoint & 63) | 128));
                                            i10 = i12;
                                        } catch (IndexOutOfBoundsException unused3) {
                                            i10 = i12;
                                            iPosition = i14;
                                        }
                                    } catch (IndexOutOfBoundsException unused4) {
                                        iPosition = i13;
                                        i10 = i12;
                                    }
                                } else {
                                    i10 = i12;
                                }
                            } catch (IndexOutOfBoundsException unused5) {
                            }
                            i10 = i12;
                            throw new ArrayIndexOutOfBoundsException("Failed writing " + charSequence.charAt(i10) + " at index " + (Math.max(i10, (iPosition - byteBuffer.position()) + 1) + byteBuffer.position()));
                        }
                        throw new d(i10, length);
                    }
                    int i15 = iPosition + 1;
                    byteBuffer.put(iPosition, (byte) ((cCharAt2 >>> '\f') | 224));
                    iPosition += 2;
                    byteBuffer.put(i15, (byte) (((cCharAt2 >>> 6) & 63) | 128));
                    byteBuffer.put(iPosition, (byte) ((cCharAt2 & '?') | 128));
                }
                i10++;
                iPosition++;
            }
            byteBuffer.position(iPosition);
        }

        public static int j(ByteBuffer byteBuffer, int i10, int i11, int i12) {
            byte b10;
            int i13;
            byte b11;
            int i14;
            int i15 = i11;
            if (i10 != 0) {
                if (i15 >= i12) {
                    return i10;
                }
                byte b12 = (byte) i10;
                if (b12 < -32) {
                    if (b12 < -62) {
                        return -1;
                    }
                    int i16 = i15 + 1;
                    if (byteBuffer.get(i15) > -65) {
                        return -1;
                    }
                    i15 = i16;
                } else if (b12 < -16) {
                    byte b13 = (byte) (~(i10 >> 8));
                    if (b13 == 0) {
                        i14 = i15 + 1;
                        b11 = byteBuffer.get(i15);
                        if (i14 >= i12) {
                            return y0.f(b12, b11);
                        }
                    } else {
                        b11 = b13;
                        i14 = i15;
                    }
                    if (b11 > -65) {
                        return -1;
                    }
                    if (b12 == -32 && b11 < -96) {
                        return -1;
                    }
                    if (b12 == -19 && b11 >= -96) {
                        return -1;
                    }
                    i15 = i14 + 1;
                    if (byteBuffer.get(i14) > -65) {
                        return -1;
                    }
                } else {
                    byte b14 = (byte) (~(i10 >> 8));
                    if (b14 == 0) {
                        i13 = i15 + 1;
                        b14 = byteBuffer.get(i15);
                        if (i13 >= i12) {
                            return y0.f(b12, b14);
                        }
                        b10 = 0;
                    } else {
                        b10 = (byte) (i10 >> 16);
                        i13 = i15;
                    }
                    if (b10 == 0) {
                        int i17 = i13 + 1;
                        byte b15 = byteBuffer.get(i13);
                        if (i17 >= i12) {
                            return y0.g(b12, b14, b15);
                        }
                        b10 = b15;
                        i13 = i17;
                    }
                    if (b14 > -65) {
                        return -1;
                    }
                    if ((((b14 + 112) + (b12 << 28)) >> 30) != 0 || b10 > -65) {
                        return -1;
                    }
                    i15 = i13 + 1;
                    if (byteBuffer.get(i13) > -65) {
                        return -1;
                    }
                }
            }
            b bVar = y0.f12613a;
            int i18 = i12 - 7;
            int i19 = i15;
            while (i19 < i18 && (byteBuffer.getLong(i19) & (-9187201950435737472L)) == 0) {
                i19 += 8;
            }
            int i20 = (i19 - i15) + i15;
            while (i20 < i12) {
                int i21 = i20 + 1;
                byte b16 = byteBuffer.get(i20);
                if (b16 >= 0) {
                    i20 = i21;
                } else if (b16 < -32) {
                    if (i21 >= i12) {
                        return b16;
                    }
                    if (b16 < -62 || byteBuffer.get(i21) > -65) {
                        return -1;
                    }
                    i20 += 2;
                } else if (b16 < -16) {
                    if (i21 >= i12 - 1) {
                        return y0.b(byteBuffer, b16, i21, i12 - i21);
                    }
                    int i22 = i20 + 2;
                    byte b17 = byteBuffer.get(i21);
                    if (b17 > -65) {
                        return -1;
                    }
                    if (b16 == -32 && b17 < -96) {
                        return -1;
                    }
                    if ((b16 == -19 && b17 >= -96) || byteBuffer.get(i22) > -65) {
                        return -1;
                    }
                    i20 += 3;
                } else {
                    if (i21 >= i12 - 2) {
                        return y0.b(byteBuffer, b16, i21, i12 - i21);
                    }
                    int i23 = i20 + 2;
                    byte b18 = byteBuffer.get(i21);
                    if (b18 > -65) {
                        return -1;
                    }
                    if ((((b18 + 112) + (b16 << 28)) >> 30) != 0) {
                        return -1;
                    }
                    int i24 = i20 + 3;
                    if (byteBuffer.get(i23) > -65) {
                        return -1;
                    }
                    i20 += 4;
                    if (byteBuffer.get(i24) > -65) {
                        return -1;
                    }
                }
            }
            return 0;
        }

        public abstract String a(int i10, byte[] bArr, int i11) throws InvalidProtocolBufferException;

        public abstract String c(ByteBuffer byteBuffer, int i10, int i11) throws InvalidProtocolBufferException;

        public abstract int d(CharSequence charSequence, byte[] bArr, int i10, int i11);

        public abstract void f(CharSequence charSequence, ByteBuffer byteBuffer);

        public final boolean g(int i10, byte[] bArr, int i11) {
            return h(0, i10, bArr, i11) == 0;
        }

        public abstract int h(int i10, int i11, byte[] bArr, int i12);

        public final int i(ByteBuffer byteBuffer, int i10, int i11, int i12) {
            if (!byteBuffer.hasArray()) {
                return byteBuffer.isDirect() ? k(byteBuffer, i10, i11, i12) : j(byteBuffer, i10, i11, i12);
            }
            int iArrayOffset = byteBuffer.arrayOffset();
            return h(i10, i11 + iArrayOffset, byteBuffer.array(), iArrayOffset + i12);
        }

        public abstract int k(ByteBuffer byteBuffer, int i10, int i11, int i12);
    }

    public static final class c extends b {
        @Override // com.google.protobuf.y0.b
        public final String a(int i10, byte[] bArr, int i11) throws InvalidProtocolBufferException {
            if ((i10 | i11 | ((bArr.length - i10) - i11)) < 0) {
                throw new ArrayIndexOutOfBoundsException(String.format("buffer length=%d, index=%d, size=%d", Integer.valueOf(bArr.length), Integer.valueOf(i10), Integer.valueOf(i11)));
            }
            int i12 = i10 + i11;
            char[] cArr = new char[i11];
            int i13 = 0;
            while (i10 < i12) {
                byte b10 = bArr[i10];
                if (b10 < 0) {
                    break;
                }
                i10++;
                cArr[i13] = (char) b10;
                i13++;
            }
            int i14 = i13;
            while (i10 < i12) {
                int i15 = i10 + 1;
                byte b11 = bArr[i10];
                if (b11 >= 0) {
                    int i16 = i14 + 1;
                    cArr[i14] = (char) b11;
                    while (i15 < i12) {
                        byte b12 = bArr[i15];
                        if (b12 < 0) {
                            break;
                        }
                        i15++;
                        cArr[i16] = (char) b12;
                        i16++;
                    }
                    i14 = i16;
                    i10 = i15;
                } else if (b11 < -32) {
                    if (i15 >= i12) {
                        throw InvalidProtocolBufferException.invalidUtf8();
                    }
                    i10 += 2;
                    a.b(b11, bArr[i15], cArr, i14);
                    i14++;
                } else if (b11 < -16) {
                    if (i15 >= i12 - 1) {
                        throw InvalidProtocolBufferException.invalidUtf8();
                    }
                    int i17 = i10 + 2;
                    i10 += 3;
                    a.c(b11, bArr[i15], bArr[i17], cArr, i14);
                    i14++;
                } else {
                    if (i15 >= i12 - 2) {
                        throw InvalidProtocolBufferException.invalidUtf8();
                    }
                    byte b13 = bArr[i15];
                    int i18 = i10 + 3;
                    byte b14 = bArr[i10 + 2];
                    i10 += 4;
                    a.a(b11, b13, b14, bArr[i18], cArr, i14);
                    i14 += 2;
                }
            }
            return new String(cArr, 0, i14);
        }

        @Override // com.google.protobuf.y0.b
        public final String c(ByteBuffer byteBuffer, int i10, int i11) throws InvalidProtocolBufferException {
            return b.b(byteBuffer, i10, i11);
        }

        @Override // com.google.protobuf.y0.b
        public final int d(CharSequence charSequence, byte[] bArr, int i10, int i11) {
            int i12;
            int i13;
            char cCharAt;
            int length = charSequence.length();
            int i14 = i11 + i10;
            int i15 = 0;
            while (i15 < length && (i13 = i15 + i10) < i14 && (cCharAt = charSequence.charAt(i15)) < 128) {
                bArr[i13] = (byte) cCharAt;
                i15++;
            }
            if (i15 == length) {
                return i10 + length;
            }
            int i16 = i10 + i15;
            while (i15 < length) {
                char cCharAt2 = charSequence.charAt(i15);
                if (cCharAt2 < 128 && i16 < i14) {
                    bArr[i16] = (byte) cCharAt2;
                    i16++;
                } else if (cCharAt2 < 2048 && i16 <= i14 - 2) {
                    int i17 = i16 + 1;
                    bArr[i16] = (byte) ((cCharAt2 >>> 6) | 960);
                    i16 += 2;
                    bArr[i17] = (byte) ((cCharAt2 & '?') | 128);
                } else {
                    if ((cCharAt2 >= 55296 && 57343 >= cCharAt2) || i16 > i14 - 3) {
                        if (i16 > i14 - 4) {
                            if (55296 <= cCharAt2 && cCharAt2 <= 57343 && ((i12 = i15 + 1) == charSequence.length() || !Character.isSurrogatePair(cCharAt2, charSequence.charAt(i12)))) {
                                throw new d(i15, length);
                            }
                            throw new ArrayIndexOutOfBoundsException("Failed writing " + cCharAt2 + " at index " + i16);
                        }
                        int i18 = i15 + 1;
                        if (i18 != charSequence.length()) {
                            char cCharAt3 = charSequence.charAt(i18);
                            if (Character.isSurrogatePair(cCharAt2, cCharAt3)) {
                                int codePoint = Character.toCodePoint(cCharAt2, cCharAt3);
                                bArr[i16] = (byte) ((codePoint >>> 18) | ct.f14579i);
                                bArr[i16 + 1] = (byte) (((codePoint >>> 12) & 63) | 128);
                                int i19 = i16 + 3;
                                bArr[i16 + 2] = (byte) (((codePoint >>> 6) & 63) | 128);
                                i16 += 4;
                                bArr[i19] = (byte) ((codePoint & 63) | 128);
                                i15 = i18;
                            } else {
                                i15 = i18;
                            }
                        }
                        throw new d(i15 - 1, length);
                    }
                    bArr[i16] = (byte) ((cCharAt2 >>> '\f') | 480);
                    int i20 = i16 + 2;
                    bArr[i16 + 1] = (byte) (((cCharAt2 >>> 6) & 63) | 128);
                    i16 += 3;
                    bArr[i20] = (byte) ((cCharAt2 & '?') | 128);
                }
                i15++;
            }
            return i16;
        }

        @Override // com.google.protobuf.y0.b
        public final void f(CharSequence charSequence, ByteBuffer byteBuffer) {
            b.e(charSequence, byteBuffer);
        }

        /* JADX WARN: Code restructure failed: missing block: B:10:0x001c, code lost:
        
            if (r14[r13] > (-65)) goto L13;
         */
        /* JADX WARN: Code restructure failed: missing block: B:28:0x0047, code lost:
        
            if (r14[r13] > (-65)) goto L29;
         */
        /* JADX WARN: Code restructure failed: missing block: B:49:0x0082, code lost:
        
            if (r14[r13] > (-65)) goto L50;
         */
        @Override // com.google.protobuf.y0.b
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct code enable 'Show inconsistent code' option in preferences
        */
        public final int h(int r12, int r13, byte[] r14, int r15) {
            /*
                Method dump skipped, instruction units count: 239
                To view this dump change 'Code comments level' option to 'DEBUG'
            */
            throw new UnsupportedOperationException("Method not decompiled: com.google.protobuf.y0.c.h(int, int, byte[], int):int");
        }

        @Override // com.google.protobuf.y0.b
        public final int k(ByteBuffer byteBuffer, int i10, int i11, int i12) {
            return b.j(byteBuffer, i10, i11, i12);
        }
    }

    public static class d extends IllegalArgumentException {
        public d(int i10, int i11) {
            super(androidx.appcompat.widget.p.a(i10, "Unpaired surrogate at index ", i11, " of "));
        }
    }

    public static final class e extends b {
        public static int l(int i10, long j, int i11) {
            if (i11 == 0) {
                b bVar = y0.f12613a;
                if (i10 > -12) {
                    return -1;
                }
                return i10;
            }
            if (i11 == 1) {
                return y0.f(i10, x0.f12606c.f(j));
            }
            if (i11 != 2) {
                throw new AssertionError();
            }
            x0.e eVar = x0.f12606c;
            return y0.g(i10, eVar.f(j), eVar.f(j + 1));
        }

        public static int m(long j, byte[] bArr, int i10, int i11) {
            if (i11 == 0) {
                b bVar = y0.f12613a;
                if (i10 > -12) {
                    return -1;
                }
                return i10;
            }
            if (i11 == 1) {
                return y0.f(i10, x0.i(j, bArr));
            }
            if (i11 == 2) {
                return y0.g(i10, x0.i(j, bArr), x0.i(j + 1, bArr));
            }
            throw new AssertionError();
        }

        @Override // com.google.protobuf.y0.b
        public final String a(int i10, byte[] bArr, int i11) throws InvalidProtocolBufferException {
            Charset charset = Internal.UTF_8;
            String str = new String(bArr, i10, i11, charset);
            if (str.contains("�") && !Arrays.equals(str.getBytes(charset), Arrays.copyOfRange(bArr, i10, i11 + i10))) {
                throw InvalidProtocolBufferException.invalidUtf8();
            }
            return str;
        }

        @Override // com.google.protobuf.y0.b
        public final String c(ByteBuffer byteBuffer, int i10, int i11) throws InvalidProtocolBufferException {
            long j;
            byte bF;
            byte bF2;
            if ((i10 | i11 | ((byteBuffer.limit() - i10) - i11)) < 0) {
                throw new ArrayIndexOutOfBoundsException(String.format("buffer limit=%d, index=%d, limit=%d", Integer.valueOf(byteBuffer.limit()), Integer.valueOf(i10), Integer.valueOf(i11)));
            }
            long jB = x0.b(byteBuffer) + ((long) i10);
            long j10 = ((long) i11) + jB;
            char[] cArr = new char[i11];
            int i12 = 0;
            while (true) {
                j = 1;
                if (jB >= j10 || (bF2 = x0.f12606c.f(jB)) < 0) {
                    break;
                }
                jB++;
                cArr[i12] = (char) bF2;
                i12++;
            }
            int i13 = i12;
            while (jB < j10) {
                long j11 = jB + j;
                x0.e eVar = x0.f12606c;
                byte bF3 = eVar.f(jB);
                if (bF3 >= 0) {
                    int i14 = i13 + 1;
                    cArr[i13] = (char) bF3;
                    while (j11 < j10 && (bF = x0.f12606c.f(j11)) >= 0) {
                        j11 += j;
                        cArr[i14] = (char) bF;
                        i14++;
                    }
                    i13 = i14;
                    jB = j11;
                } else if (bF3 < -32) {
                    if (j11 >= j10) {
                        throw InvalidProtocolBufferException.invalidUtf8();
                    }
                    jB += 2;
                    a.b(bF3, eVar.f(j11), cArr, i13);
                    i13++;
                } else if (bF3 < -16) {
                    if (j11 >= j10 - j) {
                        throw InvalidProtocolBufferException.invalidUtf8();
                    }
                    long j12 = 2 + jB;
                    jB += 3;
                    a.c(bF3, eVar.f(j11), eVar.f(j12), cArr, i13);
                    i13++;
                } else {
                    if (j11 >= j10 - 2) {
                        throw InvalidProtocolBufferException.invalidUtf8();
                    }
                    byte bF4 = eVar.f(j11);
                    long j13 = jB + 3;
                    byte bF5 = eVar.f(2 + jB);
                    jB += 4;
                    a.a(bF3, bF4, bF5, eVar.f(j13), cArr, i13);
                    i13 += 2;
                }
                j = 1;
            }
            return new String(cArr, 0, i13);
        }

        @Override // com.google.protobuf.y0.b
        public final int d(CharSequence charSequence, byte[] bArr, int i10, int i11) {
            long j;
            long j10;
            long j11;
            int i12;
            char cCharAt;
            long j12 = i10;
            long j13 = ((long) i11) + j12;
            int length = charSequence.length();
            if (length > i11 || bArr.length - i11 < i10) {
                throw new ArrayIndexOutOfBoundsException("Failed writing " + charSequence.charAt(length - 1) + " at index " + (i10 + i11));
            }
            int i13 = 0;
            while (true) {
                j = 1;
                if (i13 >= length || (cCharAt = charSequence.charAt(i13)) >= 128) {
                    break;
                }
                x0.n(bArr, j12, (byte) cCharAt);
                i13++;
                j12 = 1 + j12;
            }
            if (i13 == length) {
                return (int) j12;
            }
            while (i13 < length) {
                char cCharAt2 = charSequence.charAt(i13);
                if (cCharAt2 < 128 && j12 < j13) {
                    x0.n(bArr, j12, (byte) cCharAt2);
                    j11 = j13;
                    j10 = j;
                    j12 += j;
                } else if (cCharAt2 >= 2048 || j12 > j13 - 2) {
                    j10 = j;
                    if ((cCharAt2 >= 55296 && 57343 >= cCharAt2) || j12 > j13 - 3) {
                        j11 = j13;
                        if (j12 > j11 - 4) {
                            if (55296 <= cCharAt2 && cCharAt2 <= 57343 && ((i12 = i13 + 1) == length || !Character.isSurrogatePair(cCharAt2, charSequence.charAt(i12)))) {
                                throw new d(i13, length);
                            }
                            throw new ArrayIndexOutOfBoundsException("Failed writing " + cCharAt2 + " at index " + j12);
                        }
                        int i14 = i13 + 1;
                        if (i14 != length) {
                            char cCharAt3 = charSequence.charAt(i14);
                            if (Character.isSurrogatePair(cCharAt2, cCharAt3)) {
                                int codePoint = Character.toCodePoint(cCharAt2, cCharAt3);
                                x0.n(bArr, j12, (byte) ((codePoint >>> 18) | ct.f14579i));
                                x0.n(bArr, j12 + j10, (byte) (((codePoint >>> 12) & 63) | 128));
                                long j14 = j12 + 3;
                                x0.n(bArr, j12 + 2, (byte) (((codePoint >>> 6) & 63) | 128));
                                j12 += 4;
                                x0.n(bArr, j14, (byte) ((codePoint & 63) | 128));
                                i13 = i14;
                            } else {
                                i13 = i14;
                            }
                        }
                        throw new d(i13 - 1, length);
                    }
                    x0.n(bArr, j12, (byte) ((cCharAt2 >>> '\f') | 480));
                    j11 = j13;
                    long j15 = j12 + 2;
                    x0.n(bArr, j12 + j10, (byte) (((cCharAt2 >>> 6) & 63) | 128));
                    j12 += 3;
                    x0.n(bArr, j15, (byte) ((cCharAt2 & '?') | 128));
                } else {
                    j10 = j;
                    long j16 = j12 + j10;
                    x0.n(bArr, j12, (byte) ((cCharAt2 >>> 6) | 960));
                    j12 += 2;
                    x0.n(bArr, j16, (byte) ((cCharAt2 & '?') | 128));
                    j11 = j13;
                }
                i13++;
                j = j10;
                j13 = j11;
            }
            return (int) j12;
        }

        @Override // com.google.protobuf.y0.b
        public final void f(CharSequence charSequence, ByteBuffer byteBuffer) {
            long j;
            char c10;
            long j10;
            int i10;
            char cCharAt;
            long jB = x0.b(byteBuffer);
            long jPosition = ((long) byteBuffer.position()) + jB;
            long jLimit = ((long) byteBuffer.limit()) + jB;
            int length = charSequence.length();
            if (length > jLimit - jPosition) {
                throw new ArrayIndexOutOfBoundsException("Failed writing " + charSequence.charAt(length - 1) + " at index " + byteBuffer.limit());
            }
            int i11 = 0;
            while (true) {
                j = 1;
                c10 = 128;
                if (i11 >= length || (cCharAt = charSequence.charAt(i11)) >= 128) {
                    break;
                }
                x0.m((byte) cCharAt, jPosition);
                i11++;
                jPosition = 1 + jPosition;
            }
            if (i11 == length) {
                byteBuffer.position((int) (jPosition - jB));
                return;
            }
            while (i11 < length) {
                char cCharAt2 = charSequence.charAt(i11);
                if (cCharAt2 >= c10 || jPosition >= jLimit) {
                    j10 = j;
                    if (cCharAt2 < 2048 && jPosition <= jLimit - 2) {
                        long j11 = jPosition + j10;
                        x0.m((byte) ((cCharAt2 >>> 6) | 960), jPosition);
                        jPosition += 2;
                        x0.m((byte) ((cCharAt2 & '?') | 128), j11);
                    } else {
                        if ((cCharAt2 >= 55296 && 57343 >= cCharAt2) || jPosition > jLimit - 3) {
                            jB = jB;
                            jLimit = jLimit;
                            if (jPosition > jLimit - 4) {
                                if (55296 <= cCharAt2 && cCharAt2 <= 57343 && ((i10 = i11 + 1) == length || !Character.isSurrogatePair(cCharAt2, charSequence.charAt(i10)))) {
                                    throw new d(i11, length);
                                }
                                throw new ArrayIndexOutOfBoundsException("Failed writing " + cCharAt2 + " at index " + jPosition);
                            }
                            int i12 = i11 + 1;
                            if (i12 != length) {
                                char cCharAt3 = charSequence.charAt(i12);
                                if (Character.isSurrogatePair(cCharAt2, cCharAt3)) {
                                    int codePoint = Character.toCodePoint(cCharAt2, cCharAt3);
                                    x0.m((byte) ((codePoint >>> 18) | ct.f14579i), jPosition);
                                    x0.m((byte) (((codePoint >>> 12) & 63) | 128), jPosition + j10);
                                    long j12 = jPosition + 3;
                                    x0.m((byte) (((codePoint >>> 6) & 63) | 128), jPosition + 2);
                                    jPosition += 4;
                                    x0.m((byte) ((codePoint & 63) | 128), j12);
                                    i11 = i12;
                                } else {
                                    i11 = i12;
                                }
                            }
                            throw new d(i11 - 1, length);
                        }
                        x0.m((byte) ((cCharAt2 >>> '\f') | 480), jPosition);
                        long j13 = jPosition + 2;
                        x0.m((byte) (((cCharAt2 >>> 6) & 63) | 128), jPosition + j10);
                        jPosition += 3;
                        x0.m((byte) ((cCharAt2 & '?') | 128), j13);
                    }
                } else {
                    x0.m((byte) cCharAt2, jPosition);
                    jB = jB;
                    jLimit = jLimit;
                    jPosition += j;
                    j10 = j;
                }
                i11++;
                j = j10;
                jB = jB;
                jLimit = jLimit;
                c10 = 128;
            }
            byteBuffer.position((int) (jPosition - jB));
        }

        /* JADX WARN: Code restructure failed: missing block: B:13:0x0038, code lost:
        
            if (com.google.protobuf.x0.i(r8, r25) > (-65)) goto L16;
         */
        /* JADX WARN: Code restructure failed: missing block: B:31:0x0069, code lost:
        
            if (com.google.protobuf.x0.i(r8, r25) > (-65)) goto L32;
         */
        @Override // com.google.protobuf.y0.b
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct code enable 'Show inconsistent code' option in preferences
        */
        public final int h(int r23, int r24, byte[] r25, int r26) {
            /*
                Method dump skipped, instruction units count: 438
                To view this dump change 'Code comments level' option to 'DEBUG'
            */
            throw new UnsupportedOperationException("Method not decompiled: com.google.protobuf.y0.e.h(int, int, byte[], int):int");
        }

        @Override // com.google.protobuf.y0.b
        public final int k(ByteBuffer byteBuffer, int i10, int i11, int i12) {
            int i13;
            int i14;
            byte bF;
            long j;
            if ((i11 | i12 | (byteBuffer.limit() - i12)) < 0) {
                throw new ArrayIndexOutOfBoundsException(String.format("buffer limit=%d, index=%d, limit=%d", Integer.valueOf(byteBuffer.limit()), Integer.valueOf(i11), Integer.valueOf(i12)));
            }
            long jB = x0.b(byteBuffer) + ((long) i11);
            long j10 = ((long) (i12 - i11)) + jB;
            byte b10 = -19;
            byte b11 = -16;
            if (i10 == 0) {
                i13 = 0;
            } else {
                if (jB >= j10) {
                    return i10;
                }
                i13 = 0;
                byte b12 = (byte) i10;
                if (b12 < -32) {
                    if (b12 < -62) {
                        return -1;
                    }
                    j = jB + 1;
                    if (x0.f12606c.f(jB) > -65) {
                        return -1;
                    }
                } else if (b12 < -16) {
                    byte bF2 = (byte) (~(i10 >> 8));
                    if (bF2 == 0) {
                        long j11 = jB + 1;
                        bF2 = x0.f12606c.f(jB);
                        if (j11 >= j10) {
                            return y0.f(b12, bF2);
                        }
                        jB = j11;
                    }
                    if (bF2 > -65) {
                        return -1;
                    }
                    if (b12 == -32 && bF2 < -96) {
                        return -1;
                    }
                    if (b12 == -19 && bF2 >= -96) {
                        return -1;
                    }
                    j = jB + 1;
                    if (x0.f12606c.f(jB) > -65) {
                        return -1;
                    }
                } else {
                    byte bF3 = (byte) (~(i10 >> 8));
                    if (bF3 == 0) {
                        long j12 = jB + 1;
                        bF3 = x0.f12606c.f(jB);
                        if (j12 >= j10) {
                            return y0.f(b12, bF3);
                        }
                        jB = j12;
                        bF = 0;
                    } else {
                        bF = (byte) (i10 >> 16);
                    }
                    if (bF == 0) {
                        long j13 = jB + 1;
                        bF = x0.f12606c.f(jB);
                        if (j13 >= j10) {
                            return y0.g(b12, bF3, bF);
                        }
                        jB = j13;
                    }
                    if (bF3 > -65 || (((bF3 + 112) + (b12 << 28)) >> 30) != 0 || bF > -65) {
                        return -1;
                    }
                    long j14 = jB + 1;
                    if (x0.f12606c.f(jB) > -65) {
                        return -1;
                    }
                    jB = j14;
                }
                jB = j;
            }
            int i15 = (int) (j10 - jB);
            if (i15 >= 16) {
                int i16 = (int) ((-jB) & 7);
                int i17 = i16;
                long j15 = jB;
                while (true) {
                    if (i17 <= 0) {
                        int i18 = i15 - i16;
                        while (i18 >= 8 && (x0.f12606c.k(j15) & (-9187201950435737472L)) == 0) {
                            j15 += 8;
                            i18 -= 8;
                        }
                        i14 = i15 - i18;
                        break;
                    }
                    long j16 = j15 + 1;
                    if (x0.f12606c.f(j15) < 0) {
                        i14 = i16 - i17;
                        break;
                    }
                    i17--;
                    j15 = j16;
                }
            } else {
                i14 = 0;
            }
            long j17 = jB + ((long) i14);
            int i19 = i15 - i14;
            while (true) {
                byte b13 = 0;
                while (i19 > 0) {
                    long j18 = j17 + 1;
                    byte bF4 = x0.f12606c.f(j17);
                    if (bF4 < 0) {
                        j17 = j18;
                        b13 = bF4;
                        break;
                    }
                    i19--;
                    j17 = j18;
                    b13 = bF4;
                }
                if (i19 == 0) {
                    return i13;
                }
                int i20 = i19 - 1;
                if (b13 < -32) {
                    if (i20 == 0) {
                        return b13;
                    }
                    i19 -= 2;
                    if (b13 < -62) {
                        return -1;
                    }
                    long j19 = j17 + 1;
                    if (x0.f12606c.f(j17) > -65) {
                        return -1;
                    }
                    j17 = j19;
                } else if (b13 < b11) {
                    if (i20 < 2) {
                        return l(b13, j17, i20);
                    }
                    i19 -= 3;
                    long j20 = j17 + 1;
                    x0.e eVar = x0.f12606c;
                    byte bF5 = eVar.f(j17);
                    if (bF5 > -65) {
                        return -1;
                    }
                    if (b13 == -32 && bF5 < -96) {
                        return -1;
                    }
                    if (b13 == b10 && bF5 >= -96) {
                        return -1;
                    }
                    j17 += 2;
                    if (eVar.f(j20) > -65) {
                        return -1;
                    }
                } else {
                    if (i20 < 3) {
                        return l(b13, j17, i20);
                    }
                    i19 -= 4;
                    long j21 = j17 + 1;
                    x0.e eVar2 = x0.f12606c;
                    byte bF6 = eVar2.f(j17);
                    if (bF6 > -65 || (((bF6 + 112) + (b13 << 28)) >> 30) != 0) {
                        return -1;
                    }
                    long j22 = j17 + 2;
                    if (eVar2.f(j21) > -65) {
                        return -1;
                    }
                    j17 += 3;
                    if (eVar2.f(j22) > -65) {
                        return -1;
                    }
                }
                b10 = -19;
                b11 = -16;
            }
        }
    }

    static {
        f12613a = (x0.f12608e && x0.f12607d && !com.google.protobuf.b.a()) ? new e() : new c();
    }

    public static int a(int i10, byte[] bArr, int i11) {
        byte b10 = bArr[i10 - 1];
        int i12 = i11 - i10;
        if (i12 == 0) {
            if (b10 > -12) {
                return -1;
            }
            return b10;
        }
        if (i12 == 1) {
            return f(b10, bArr[i10]);
        }
        if (i12 == 2) {
            return g(b10, bArr[i10], bArr[i10 + 1]);
        }
        throw new AssertionError();
    }

    public static int b(ByteBuffer byteBuffer, int i10, int i11, int i12) {
        if (i12 == 0) {
            if (i10 > -12) {
                return -1;
            }
            return i10;
        }
        if (i12 == 1) {
            return f(i10, byteBuffer.get(i11));
        }
        if (i12 == 2) {
            return g(i10, byteBuffer.get(i11), byteBuffer.get(i11 + 1));
        }
        throw new AssertionError();
    }

    public static String c(ByteBuffer byteBuffer, int i10, int i11) throws InvalidProtocolBufferException {
        b bVar = f12613a;
        bVar.getClass();
        if (byteBuffer.hasArray()) {
            return bVar.a(byteBuffer.arrayOffset() + i10, byteBuffer.array(), i11);
        }
        return byteBuffer.isDirect() ? bVar.c(byteBuffer, i10, i11) : b.b(byteBuffer, i10, i11);
    }

    public static void d(String str, ByteBuffer byteBuffer) {
        b bVar = f12613a;
        bVar.getClass();
        if (byteBuffer.hasArray()) {
            int iArrayOffset = byteBuffer.arrayOffset();
            byteBuffer.position(bVar.d(str, byteBuffer.array(), byteBuffer.position() + iArrayOffset, byteBuffer.remaining()) - iArrayOffset);
        } else if (byteBuffer.isDirect()) {
            bVar.f(str, byteBuffer);
        } else {
            b.e(str, byteBuffer);
        }
    }

    public static int e(String str) {
        int length = str.length();
        int i10 = 0;
        int i11 = 0;
        while (i11 < length && str.charAt(i11) < 128) {
            i11++;
        }
        int i12 = length;
        while (i11 < length) {
            char cCharAt = str.charAt(i11);
            if (cCharAt >= 2048) {
                int length2 = str.length();
                while (i11 < length2) {
                    char cCharAt2 = str.charAt(i11);
                    if (cCharAt2 < 2048) {
                        i10 += (127 - cCharAt2) >>> 31;
                    } else {
                        i10 += 2;
                        if (55296 <= cCharAt2 && cCharAt2 <= 57343) {
                            if (Character.codePointAt(str, i11) < 65536) {
                                throw new d(i11, length2);
                            }
                            i11++;
                        }
                    }
                    i11++;
                }
                i12 += i10;
                break;
            }
            i12 += (127 - cCharAt) >>> 31;
            i11++;
        }
        if (i12 >= length) {
            return i12;
        }
        throw new IllegalArgumentException("UTF-8 length does not fit in int: " + (((long) i12) + 4294967296L));
    }

    public static int f(int i10, int i11) {
        if (i10 > -12 || i11 > -65) {
            return -1;
        }
        return i10 ^ (i11 << 8);
    }

    public static int g(int i10, int i11, int i12) {
        if (i10 > -12 || i11 > -65 || i12 > -65) {
            return -1;
        }
        return (i10 ^ (i11 << 8)) ^ (i12 << 16);
    }
}
