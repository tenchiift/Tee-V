package b5;

import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4518a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public byte[] f4519b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f4520c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f4521d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4522e;

    public l(byte[] bArr, int i10) {
        this.f4518a = 0;
        this.f4519b = bArr;
        this.f4522e = i10;
    }

    public l(byte[] bArr, int i10, int i11) {
        this.f4518a = 1;
        this.f4519b = bArr;
        this.f4521d = i10;
        this.f4520c = i11;
        this.f4522e = 0;
        a();
    }

    public final void a() {
        int i10;
        int i11;
        int i12;
        switch (this.f4518a) {
            case 0:
                int i13 = this.f4520c;
                a1.h.f(i13 >= 0 && (i10 = this.f4521d) >= 0 && i10 < 8 && (i13 < (i11 = this.f4522e) || (i13 == i11 && i10 == 0)));
                break;
            default:
                int i14 = this.f4521d;
                d7.a.d(i14 >= 0 && (i14 < (i12 = this.f4520c) || (i14 == i12 && this.f4522e == 0)));
                break;
        }
    }

    public int b() {
        return ((this.f4522e - this.f4520c) * 8) - this.f4521d;
    }

    public boolean c(int i10) {
        int i11 = this.f4521d;
        int i12 = i10 / 8;
        int i13 = i11 + i12;
        int i14 = (this.f4522e + i10) - (i12 * 8);
        if (i14 > 7) {
            i13++;
            i14 -= 8;
        }
        while (true) {
            i11++;
            if (i11 > i13 || i13 >= this.f4520c) {
                break;
            }
            if (j(i11)) {
                i13++;
                i11 += 2;
            }
        }
        int i15 = this.f4520c;
        if (i13 >= i15) {
            return i13 == i15 && i14 == 0;
        }
        return true;
    }

    public final boolean d() {
        switch (this.f4518a) {
            case 0:
                int i10 = this.f4520c;
                int i11 = this.f4521d;
                int i12 = 0;
                while (this.f4520c < this.f4522e && !e()) {
                    i12++;
                }
                boolean z10 = this.f4520c == this.f4522e;
                this.f4520c = i10;
                this.f4521d = i11;
                return !z10 && b() >= (i12 * 2) + 1;
            default:
                int i13 = this.f4521d;
                int i14 = this.f4522e;
                int i15 = 0;
                while (this.f4521d < this.f4520c && !e()) {
                    i15++;
                }
                boolean z11 = this.f4521d == this.f4520c;
                this.f4521d = i13;
                this.f4522e = i14;
                return !z11 && c((i15 * 2) + 1);
        }
    }

    public final boolean e() {
        switch (this.f4518a) {
            case 0:
                return f(1) == 1;
            default:
                boolean z10 = (this.f4519b[this.f4521d] & (128 >> this.f4522e)) != 0;
                k();
                return z10;
        }
    }

    public final int f(int i10) {
        int i11;
        int i12;
        int i13;
        switch (this.f4518a) {
            case 0:
                int i14 = 0;
                if (i10 != 0) {
                    int i15 = i10 / 8;
                    int i16 = 0;
                    while (i14 < i15) {
                        int i17 = this.f4521d;
                        if (i17 != 0) {
                            byte[] bArr = this.f4519b;
                            int i18 = this.f4520c;
                            i12 = ((bArr[i18 + 1] & 255) >>> (8 - i17)) | ((bArr[i18] & 255) << i17);
                        } else {
                            i12 = this.f4519b[this.f4520c];
                        }
                        i10 -= 8;
                        i16 |= (255 & i12) << i10;
                        this.f4520c++;
                        i14++;
                    }
                    if (i10 > 0) {
                        int i19 = this.f4521d + i10;
                        byte b10 = (byte) (SnappyFramed.STREAM_IDENTIFIER_FLAG >> (8 - i10));
                        if (i19 > 8) {
                            byte[] bArr2 = this.f4519b;
                            int i20 = this.f4520c;
                            i11 = (b10 & (((255 & bArr2[i20 + 1]) >> (16 - i19)) | ((bArr2[i20] & 255) << (i19 - 8)))) | i16;
                            this.f4520c = i20 + 1;
                        } else {
                            byte[] bArr3 = this.f4519b;
                            int i21 = this.f4520c;
                            i11 = (b10 & ((255 & bArr3[i21]) >> (8 - i19))) | i16;
                            if (i19 == 8) {
                                this.f4520c = i21 + 1;
                            }
                        }
                        this.f4521d = i19 % 8;
                        i14 = i11;
                    } else {
                        i14 = i16;
                    }
                    a();
                }
                return i14;
            default:
                this.f4522e += i10;
                int i22 = 0;
                while (true) {
                    i13 = this.f4522e;
                    int i23 = 2;
                    if (i13 <= 8) {
                        break;
                    }
                    int i24 = i13 - 8;
                    this.f4522e = i24;
                    byte[] bArr4 = this.f4519b;
                    int i25 = this.f4521d;
                    i22 |= (bArr4[i25] & 255) << i24;
                    if (!j(i25 + 1)) {
                        i23 = 1;
                    }
                    this.f4521d = i25 + i23;
                }
                byte[] bArr5 = this.f4519b;
                int i26 = this.f4521d;
                int i27 = ((-1) >>> (32 - i10)) & (i22 | ((bArr5[i26] & 255) >> (8 - i13)));
                if (i13 == 8) {
                    this.f4522e = 0;
                    this.f4521d = i26 + (j(i26 + 1) ? 2 : 1);
                }
                a();
                return i27;
        }
    }

    public final int g() {
        switch (this.f4518a) {
            case 0:
                int i10 = 0;
                while (!e()) {
                    i10++;
                }
                return ((1 << i10) - 1) + (i10 > 0 ? f(i10) : 0);
            default:
                int i11 = 0;
                while (!e()) {
                    i11++;
                }
                return ((1 << i11) - 1) + (i11 > 0 ? f(i11) : 0);
        }
    }

    public final int h() {
        int i10;
        int i11;
        switch (this.f4518a) {
            case 0:
                int iG = g();
                i10 = iG % 2 == 0 ? -1 : 1;
                i11 = (iG + 1) / 2;
                break;
            default:
                int iG2 = g();
                i10 = iG2 % 2 == 0 ? -1 : 1;
                i11 = (iG2 + 1) / 2;
                break;
        }
        return i11 * i10;
    }

    public void i(int i10) {
        int i11 = i10 / 8;
        this.f4520c = i11;
        this.f4521d = i10 - (i11 * 8);
        a();
    }

    public boolean j(int i10) {
        if (2 > i10 || i10 >= this.f4520c) {
            return false;
        }
        byte[] bArr = this.f4519b;
        return bArr[i10] == 3 && bArr[i10 + (-2)] == 0 && bArr[i10 - 1] == 0;
    }

    public void k() {
        int i10 = this.f4522e + 1;
        this.f4522e = i10;
        if (i10 == 8) {
            this.f4522e = 0;
            int i11 = this.f4521d;
            this.f4521d = i11 + (j(i11 + 1) ? 2 : 1);
        }
        a();
    }

    public final void l(int i10) {
        switch (this.f4518a) {
            case 0:
                int i11 = (i10 / 8) + this.f4520c;
                this.f4520c = i11;
                int i12 = (i10 % 8) + this.f4521d;
                this.f4521d = i12;
                if (i12 > 7) {
                    this.f4520c = i11 + 1;
                    this.f4521d = i12 - 8;
                }
                a();
                break;
            default:
                int i13 = this.f4521d;
                int i14 = i10 / 8;
                int i15 = i13 + i14;
                this.f4521d = i15;
                int i16 = (i10 - (i14 * 8)) + this.f4522e;
                this.f4522e = i16;
                if (i16 > 7) {
                    this.f4521d = i15 + 1;
                    this.f4522e = i16 - 8;
                }
                while (true) {
                    i13++;
                    if (i13 > this.f4521d) {
                        a();
                        break;
                    } else if (j(i13)) {
                        this.f4521d++;
                        i13 += 2;
                    }
                }
                break;
        }
    }
}
