package xe;

import java.io.IOException;
import k7.c;
import qe.f;

/* JADX INFO: loaded from: classes.dex */
public final class a extends c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f36840a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f36841b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final byte[] f36842c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f36843d;

    public a(qe.a aVar) {
        byte[] bArrA = aVar.a(65531);
        this.f36842c = bArrA;
        this.f36843d = bArrA.length;
    }

    public final int s(short[] sArr, int i10) throws IOException {
        u();
        short s10 = sArr[i10];
        int i11 = (this.f36840a >>> 11) * s10;
        if (Integer.compare(this.f36841b ^ Integer.MIN_VALUE, Integer.MIN_VALUE ^ i11) < 0) {
            this.f36840a = i11;
            sArr[i10] = (short) (s10 + ((2048 - s10) >>> 5));
            return 0;
        }
        this.f36840a -= i11;
        this.f36841b -= i11;
        sArr[i10] = (short) (s10 - (s10 >>> 5));
        return 1;
    }

    public final int t(short[] sArr) throws IOException {
        int iS = 1;
        do {
            iS = s(sArr, iS) | (iS << 1);
        } while (iS < sArr.length);
        return iS - sArr.length;
    }

    public final void u() throws IOException {
        int i10 = this.f36840a;
        if (((-16777216) & i10) == 0) {
            try {
                int i11 = this.f36841b << 8;
                byte[] bArr = this.f36842c;
                int i12 = this.f36843d;
                this.f36843d = i12 + 1;
                this.f36841b = i11 | (bArr[i12] & 255);
                this.f36840a = i10 << 8;
            } catch (ArrayIndexOutOfBoundsException unused) {
                throw new f();
            }
        }
    }
}
