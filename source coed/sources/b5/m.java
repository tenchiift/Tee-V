package b5;

import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public byte[] f4523a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f4524b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f4525c;

    public m(int i10) {
        byte[] bArr = new byte[i10];
        this.f4523a = bArr;
        this.f4525c = bArr.length;
    }

    public m(byte[] bArr) {
        this.f4523a = bArr;
        this.f4525c = bArr.length;
    }

    public m(byte[] bArr, int i10) {
        this.f4523a = bArr;
        this.f4525c = i10;
    }

    public final int a() {
        return this.f4525c - this.f4524b;
    }

    public final int b() {
        byte[] bArr = this.f4523a;
        if (bArr == null) {
            return 0;
        }
        return bArr.length;
    }

    public final void c(int i10, byte[] bArr, int i11) {
        System.arraycopy(this.f4523a, this.f4524b, bArr, i10, i11);
        this.f4524b += i11;
    }

    public final void d(l lVar, int i10) {
        c(0, lVar.f4519b, i10);
        lVar.i(0);
    }

    public final int e() {
        byte[] bArr = this.f4523a;
        int i10 = this.f4524b;
        int i11 = i10 + 1;
        this.f4524b = i11;
        int i12 = (bArr[i10] & 255) << 24;
        int i13 = i10 + 2;
        this.f4524b = i13;
        int i14 = ((bArr[i11] & 255) << 16) | i12;
        int i15 = i10 + 3;
        this.f4524b = i15;
        int i16 = i14 | ((bArr[i13] & 255) << 8);
        this.f4524b = i10 + 4;
        return (bArr[i15] & 255) | i16;
    }

    /* JADX WARN: Code duplicated, block: B:30:0x005e  */
    /* JADX WARN: Code duplicated, block: B:32:0x0064  */
    public final String f() {
        int i10;
        byte b10;
        if (a() == 0) {
            return null;
        }
        int i11 = this.f4524b;
        while (i11 < this.f4525c && (b10 = this.f4523a[i11]) != 10 && b10 != 13) {
            i11++;
        }
        int i12 = this.f4524b;
        if (i11 - i12 >= 3) {
            byte[] bArr = this.f4523a;
            if (bArr[i12] == -17 && bArr[i12 + 1] == -69 && bArr[i12 + 2] == -65) {
                this.f4524b = i12 + 3;
            }
        }
        byte[] bArr2 = this.f4523a;
        int i13 = this.f4524b;
        String str = new String(bArr2, i13, i11 - i13);
        this.f4524b = i11;
        int i14 = this.f4525c;
        if (i11 != i14) {
            byte[] bArr3 = this.f4523a;
            if (bArr3[i11] == 13) {
                int i15 = i11 + 1;
                this.f4524b = i15;
                if (i15 != i14) {
                    i10 = this.f4524b;
                    if (bArr3[i10] == 10) {
                        this.f4524b = i10 + 1;
                    }
                }
            } else {
                i10 = this.f4524b;
                if (bArr3[i10] == 10) {
                    this.f4524b = i10 + 1;
                }
            }
        }
        return str;
    }

    public final int g() {
        byte[] bArr = this.f4523a;
        int i10 = this.f4524b;
        int i11 = i10 + 1;
        this.f4524b = i11;
        int i12 = bArr[i10] & 255;
        int i13 = i10 + 2;
        this.f4524b = i13;
        int i14 = ((bArr[i11] & 255) << 8) | i12;
        int i15 = i10 + 3;
        this.f4524b = i15;
        int i16 = i14 | ((bArr[i13] & 255) << 16);
        this.f4524b = i10 + 4;
        return ((bArr[i15] & 255) << 24) | i16;
    }

    public final long h() {
        byte[] bArr = this.f4523a;
        int i10 = this.f4524b;
        int i11 = i10 + 1;
        this.f4524b = i11;
        long j = ((long) bArr[i10]) & 255;
        int i12 = i10 + 2;
        this.f4524b = i12;
        long j10 = j | ((((long) bArr[i11]) & 255) << 8);
        int i13 = i10 + 3;
        this.f4524b = i13;
        long j11 = j10 | ((((long) bArr[i12]) & 255) << 16);
        this.f4524b = i10 + 4;
        return ((((long) bArr[i13]) & 255) << 24) | j11;
    }

    public final int i() {
        byte[] bArr = this.f4523a;
        int i10 = this.f4524b;
        int i11 = i10 + 1;
        this.f4524b = i11;
        int i12 = bArr[i10] & 255;
        this.f4524b = i10 + 2;
        return ((bArr[i11] & 255) << 8) | i12;
    }

    public final long j() {
        byte[] bArr = this.f4523a;
        int i10 = this.f4524b;
        int i11 = i10 + 1;
        this.f4524b = i11;
        long j = (((long) bArr[i10]) & 255) << 56;
        int i12 = i10 + 2;
        this.f4524b = i12;
        long j10 = j | ((((long) bArr[i11]) & 255) << 48);
        int i13 = i10 + 3;
        this.f4524b = i13;
        long j11 = j10 | ((((long) bArr[i12]) & 255) << 40);
        int i14 = i10 + 4;
        this.f4524b = i14;
        long j12 = j11 | ((((long) bArr[i13]) & 255) << 32);
        int i15 = i10 + 5;
        this.f4524b = i15;
        long j13 = j12 | ((((long) bArr[i14]) & 255) << 24);
        int i16 = i10 + 6;
        this.f4524b = i16;
        long j14 = j13 | ((((long) bArr[i15]) & 255) << 16);
        int i17 = i10 + 7;
        this.f4524b = i17;
        long j15 = j14 | ((((long) bArr[i16]) & 255) << 8);
        this.f4524b = i10 + 8;
        return (((long) bArr[i17]) & 255) | j15;
    }

    public final String k(int i10) {
        return l(i10, Charset.defaultCharset());
    }

    public final String l(int i10, Charset charset) {
        String str = new String(this.f4523a, this.f4524b, i10, charset);
        this.f4524b += i10;
        return str;
    }

    public final int m() {
        return (n() << 21) | (n() << 14) | (n() << 7) | n();
    }

    public final int n() {
        byte[] bArr = this.f4523a;
        int i10 = this.f4524b;
        this.f4524b = i10 + 1;
        return bArr[i10] & 255;
    }

    public final long o() {
        byte[] bArr = this.f4523a;
        int i10 = this.f4524b;
        int i11 = i10 + 1;
        this.f4524b = i11;
        long j = (((long) bArr[i10]) & 255) << 24;
        int i12 = i10 + 2;
        this.f4524b = i12;
        long j10 = j | ((((long) bArr[i11]) & 255) << 16);
        int i13 = i10 + 3;
        this.f4524b = i13;
        long j11 = j10 | ((((long) bArr[i12]) & 255) << 8);
        this.f4524b = i10 + 4;
        return (((long) bArr[i13]) & 255) | j11;
    }

    public final int p() {
        byte[] bArr = this.f4523a;
        int i10 = this.f4524b;
        int i11 = i10 + 1;
        this.f4524b = i11;
        int i12 = (bArr[i10] & 255) << 16;
        int i13 = i10 + 2;
        this.f4524b = i13;
        int i14 = ((bArr[i11] & 255) << 8) | i12;
        this.f4524b = i10 + 3;
        return (bArr[i13] & 255) | i14;
    }

    public final int q() {
        int iE = e();
        if (iE >= 0) {
            return iE;
        }
        throw new IllegalStateException(androidx.appcompat.view.menu.r.f(iE, "Top bit not zero: "));
    }

    public final long r() {
        long j = j();
        if (j >= 0) {
            return j;
        }
        throw new IllegalStateException(androidx.appcompat.view.menu.r.g(j, "Top bit not zero: "));
    }

    public final int s() {
        byte[] bArr = this.f4523a;
        int i10 = this.f4524b;
        int i11 = i10 + 1;
        this.f4524b = i11;
        int i12 = (bArr[i10] & 255) << 8;
        this.f4524b = i10 + 2;
        return (bArr[i11] & 255) | i12;
    }

    public final void t() {
        this.f4524b = 0;
        this.f4525c = 0;
    }

    public final void u(int i10, byte[] bArr) {
        this.f4523a = bArr;
        this.f4525c = i10;
        this.f4524b = 0;
    }

    public final void v(int i10) {
        a1.h.d(i10 >= 0 && i10 <= this.f4523a.length);
        this.f4525c = i10;
    }

    public final void w(int i10) {
        a1.h.d(i10 >= 0 && i10 <= this.f4525c);
        this.f4524b = i10;
    }

    public final void x(int i10) {
        w(this.f4524b + i10);
    }
}
