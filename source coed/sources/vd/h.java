package vd;

import com.applovin.shadow.okio.Utf8;
import java.io.Serializable;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;

/* JADX INFO: loaded from: classes3.dex */
public class h implements Serializable, Comparable<h> {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final h f35414d = new h(new byte[0]);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final byte[] f35415a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public transient int f35416b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public transient String f35417c;

    public static final class a {
        /* JADX WARN: Code duplicated, block: B:66:0x00ce  */
        /* JADX WARN: Code duplicated, block: B:68:0x00d4 A[RETURN] */
        public static h a(String str) {
            int i10;
            char cCharAt;
            byte[] bArr = vd.a.f35372a;
            int length = str.length();
            while (length > 0 && ((cCharAt = str.charAt(length - 1)) == '=' || cCharAt == '\n' || cCharAt == '\r' || cCharAt == ' ' || cCharAt == '\t')) {
                length--;
            }
            int i11 = (int) ((((long) length) * 6) / 8);
            byte[] bArrCopyOf = new byte[i11];
            int i12 = 0;
            int i13 = 0;
            int i14 = 0;
            int i15 = 0;
            while (true) {
                if (i12 >= length) {
                    int i16 = i13 % 4;
                    if (i16 != 1) {
                        if (i16 == 2) {
                            bArrCopyOf[i15] = (byte) ((i14 << 12) >> 16);
                            i15++;
                        } else if (i16 == 3) {
                            int i17 = i14 << 6;
                            int i18 = i15 + 1;
                            bArrCopyOf[i15] = (byte) (i17 >> 16);
                            i15 += 2;
                            bArrCopyOf[i18] = (byte) (i17 >> 8);
                        }
                        if (i15 != i11) {
                            bArrCopyOf = Arrays.copyOf(bArrCopyOf, i15);
                        }
                    }
                    if (bArrCopyOf != null) {
                        return new h(bArrCopyOf);
                    }
                    return null;
                }
                char cCharAt2 = str.charAt(i12);
                if ('A' <= cCharAt2 && cCharAt2 < '[') {
                    i10 = cCharAt2 - 'A';
                } else if ('a' <= cCharAt2 && cCharAt2 < '{') {
                    i10 = cCharAt2 - 'G';
                } else if ('0' <= cCharAt2 && cCharAt2 < ':') {
                    i10 = cCharAt2 + 4;
                } else if (cCharAt2 == '+' || cCharAt2 == '-') {
                    i10 = 62;
                } else {
                    if (cCharAt2 != '/' && cCharAt2 != '_') {
                        if (cCharAt2 != '\n' && cCharAt2 != '\r' && cCharAt2 != ' ' && cCharAt2 != '\t') {
                            break;
                        }
                    } else {
                        i10 = 63;
                    }
                    i12++;
                }
                i14 = (i14 << 6) | i10;
                i13++;
                if (i13 % 4 == 0) {
                    bArrCopyOf[i15] = (byte) (i14 >> 16);
                    int i19 = i15 + 2;
                    bArrCopyOf[i15 + 1] = (byte) (i14 >> 8);
                    i15 += 3;
                    bArrCopyOf[i19] = (byte) i14;
                }
                i12++;
            }
            bArrCopyOf = null;
            if (bArrCopyOf != null) {
                return new h(bArrCopyOf);
            }
            return null;
        }

        public static h b(String str) {
            if (str.length() % 2 != 0) {
                throw new IllegalArgumentException("Unexpected hex string: ".concat(str).toString());
            }
            int length = str.length() / 2;
            byte[] bArr = new byte[length];
            for (int i10 = 0; i10 < length; i10++) {
                int i11 = i10 * 2;
                bArr[i10] = (byte) (wd.b.a(str.charAt(i11 + 1)) + (wd.b.a(str.charAt(i11)) << 4));
            }
            return new h(bArr);
        }

        public static h c(String str) {
            h hVar = new h(str.getBytes(xc.a.f36811b));
            hVar.f35417c = str;
            return hVar;
        }

        public static h d(byte[] bArr) {
            e.a aVar = b.f35379a;
            int length = bArr.length;
            b.b(bArr.length, 0, length);
            a8.d.h(length, bArr.length);
            return new h(Arrays.copyOfRange(bArr, 0, length));
        }
    }

    public h(byte[] bArr) {
        this.f35415a = bArr;
    }

    public static h A(h hVar, int i10, int i11, int i12) {
        if ((i12 & 1) != 0) {
            i10 = 0;
        }
        if ((i12 & 2) != 0) {
            i11 = b.f35380b;
        }
        return hVar.z(i10, i11);
    }

    public static int s(h hVar, h hVar2) {
        hVar.getClass();
        return hVar.r(hVar2.u(), 0);
    }

    public h C() {
        int i10 = 0;
        while (true) {
            byte[] bArr = this.f35415a;
            if (i10 >= bArr.length) {
                return this;
            }
            byte b10 = bArr[i10];
            if (b10 >= 65 && b10 <= 90) {
                byte[] bArrCopyOf = Arrays.copyOf(bArr, bArr.length);
                bArrCopyOf[i10] = (byte) (b10 + 32);
                for (int i11 = i10 + 1; i11 < bArrCopyOf.length; i11++) {
                    byte b11 = bArrCopyOf[i11];
                    if (b11 >= 65 && b11 <= 90) {
                        bArrCopyOf[i11] = (byte) (b11 + 32);
                    }
                }
                return new h(bArrCopyOf);
            }
            i10++;
        }
    }

    public final String E() {
        String str = this.f35417c;
        if (str != null) {
            return str;
        }
        String str2 = new String(u(), xc.a.f36811b);
        this.f35417c = str2;
        return str2;
    }

    public void F(int i10, e eVar) {
        eVar.write(this.f35415a, 0, i10);
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof h) {
            h hVar = (h) obj;
            int iP = hVar.p();
            byte[] bArr = this.f35415a;
            if (iP == bArr.length && hVar.y(0, bArr, 0, bArr.length)) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        int i10 = this.f35416b;
        if (i10 != 0) {
            return i10;
        }
        int iHashCode = Arrays.hashCode(this.f35415a);
        this.f35416b = iHashCode;
        return iHashCode;
    }

    public String k() {
        byte[] bArr = vd.a.f35372a;
        byte[] bArr2 = this.f35415a;
        byte[] bArr3 = new byte[((bArr2.length + 2) / 3) * 4];
        int length = bArr2.length - (bArr2.length % 3);
        int i10 = 0;
        int i11 = 0;
        while (i10 < length) {
            byte b10 = bArr2[i10];
            int i12 = i10 + 2;
            byte b11 = bArr2[i10 + 1];
            i10 += 3;
            byte b12 = bArr2[i12];
            bArr3[i11] = bArr[(b10 & 255) >> 2];
            bArr3[i11 + 1] = bArr[((b10 & 3) << 4) | ((b11 & 255) >> 4)];
            int i13 = i11 + 3;
            bArr3[i11 + 2] = bArr[((b11 & 15) << 2) | ((b12 & 255) >> 6)];
            i11 += 4;
            bArr3[i13] = bArr[b12 & Utf8.REPLACEMENT_BYTE];
        }
        int length2 = bArr2.length - length;
        if (length2 == 1) {
            byte b13 = bArr2[i10];
            bArr3[i11] = bArr[(b13 & 255) >> 2];
            bArr3[i11 + 1] = bArr[(b13 & 3) << 4];
            bArr3[i11 + 2] = 61;
            bArr3[i11 + 3] = 61;
        } else if (length2 == 2) {
            int i14 = i10 + 1;
            byte b14 = bArr2[i10];
            byte b15 = bArr2[i14];
            bArr3[i11] = bArr[(b14 & 255) >> 2];
            bArr3[i11 + 1] = bArr[((b14 & 3) << 4) | ((b15 & 255) >> 4)];
            bArr3[i11 + 2] = bArr[(b15 & 15) << 2];
            bArr3[i11 + 3] = 61;
        }
        return new String(bArr3, xc.a.f36811b);
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: l, reason: merged with bridge method [inline-methods] */
    public final int compareTo(h hVar) {
        int iP = p();
        int iP2 = hVar.p();
        int iMin = Math.min(iP, iP2);
        for (int i10 = 0; i10 < iMin; i10++) {
            int iV = v(i10) & 255;
            int iV2 = hVar.v(i10) & 255;
            if (iV != iV2) {
                return iV < iV2 ? -1 : 1;
            }
        }
        if (iP == iP2) {
            return 0;
        }
        return iP < iP2 ? -1 : 1;
    }

    public h m(String str) throws NoSuchAlgorithmException {
        MessageDigest messageDigest = MessageDigest.getInstance(str);
        messageDigest.update(this.f35415a, 0, p());
        return new h(messageDigest.digest());
    }

    public int p() {
        return this.f35415a.length;
    }

    public String q() {
        byte[] bArr = this.f35415a;
        char[] cArr = new char[bArr.length * 2];
        int i10 = 0;
        for (byte b10 : bArr) {
            int i11 = i10 + 1;
            char[] cArr2 = wd.b.f36282a;
            cArr[i10] = cArr2[(b10 >> 4) & 15];
            i10 += 2;
            cArr[i11] = cArr2[b10 & 15];
        }
        return new String(cArr);
    }

    public int r(byte[] bArr, int i10) {
        byte[] bArr2 = this.f35415a;
        int length = bArr2.length - bArr.length;
        int iMax = Math.max(i10, 0);
        if (iMax > length) {
            return -1;
        }
        while (!b.a(bArr2, iMax, bArr, 0, bArr.length)) {
            if (iMax == length) {
                return -1;
            }
            iMax++;
        }
        return iMax;
    }

    /* JADX WARN: Code duplicated, block: B:179:0x01b8 A[EDGE_INSN: B:179:0x01b8->B:180:0x01b9 BREAK  A[LOOP:0: B:7:0x000e->B:247:0x000e]] */
    public String toString() {
        h hVar;
        byte b10;
        int i10;
        byte[] bArr = this.f35415a;
        if (bArr.length == 0) {
            return "[size=0]";
        }
        int length = bArr.length;
        int i11 = 0;
        int i12 = 0;
        int i13 = 0;
        loop0: while (true) {
            if (i11 >= length) {
                break;
            }
            byte b11 = bArr[i11];
            if (b11 < 0) {
                if ((b11 >> 5) != -2) {
                    if ((b11 >> 4) != -2) {
                        if ((b11 >> 3) != -2) {
                            if (i13 == 64) {
                                break;
                            }
                            i12 = -1;
                            break;
                        }
                        int i14 = i11 + 3;
                        if (length > i14) {
                            byte b12 = bArr[i11 + 1];
                            if ((b12 & 192) != 128) {
                                if (i13 == 64) {
                                    break;
                                }
                                i12 = -1;
                                break;
                            }
                            byte b13 = bArr[i11 + 2];
                            if ((b13 & 192) != 128) {
                                if (i13 == 64) {
                                    break;
                                }
                                i12 = -1;
                                break;
                            }
                            byte b14 = bArr[i14];
                            if ((b14 & 192) != 128) {
                                if (i13 == 64) {
                                    break;
                                }
                                i12 = -1;
                                break;
                            }
                            int i15 = (((b14 ^ 3678080) ^ (b13 << 6)) ^ (b12 << 12)) ^ (b11 << 18);
                            if (i15 <= 1114111) {
                                if (55296 <= i15 && i15 < 57344) {
                                    if (i13 == 64) {
                                        break;
                                    }
                                    i12 = -1;
                                    break;
                                }
                                if (i15 >= 65536) {
                                    i10 = i13 + 1;
                                    if (i13 == 64) {
                                        break;
                                    }
                                    if ((i15 != 10 && i15 != 13 && ((i15 >= 0 && i15 < 32) || (127 <= i15 && i15 < 160))) || i15 == 65533) {
                                        i12 = -1;
                                        break;
                                    }
                                    i12 += i15 < 65536 ? 1 : 2;
                                    cc.r rVar = cc.r.f5602a;
                                    i11 += 4;
                                    i13 = i10;
                                } else {
                                    if (i13 == 64) {
                                        break;
                                    }
                                    i12 = -1;
                                    break;
                                }
                            } else {
                                if (i13 == 64) {
                                    break;
                                }
                                i12 = -1;
                                break;
                            }
                        } else {
                            if (i13 == 64) {
                                break;
                            }
                            i12 = -1;
                            break;
                        }
                    } else {
                        int i16 = i11 + 2;
                        if (length > i16) {
                            byte b15 = bArr[i11 + 1];
                            if ((b15 & 192) != 128) {
                                if (i13 == 64) {
                                    break;
                                }
                                i12 = -1;
                                break;
                            }
                            byte b16 = bArr[i16];
                            if ((b16 & 192) != 128) {
                                if (i13 == 64) {
                                    break;
                                }
                                i12 = -1;
                                break;
                            }
                            int i17 = ((b16 ^ (-123008)) ^ (b15 << 6)) ^ (b11 << 12);
                            if (i17 >= 2048) {
                                if (55296 <= i17 && i17 < 57344) {
                                    if (i13 == 64) {
                                        break;
                                    }
                                    i12 = -1;
                                    break;
                                }
                                i10 = i13 + 1;
                                if (i13 == 64) {
                                    break;
                                }
                                if ((i17 != 10 && i17 != 13 && ((i17 >= 0 && i17 < 32) || (127 <= i17 && i17 < 160))) || i17 == 65533) {
                                    i12 = -1;
                                    break;
                                }
                                i12 += i17 < 65536 ? 1 : 2;
                                cc.r rVar2 = cc.r.f5602a;
                                i11 += 3;
                                i13 = i10;
                            } else {
                                if (i13 == 64) {
                                    break;
                                }
                                i12 = -1;
                                break;
                            }
                        } else {
                            if (i13 == 64) {
                                break;
                            }
                            i12 = -1;
                            break;
                        }
                    }
                } else {
                    int i18 = i11 + 1;
                    if (length > i18) {
                        byte b17 = bArr[i18];
                        if ((b17 & 192) != 128) {
                            if (i13 == 64) {
                                break;
                            }
                            i12 = -1;
                            break;
                        }
                        int i19 = (b17 ^ 3968) ^ (b11 << 6);
                        if (i19 >= 128) {
                            i10 = i13 + 1;
                            if (i13 == 64) {
                                break;
                            }
                            if ((i19 != 10 && i19 != 13 && ((i19 >= 0 && i19 < 32) || (127 <= i19 && i19 < 160))) || i19 == 65533) {
                                i12 = -1;
                                break;
                            }
                            i12 += i19 < 65536 ? 1 : 2;
                            cc.r rVar3 = cc.r.f5602a;
                            i11 += 2;
                            i13 = i10;
                        } else {
                            if (i13 == 64) {
                                break;
                            }
                            i12 = -1;
                            break;
                        }
                    } else {
                        if (i13 == 64) {
                            break;
                        }
                        i12 = -1;
                        break;
                    }
                }
            } else {
                int i20 = i13 + 1;
                if (i13 == 64) {
                    break;
                }
                if ((b11 == 10 || b11 == 13 || ((b11 < 0 || b11 >= 32) && (127 > b11 || b11 >= 160))) && b11 != 65533) {
                    i12 += b11 < 65536 ? 1 : 2;
                    i11++;
                    while (true) {
                        i13 = i20;
                        if (i11 < length && (b10 = bArr[i11]) >= 0) {
                            i11++;
                            i20 = i13 + 1;
                            if (i13 == 64) {
                                break loop0;
                            }
                            if ((b10 == 10 || b10 == 13 || ((b10 < 0 || b10 >= 32) && (127 > b10 || b10 >= 160))) && b10 != 65533) {
                                i12 += b10 < 65536 ? 1 : 2;
                            }
                        }
                    }
                }
                i12 = -1;
                break;
            }
        }
        if (i12 != -1) {
            String strE = E();
            String strT = xc.l.t(xc.l.t(xc.l.t(strE.substring(0, i12), "\\", "\\\\", false), "\n", "\\n", false), "\r", "\\r", false);
            if (i12 >= strE.length()) {
                return a3.c.d(']', "[text=", strT);
            }
            return "[size=" + bArr.length + " text=" + strT + "…]";
        }
        if (bArr.length <= 64) {
            return "[hex=" + q() + ']';
        }
        StringBuilder sb2 = new StringBuilder("[size=");
        sb2.append(bArr.length);
        sb2.append(" hex=");
        int iP = 64 == b.f35380b ? p() : 64;
        if (iP > bArr.length) {
            throw new IllegalArgumentException(androidx.appcompat.widget.y.f(new StringBuilder("endIndex > length("), bArr.length, ')').toString());
        }
        if (iP < 0) {
            throw new IllegalArgumentException("endIndex < beginIndex");
        }
        if (iP == bArr.length) {
            hVar = this;
        } else {
            a8.d.h(iP, bArr.length);
            hVar = new h(Arrays.copyOfRange(bArr, 0, iP));
        }
        sb2.append(hVar.q());
        sb2.append("…]");
        return sb2.toString();
    }

    public byte[] u() {
        return this.f35415a;
    }

    public byte v(int i10) {
        return this.f35415a[i10];
    }

    public int w(byte[] bArr, int i10) {
        if (i10 == b.f35380b) {
            i10 = p();
        }
        byte[] bArr2 = this.f35415a;
        for (int iMin = Math.min(i10, bArr2.length - bArr.length); -1 < iMin; iMin--) {
            if (b.a(bArr2, iMin, bArr, 0, bArr.length)) {
                return iMin;
            }
        }
        return -1;
    }

    public boolean x(int i10, h hVar, int i11) {
        return hVar.y(0, this.f35415a, i10, i11);
    }

    public boolean y(int i10, byte[] bArr, int i11, int i12) {
        if (i10 < 0) {
            return false;
        }
        byte[] bArr2 = this.f35415a;
        return i10 <= bArr2.length - i12 && i11 >= 0 && i11 <= bArr.length - i12 && b.a(bArr2, i10, bArr, i11, i12);
    }

    public h z(int i10, int i11) {
        if (i11 == b.f35380b) {
            i11 = p();
        }
        if (i10 < 0) {
            throw new IllegalArgumentException("beginIndex < 0");
        }
        byte[] bArr = this.f35415a;
        if (i11 > bArr.length) {
            throw new IllegalArgumentException(androidx.appcompat.widget.y.f(new StringBuilder("endIndex > length("), bArr.length, ')').toString());
        }
        if (i11 - i10 < 0) {
            throw new IllegalArgumentException("endIndex < beginIndex");
        }
        if (i10 == 0 && i11 == bArr.length) {
            return this;
        }
        a8.d.h(i11, bArr.length);
        return new h(Arrays.copyOfRange(bArr, i10, i11));
    }
}
