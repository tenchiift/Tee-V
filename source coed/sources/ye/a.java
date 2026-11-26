package ye;

import cd.q0;
import com.ctc.wstx.cfg.InputConfigFlags;

/* JADX INFO: loaded from: classes.dex */
public final class a implements f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f37191a;

    @Override // ye.f
    public final int a(int i10, byte[] bArr, int i11) {
        int i12 = (i11 + i10) - 4;
        int i13 = i10;
        while (i13 <= i12) {
            byte b10 = bArr[i13 + 3];
            if ((b10 & 252) == 148) {
                q0.j(i13, bArr, ((q0.d(i13, bArr) + (-(((this.f37191a + i13) - i10) >>> 2))) & 67108863) | (-1811939328));
            } else if ((b10 & 159) == 144) {
                int iD = q0.d(i13, bArr);
                int i14 = ((iD >>> 29) & 3) | ((iD >>> 3) & 2097148);
                if (((i14 + InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID) & 1835008) == 0) {
                    int i15 = i14 + (-(((this.f37191a + i13) - i10) >>> 12));
                    q0.j(i13, bArr, (iD & (-1879048161)) | ((i15 & 3) << 29) | ((262140 & i15) << 3) | ((-(i15 & InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID)) & 14680064));
                }
            }
            i13 += 4;
        }
        int i16 = i13 - i10;
        this.f37191a += i16;
        return i16;
    }
}
