package d7;

import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public byte[] f21577a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f21578b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f21579c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f21580d;

    public w() {
        this.f21577a = j0.f21518f;
    }

    public w(byte[] bArr, int i10) {
        this.f21577a = bArr;
        this.f21580d = i10;
    }

    public final void a() {
        int i10;
        int i11 = this.f21578b;
        a.d(i11 >= 0 && (i11 < (i10 = this.f21580d) || (i11 == i10 && this.f21579c == 0)));
    }

    public final int b() {
        return ((this.f21580d - this.f21578b) * 8) - this.f21579c;
    }

    public final void c() {
        if (this.f21579c == 0) {
            return;
        }
        this.f21579c = 0;
        this.f21578b++;
        a();
    }

    public final int d() {
        a.d(this.f21579c == 0);
        return this.f21578b;
    }

    public final boolean e() {
        boolean z10 = (this.f21577a[this.f21578b] & (128 >> this.f21579c)) != 0;
        k();
        return z10;
    }

    public final int f(int i10) {
        int i11;
        if (i10 == 0) {
            return 0;
        }
        this.f21579c += i10;
        int i12 = 0;
        while (true) {
            i11 = this.f21579c;
            if (i11 <= 8) {
                break;
            }
            int i13 = i11 - 8;
            this.f21579c = i13;
            byte[] bArr = this.f21577a;
            int i14 = this.f21578b;
            this.f21578b = i14 + 1;
            i12 |= (bArr[i14] & 255) << i13;
        }
        byte[] bArr2 = this.f21577a;
        int i15 = this.f21578b;
        int i16 = ((-1) >>> (32 - i10)) & (i12 | ((bArr2[i15] & 255) >> (8 - i11)));
        if (i11 == 8) {
            this.f21579c = 0;
            this.f21578b = i15 + 1;
        }
        a();
        return i16;
    }

    public final void g(int i10, byte[] bArr) {
        int i11 = i10 >> 3;
        for (int i12 = 0; i12 < i11; i12++) {
            byte[] bArr2 = this.f21577a;
            int i13 = this.f21578b;
            int i14 = i13 + 1;
            this.f21578b = i14;
            byte b10 = bArr2[i13];
            int i15 = this.f21579c;
            byte b11 = (byte) (b10 << i15);
            bArr[i12] = b11;
            bArr[i12] = (byte) (((255 & bArr2[i14]) >> (8 - i15)) | b11);
        }
        int i16 = i10 & 7;
        if (i16 == 0) {
            return;
        }
        byte b12 = (byte) (bArr[i11] & (SnappyFramed.STREAM_IDENTIFIER_FLAG >> i16));
        bArr[i11] = b12;
        int i17 = this.f21579c;
        if (i17 + i16 > 8) {
            byte[] bArr3 = this.f21577a;
            int i18 = this.f21578b;
            this.f21578b = i18 + 1;
            bArr[i11] = (byte) (b12 | ((bArr3[i18] & 255) << i17));
            this.f21579c = i17 - 8;
        }
        int i19 = this.f21579c + i16;
        this.f21579c = i19;
        byte[] bArr4 = this.f21577a;
        int i20 = this.f21578b;
        bArr[i11] = (byte) (((byte) (((255 & bArr4[i20]) >> (8 - i19)) << (8 - i16))) | bArr[i11]);
        if (i19 == 8) {
            this.f21579c = 0;
            this.f21578b = i20 + 1;
        }
        a();
    }

    public final void h(int i10, byte[] bArr) {
        a.d(this.f21579c == 0);
        System.arraycopy(this.f21577a, this.f21578b, bArr, 0, i10);
        this.f21578b += i10;
        a();
    }

    public final void i(int i10, byte[] bArr) {
        this.f21577a = bArr;
        this.f21578b = 0;
        this.f21579c = 0;
        this.f21580d = i10;
    }

    public final void j(int i10) {
        int i11 = i10 / 8;
        this.f21578b = i11;
        this.f21579c = i10 - (i11 * 8);
        a();
    }

    public final void k() {
        int i10 = this.f21579c + 1;
        this.f21579c = i10;
        if (i10 == 8) {
            this.f21579c = 0;
            this.f21578b++;
        }
        a();
    }

    public final void l(int i10) {
        int i11 = i10 / 8;
        int i12 = this.f21578b + i11;
        this.f21578b = i12;
        int i13 = (i10 - (i11 * 8)) + this.f21579c;
        this.f21579c = i13;
        if (i13 > 7) {
            this.f21578b = i12 + 1;
            this.f21579c = i13 - 8;
        }
        a();
    }

    public final void m(int i10) {
        a.d(this.f21579c == 0);
        this.f21578b += i10;
        a();
    }
}
