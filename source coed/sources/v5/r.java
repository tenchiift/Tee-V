package v5;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f35292a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f35293b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f35294c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public byte[] f35295d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f35296e;

    public r(int i10) {
        this.f35292a = i10;
        byte[] bArr = new byte[131];
        this.f35295d = bArr;
        bArr[2] = 1;
    }

    public final void a(int i10, byte[] bArr, int i11) {
        if (this.f35293b) {
            int i12 = i11 - i10;
            byte[] bArr2 = this.f35295d;
            int length = bArr2.length;
            int i13 = this.f35296e;
            if (length < i13 + i12) {
                this.f35295d = Arrays.copyOf(bArr2, (i13 + i12) * 2);
            }
            System.arraycopy(bArr, i10, this.f35295d, this.f35296e, i12);
            this.f35296e += i12;
        }
    }

    public final boolean b(int i10) {
        if (!this.f35293b) {
            return false;
        }
        this.f35296e -= i10;
        this.f35293b = false;
        this.f35294c = true;
        return true;
    }

    public final void c() {
        this.f35293b = false;
        this.f35294c = false;
    }

    public final void d(int i10) {
        d7.a.d(!this.f35293b);
        boolean z10 = i10 == this.f35292a;
        this.f35293b = z10;
        if (z10) {
            this.f35296e = 3;
            this.f35294c = false;
        }
    }
}
