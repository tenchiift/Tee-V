package ye;

import cd.q0;

/* JADX INFO: loaded from: classes.dex */
public final class e implements f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f37196a;

    @Override // ye.f
    public final int a(int i10, byte[] bArr, int i11) {
        int i12 = (i11 + i10) - 4;
        int i13 = i10;
        while (i13 <= i12) {
            byte b10 = bArr[i13];
            if ((b10 == 64 && (bArr[i13 + 1] & 192) == 0) || (b10 == 127 && (bArr[i13 + 1] & 192) == 192)) {
                q0.i(i13, bArr, ((((q0.c(i13, bArr) + (-(((this.f37196a + i13) - i10) >>> 2))) << 9) >> 9) & 1073741823) | 1073741824);
            }
            i13 += 4;
        }
        int i14 = i13 - i10;
        this.f37196a += i14;
        return i14;
    }
}
