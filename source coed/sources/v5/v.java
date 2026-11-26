package v5;

import d7.g0;
import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final class v {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f35315c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f35316d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f35317e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final g0 f35313a = new g0(0);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f35318f = -9223372036854775807L;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f35319g = -9223372036854775807L;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f35320h = -9223372036854775807L;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d7.x f35314b = new d7.x();

    public static int b(int i10, byte[] bArr) {
        return (bArr[i10 + 3] & 255) | ((bArr[i10] & 255) << 24) | ((bArr[i10 + 1] & 255) << 16) | ((bArr[i10 + 2] & 255) << 8);
    }

    public static long c(d7.x xVar) {
        int i10 = xVar.f21582b;
        if (xVar.a() < 9) {
            return -9223372036854775807L;
        }
        byte[] bArr = new byte[9];
        xVar.c(0, bArr, 9);
        xVar.A(i10);
        byte b10 = bArr[0];
        if ((b10 & 196) == 68) {
            byte b11 = bArr[2];
            if ((b11 & 4) == 4) {
                byte b12 = bArr[4];
                if ((b12 & 4) == 4 && (bArr[5] & 1) == 1 && (bArr[8] & 3) == 3) {
                    long j = b10;
                    long j10 = b11;
                    return ((j10 & 3) << 13) | ((j & 3) << 28) | (((56 & j) >> 3) << 30) | ((((long) bArr[1]) & 255) << 20) | (((j10 & 248) >> 3) << 15) | ((((long) bArr[3]) & 255) << 5) | ((((long) b12) & 248) >> 3);
                }
            }
        }
        return -9223372036854775807L;
    }

    public final void a(l5.i iVar) {
        byte[] bArr = j0.f21518f;
        d7.x xVar = this.f35314b;
        xVar.getClass();
        xVar.y(bArr.length, bArr);
        this.f35315c = true;
        iVar.d();
    }
}
