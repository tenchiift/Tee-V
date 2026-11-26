package zb;

import java.util.Arrays;

/* JADX INFO: loaded from: classes3.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int[] f37429a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f37430b;

    public final void a(int i10, int i11) {
        for (int i12 = 0; i12 < i11; i12++) {
            boolean z10 = true;
            if (((i10 >>> ((i11 - i12) - 1)) & 1) != 1) {
                z10 = false;
            }
            b(z10);
        }
    }

    public final void b(boolean z10) {
        int i10 = this.f37430b;
        int[] iArr = this.f37429a;
        if (i10 == iArr.length * 8) {
            this.f37429a = Arrays.copyOf(iArr, iArr.length + 32);
        }
        if (z10) {
            int[] iArr2 = this.f37429a;
            int i11 = this.f37430b;
            iArr2[i11 / 8] = (128 >>> (i11 % 8)) | iArr2[i11 / 8];
        }
        this.f37430b++;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        int i10 = this.f37430b;
        for (int i11 = 0; i11 < i10; i11++) {
            sb2.append(((this.f37429a[i11 / 8] >>> (7 - (i11 % 8))) & 1) == 1 ? '1' : '0');
        }
        return sb2.toString();
    }
}
