package a5;

import java.util.Arrays;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f353a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f354b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f355c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Object f356d;

    public h() {
        this.f353a = 65536;
        this.f355c = 0;
        this.f356d = new a[100];
    }

    public h(byte[] bArr) {
        this.f356d = bArr;
        this.f353a = bArr.length;
    }

    public synchronized int a() {
        return this.f354b * this.f353a;
    }

    public boolean b() {
        boolean z10 = (((((byte[]) this.f356d)[this.f354b] & 255) >> this.f355c) & 1) == 1;
        e(1);
        return z10;
    }

    public int c(int i10) {
        int i11 = this.f354b;
        int iMin = Math.min(i10, 8 - this.f355c);
        byte[] bArr = (byte[]) this.f356d;
        int i12 = i11 + 1;
        int i13 = ((bArr[i11] & 255) >> this.f355c) & (SnappyFramed.STREAM_IDENTIFIER_FLAG >> (8 - iMin));
        while (iMin < i10) {
            i13 |= (bArr[i12] & 255) << iMin;
            iMin += 8;
            i12++;
        }
        int i14 = i13 & ((-1) >>> (32 - i10));
        e(i10);
        return i14;
    }

    public synchronized void d(a aVar) {
        try {
            byte[] bArr = aVar.f327a;
            a1.h.d(bArr == null || bArr.length == this.f353a);
            this.f354b--;
            int i10 = this.f355c;
            a[] aVarArr = (a[]) this.f356d;
            if (i10 == aVarArr.length) {
                this.f356d = (a[]) Arrays.copyOf(aVarArr, aVarArr.length * 2);
            }
            a[] aVarArr2 = (a[]) this.f356d;
            int i11 = this.f355c;
            this.f355c = i11 + 1;
            aVarArr2[i11] = aVar;
            notifyAll();
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public void e(int i10) {
        int i11;
        int i12 = i10 / 8;
        int i13 = this.f354b + i12;
        this.f354b = i13;
        int i14 = (i10 - (i12 * 8)) + this.f355c;
        this.f355c = i14;
        boolean z10 = true;
        if (i14 > 7) {
            this.f354b = i13 + 1;
            this.f355c = i14 - 8;
        }
        int i15 = this.f354b;
        if (i15 < 0 || (i15 >= (i11 = this.f353a) && (i15 != i11 || this.f355c != 0))) {
            z10 = false;
        }
        d7.a.d(z10);
    }

    public synchronized void f(int i10) {
        int i11 = this.f353a;
        int i12 = b5.r.f4539a;
        int iMax = Math.max(0, (((i10 + i11) - 1) / i11) - this.f354b);
        int i13 = this.f355c;
        if (iMax >= i13) {
            return;
        }
        Arrays.fill((a[]) this.f356d, iMax, i13, (Object) null);
        this.f355c = iMax;
    }
}
