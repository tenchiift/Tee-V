package n4;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f28737a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f28738b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f28739c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public byte[] f28740d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f28741e;

    public k(int i10) {
        this.f28737a = i10;
        byte[] bArr = new byte[131];
        this.f28740d = bArr;
        bArr[2] = 1;
    }

    public final void a(int i10, byte[] bArr, int i11) {
        if (this.f28738b) {
            int i12 = i11 - i10;
            byte[] bArr2 = this.f28740d;
            int length = bArr2.length;
            int i13 = this.f28741e;
            if (length < i13 + i12) {
                this.f28740d = Arrays.copyOf(bArr2, (i13 + i12) * 2);
            }
            System.arraycopy(bArr, i10, this.f28740d, this.f28741e, i12);
            this.f28741e += i12;
        }
    }

    public final boolean b(int i10) {
        if (!this.f28738b) {
            return false;
        }
        this.f28741e -= i10;
        this.f28738b = false;
        this.f28739c = true;
        return true;
    }

    public final void c() {
        this.f28738b = false;
        this.f28739c = false;
    }

    public final void d(int i10) {
        a1.h.f(!this.f28738b);
        boolean z10 = i10 == this.f28737a;
        this.f28738b = z10;
        if (z10) {
            this.f28741e = 3;
            this.f28739c = false;
        }
    }
}
