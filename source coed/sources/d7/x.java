package d7;

import com.applovin.shadow.okio.Utf8;
import java.nio.charset.Charset;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class x {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public byte[] f21581a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f21582b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f21583c;

    public x() {
        this.f21581a = j0.f21518f;
    }

    public x(int i10) {
        this.f21581a = new byte[i10];
        this.f21583c = i10;
    }

    public x(byte[] bArr) {
        this.f21581a = bArr;
        this.f21583c = bArr.length;
    }

    public x(byte[] bArr, int i10) {
        this.f21581a = bArr;
        this.f21583c = i10;
    }

    public final void A(int i10) {
        a.b(i10 >= 0 && i10 <= this.f21583c);
        this.f21582b = i10;
    }

    public final void B(int i10) {
        A(this.f21582b + i10);
    }

    public final int a() {
        return this.f21583c - this.f21582b;
    }

    public final void b(int i10) {
        byte[] bArr = this.f21581a;
        if (i10 > bArr.length) {
            this.f21581a = Arrays.copyOf(bArr, i10);
        }
    }

    public final void c(int i10, byte[] bArr, int i11) {
        System.arraycopy(this.f21581a, this.f21582b, bArr, i10, i11);
        this.f21582b += i11;
    }

    public final int d() {
        byte[] bArr = this.f21581a;
        int i10 = this.f21582b;
        int i11 = i10 + 1;
        this.f21582b = i11;
        int i12 = (bArr[i10] & 255) << 24;
        int i13 = i10 + 2;
        this.f21582b = i13;
        int i14 = ((bArr[i11] & 255) << 16) | i12;
        int i15 = i10 + 3;
        this.f21582b = i15;
        int i16 = i14 | ((bArr[i13] & 255) << 8);
        this.f21582b = i10 + 4;
        return (bArr[i15] & 255) | i16;
    }

    /* JADX WARN: Code duplicated, block: B:31:0x0065  */
    /* JADX WARN: Code duplicated, block: B:33:0x006b  */
    public final String e() {
        int i10;
        if (a() == 0) {
            return null;
        }
        int i11 = this.f21582b;
        while (i11 < this.f21583c) {
            byte b10 = this.f21581a[i11];
            int i12 = j0.f21513a;
            if (b10 == 10 || b10 == 13) {
                break;
            }
            i11++;
        }
        int i13 = this.f21582b;
        if (i11 - i13 >= 3) {
            byte[] bArr = this.f21581a;
            if (bArr[i13] == -17 && bArr[i13 + 1] == -69 && bArr[i13 + 2] == -65) {
                this.f21582b = i13 + 3;
            }
        }
        byte[] bArr2 = this.f21581a;
        int i14 = this.f21582b;
        int i15 = j0.f21513a;
        String str = new String(bArr2, i14, i11 - i14, p9.c.f30913c);
        this.f21582b = i11;
        int i16 = this.f21583c;
        if (i11 != i16) {
            byte[] bArr3 = this.f21581a;
            if (bArr3[i11] == 13) {
                int i17 = i11 + 1;
                this.f21582b = i17;
                if (i17 != i16) {
                    i10 = this.f21582b;
                    if (bArr3[i10] == 10) {
                        this.f21582b = i10 + 1;
                    }
                }
            } else {
                i10 = this.f21582b;
                if (bArr3[i10] == 10) {
                    this.f21582b = i10 + 1;
                }
            }
        }
        return str;
    }

    public final int f() {
        byte[] bArr = this.f21581a;
        int i10 = this.f21582b;
        int i11 = i10 + 1;
        this.f21582b = i11;
        int i12 = bArr[i10] & 255;
        int i13 = i10 + 2;
        this.f21582b = i13;
        int i14 = ((bArr[i11] & 255) << 8) | i12;
        int i15 = i10 + 3;
        this.f21582b = i15;
        int i16 = i14 | ((bArr[i13] & 255) << 16);
        this.f21582b = i10 + 4;
        return ((bArr[i15] & 255) << 24) | i16;
    }

    public final short g() {
        byte[] bArr = this.f21581a;
        int i10 = this.f21582b;
        int i11 = i10 + 1;
        this.f21582b = i11;
        int i12 = bArr[i10] & 255;
        this.f21582b = i10 + 2;
        return (short) (((bArr[i11] & 255) << 8) | i12);
    }

    public final long h() {
        byte[] bArr = this.f21581a;
        int i10 = this.f21582b;
        int i11 = i10 + 1;
        this.f21582b = i11;
        long j = ((long) bArr[i10]) & 255;
        int i12 = i10 + 2;
        this.f21582b = i12;
        long j10 = j | ((((long) bArr[i11]) & 255) << 8);
        int i13 = i10 + 3;
        this.f21582b = i13;
        long j11 = j10 | ((((long) bArr[i12]) & 255) << 16);
        this.f21582b = i10 + 4;
        return ((((long) bArr[i13]) & 255) << 24) | j11;
    }

    public final int i() {
        int iF = f();
        if (iF >= 0) {
            return iF;
        }
        throw new IllegalStateException(androidx.appcompat.view.menu.r.f(iF, "Top bit not zero: "));
    }

    public final int j() {
        byte[] bArr = this.f21581a;
        int i10 = this.f21582b;
        int i11 = i10 + 1;
        this.f21582b = i11;
        int i12 = bArr[i10] & 255;
        this.f21582b = i10 + 2;
        return ((bArr[i11] & 255) << 8) | i12;
    }

    public final long k() {
        byte[] bArr = this.f21581a;
        int i10 = this.f21582b;
        int i11 = i10 + 1;
        this.f21582b = i11;
        long j = (((long) bArr[i10]) & 255) << 56;
        int i12 = i10 + 2;
        this.f21582b = i12;
        long j10 = j | ((((long) bArr[i11]) & 255) << 48);
        int i13 = i10 + 3;
        this.f21582b = i13;
        long j11 = j10 | ((((long) bArr[i12]) & 255) << 40);
        int i14 = i10 + 4;
        this.f21582b = i14;
        long j12 = j11 | ((((long) bArr[i13]) & 255) << 32);
        int i15 = i10 + 5;
        this.f21582b = i15;
        long j13 = j12 | ((((long) bArr[i14]) & 255) << 24);
        int i16 = i10 + 6;
        this.f21582b = i16;
        long j14 = j13 | ((((long) bArr[i15]) & 255) << 16);
        int i17 = i10 + 7;
        this.f21582b = i17;
        long j15 = j14 | ((((long) bArr[i16]) & 255) << 8);
        this.f21582b = i10 + 8;
        return (((long) bArr[i17]) & 255) | j15;
    }

    public final String l() {
        if (a() == 0) {
            return null;
        }
        int i10 = this.f21582b;
        while (i10 < this.f21583c && this.f21581a[i10] != 0) {
            i10++;
        }
        byte[] bArr = this.f21581a;
        int i11 = this.f21582b;
        int i12 = j0.f21513a;
        String str = new String(bArr, i11, i10 - i11, p9.c.f30913c);
        this.f21582b = i10;
        if (i10 < this.f21583c) {
            this.f21582b = i10 + 1;
        }
        return str;
    }

    public final String m(int i10) {
        if (i10 == 0) {
            return "";
        }
        int i11 = this.f21582b;
        int i12 = (i11 + i10) - 1;
        int i13 = (i12 >= this.f21583c || this.f21581a[i12] != 0) ? i10 : i10 - 1;
        byte[] bArr = this.f21581a;
        int i14 = j0.f21513a;
        String str = new String(bArr, i11, i13, p9.c.f30913c);
        this.f21582b += i10;
        return str;
    }

    public final short n() {
        byte[] bArr = this.f21581a;
        int i10 = this.f21582b;
        int i11 = i10 + 1;
        this.f21582b = i11;
        int i12 = (bArr[i10] & 255) << 8;
        this.f21582b = i10 + 2;
        return (short) ((bArr[i11] & 255) | i12);
    }

    public final String o(int i10, Charset charset) {
        String str = new String(this.f21581a, this.f21582b, i10, charset);
        this.f21582b += i10;
        return str;
    }

    public final int p() {
        return (q() << 21) | (q() << 14) | (q() << 7) | q();
    }

    public final int q() {
        byte[] bArr = this.f21581a;
        int i10 = this.f21582b;
        this.f21582b = i10 + 1;
        return bArr[i10] & 255;
    }

    public final long r() {
        byte[] bArr = this.f21581a;
        int i10 = this.f21582b;
        int i11 = i10 + 1;
        this.f21582b = i11;
        long j = (((long) bArr[i10]) & 255) << 24;
        int i12 = i10 + 2;
        this.f21582b = i12;
        long j10 = j | ((((long) bArr[i11]) & 255) << 16);
        int i13 = i10 + 3;
        this.f21582b = i13;
        long j11 = j10 | ((((long) bArr[i12]) & 255) << 8);
        this.f21582b = i10 + 4;
        return (((long) bArr[i13]) & 255) | j11;
    }

    public final int s() {
        byte[] bArr = this.f21581a;
        int i10 = this.f21582b;
        int i11 = i10 + 1;
        this.f21582b = i11;
        int i12 = (bArr[i10] & 255) << 16;
        int i13 = i10 + 2;
        this.f21582b = i13;
        int i14 = ((bArr[i11] & 255) << 8) | i12;
        this.f21582b = i10 + 3;
        return (bArr[i13] & 255) | i14;
    }

    public final int t() {
        int iD = d();
        if (iD >= 0) {
            return iD;
        }
        throw new IllegalStateException(androidx.appcompat.view.menu.r.f(iD, "Top bit not zero: "));
    }

    public final long u() {
        long jK = k();
        if (jK >= 0) {
            return jK;
        }
        throw new IllegalStateException(androidx.appcompat.view.menu.r.g(jK, "Top bit not zero: "));
    }

    public final int v() {
        byte[] bArr = this.f21581a;
        int i10 = this.f21582b;
        int i11 = i10 + 1;
        this.f21582b = i11;
        int i12 = (bArr[i10] & 255) << 8;
        this.f21582b = i10 + 2;
        return (bArr[i11] & 255) | i12;
    }

    public final long w() {
        int i10;
        int i11;
        long j = this.f21581a[this.f21582b];
        int i12 = 7;
        while (true) {
            if (i12 >= 0) {
                int i13 = 1 << i12;
                if ((((long) i13) & j) == 0) {
                    if (i12 < 6) {
                        j &= (long) (i13 - 1);
                        i11 = 7 - i12;
                        break;
                    }
                    if (i12 == 7) {
                        i11 = 1;
                        break;
                    }
                } else {
                    i12--;
                }
            }
            i11 = 0;
            break;
        }
        if (i11 == 0) {
            throw new NumberFormatException(androidx.appcompat.view.menu.r.g(j, "Invalid UTF-8 sequence first byte: "));
        }
        for (i10 = 1; i10 < i11; i10++) {
            byte b10 = this.f21581a[this.f21582b + i10];
            if ((b10 & 192) != 128) {
                throw new NumberFormatException(androidx.appcompat.view.menu.r.g(j, "Invalid UTF-8 sequence continuation byte: "));
            }
            j = (j << 6) | ((long) (b10 & Utf8.REPLACEMENT_BYTE));
        }
        this.f21582b += i11;
        return j;
    }

    public final void x(int i10) {
        byte[] bArr = this.f21581a;
        if (bArr.length < i10) {
            bArr = new byte[i10];
        }
        y(i10, bArr);
    }

    public final void y(int i10, byte[] bArr) {
        this.f21581a = bArr;
        this.f21583c = i10;
        this.f21582b = 0;
    }

    public final void z(int i10) {
        a.b(i10 >= 0 && i10 <= this.f21581a.length);
        this.f21583c = i10;
    }
}
