package c7;

import d7.j0;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class m {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f5434e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f5435f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f5430a = true;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f5431b = 65536;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f5436g = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public a[] f5437h = new a[100];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final byte[] f5432c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final a[] f5433d = new a[1];

    public final synchronized void a(a[] aVarArr) {
        try {
            int i10 = this.f5436g;
            int length = aVarArr.length + i10;
            a[] aVarArr2 = this.f5437h;
            if (length >= aVarArr2.length) {
                this.f5437h = (a[]) Arrays.copyOf(aVarArr2, Math.max(aVarArr2.length * 2, i10 + aVarArr.length));
            }
            for (a aVar : aVarArr) {
                a[] aVarArr3 = this.f5437h;
                int i11 = this.f5436g;
                this.f5436g = i11 + 1;
                aVarArr3[i11] = aVar;
            }
            this.f5435f -= aVarArr.length;
            notifyAll();
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public final synchronized void b(int i10) {
        boolean z10 = i10 < this.f5434e;
        this.f5434e = i10;
        if (z10) {
            c();
        }
    }

    public final synchronized void c() {
        try {
            int i10 = 0;
            int iMax = Math.max(0, j0.g(this.f5434e, this.f5431b) - this.f5435f);
            int i11 = this.f5436g;
            if (iMax >= i11) {
                return;
            }
            if (this.f5432c != null) {
                int i12 = i11 - 1;
                while (i10 <= i12) {
                    a aVar = this.f5437h[i10];
                    aVar.getClass();
                    if (aVar.f5361a == this.f5432c) {
                        i10++;
                    } else {
                        a aVar2 = this.f5437h[i12];
                        aVar2.getClass();
                        if (aVar2.f5361a != this.f5432c) {
                            i12--;
                        } else {
                            a[] aVarArr = this.f5437h;
                            aVarArr[i10] = aVar2;
                            aVarArr[i12] = aVar;
                            i12--;
                            i10++;
                        }
                    }
                }
                iMax = Math.max(iMax, i10);
                if (iMax >= this.f5436g) {
                    return;
                }
            }
            Arrays.fill(this.f5437h, iMax, this.f5436g, (Object) null);
            this.f5436g = iMax;
        } catch (Throwable th2) {
            throw th2;
        }
    }
}
