package c4;

import cd.q0;

/* JADX INFO: loaded from: classes.dex */
public final class c implements ye.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f4748a;

    @Override // ye.f
    public int a(int i10, byte[] bArr, int i11) {
        int i12 = (i11 + i10) - 4;
        int i13 = i10;
        while (i13 <= i12) {
            if ((bArr[i13] & 252) == 72 && (bArr[i13 + 3] & 3) == 1) {
                q0.i(i13, bArr, ((q0.c(i13, bArr) + (-((this.f4748a + i13) - i10))) & 67108860) | 1207959553);
            }
            i13 += 4;
        }
        int i14 = i13 - i10;
        this.f4748a += i14;
        return i14;
    }
}
