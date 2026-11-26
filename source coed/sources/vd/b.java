package vd;

/* JADX INFO: loaded from: classes3.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final e.a f35379a = new e.a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f35380b = -1234567890;

    public static final boolean a(byte[] bArr, int i10, byte[] bArr2, int i11, int i12) {
        for (int i13 = 0; i13 < i12; i13++) {
            if (bArr[i13 + i10] != bArr2[i13 + i11]) {
                return false;
            }
        }
        return true;
    }

    public static final void b(long j, long j10, long j11) {
        if ((j10 | j11) < 0 || j10 > j || j - j10 < j11) {
            StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("size=", j, " offset=");
            sbD.append(j10);
            sbD.append(" byteCount=");
            sbD.append(j11);
            throw new ArrayIndexOutOfBoundsException(sbD.toString());
        }
    }

    public static final String c(byte b10) {
        char[] cArr = wd.b.f36282a;
        return new String(new char[]{cArr[(b10 >> 4) & 15], cArr[b10 & 15]});
    }

    public static final String d(int i10) {
        if (i10 == 0) {
            return "0";
        }
        char[] cArr = wd.b.f36282a;
        int i11 = 0;
        char[] cArr2 = {cArr[(i10 >> 28) & 15], cArr[(i10 >> 24) & 15], cArr[(i10 >> 20) & 15], cArr[(i10 >> 16) & 15], cArr[(i10 >> 12) & 15], cArr[(i10 >> 8) & 15], cArr[(i10 >> 4) & 15], cArr[i10 & 15]};
        while (i11 < 8 && cArr2[i11] == '0') {
            i11++;
        }
        return xc.l.p(cArr2, i11, 8);
    }
}
