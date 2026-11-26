package n6;

import android.os.SystemClock;
import d7.x;
import java.io.IOException;
import l5.t;
import l5.u;

/* JADX INFO: loaded from: classes.dex */
public final class b implements l5.h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final o6.d f28835a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x f28836b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final x f28837c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f28838d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f28839e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final e f28840f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public l5.j f28841g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f28842h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public volatile long f28843i;
    public volatile int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f28844k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f28845l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f28846m;

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:4:0x0014  */
    public b(f fVar, int i10) {
        o6.d aVar;
        o6.d dVar;
        this.f28838d = i10;
        String str = fVar.f28868c.f9425l;
        str.getClass();
        switch (str) {
            case "audio/mp4a-latm":
                aVar = new o6.a(fVar);
                dVar = aVar;
                break;
            case "audio/ac3":
                aVar = new o6.b(fVar);
                dVar = aVar;
                break;
            case "video/avc":
                aVar = new o6.c(fVar);
                dVar = aVar;
                break;
            default:
                dVar = null;
                break;
        }
        dVar.getClass();
        this.f28835a = dVar;
        this.f28836b = new x(65507);
        this.f28837c = new x();
        this.f28839e = new Object();
        this.f28840f = new e();
        this.f28843i = -9223372036854775807L;
        this.j = -1;
        this.f28845l = -9223372036854775807L;
        this.f28846m = -9223372036854775807L;
    }

    @Override // l5.h
    public final void b(long j, long j10) {
        synchronized (this.f28839e) {
            this.f28845l = j;
            this.f28846m = j10;
        }
    }

    @Override // l5.h
    public final void e(l5.j jVar) {
        this.f28835a.a(jVar, this.f28838d);
        jVar.e();
        jVar.a(new u.b(-9223372036854775807L));
        this.f28841g = jVar;
    }

    @Override // l5.h
    public final boolean f(l5.i iVar) {
        throw new UnsupportedOperationException("RTP packets are transmitted in a packet stream do not support sniffing.");
    }

    @Override // l5.h
    public final int i(l5.i iVar, t tVar) throws IOException {
        this.f28841g.getClass();
        int i10 = iVar.read(this.f28836b.f21581a, 0, 65507);
        if (i10 == -1) {
            return -1;
        }
        if (i10 != 0) {
            this.f28836b.A(0);
            this.f28836b.z(i10);
            x xVar = this.f28836b;
            byte[] bArr = c.f28847g;
            c cVar = null;
            if (xVar.a() >= 12) {
                int iQ = xVar.q();
                byte b10 = (byte) (iQ >> 6);
                byte b11 = (byte) (iQ & 15);
                if (b10 == 2) {
                    int iQ2 = xVar.q();
                    boolean z10 = ((iQ2 >> 7) & 1) == 1;
                    byte b12 = (byte) (iQ2 & 127);
                    int iV = xVar.v();
                    long jR = xVar.r();
                    int iD = xVar.d();
                    if (b11 > 0) {
                        byte[] bArr2 = new byte[b11 * 4];
                        for (int i11 = 0; i11 < b11; i11++) {
                            xVar.c(i11 * 4, bArr2, 4);
                        }
                    }
                    byte[] bArr3 = new byte[xVar.a()];
                    xVar.c(0, bArr3, xVar.a());
                    c.a aVar = new c.a();
                    aVar.f28859f = bArr;
                    aVar.f28854a = z10;
                    aVar.f28855b = b12;
                    d7.a.b(iV >= 0 && iV <= 65535);
                    aVar.f28856c = 65535 & iV;
                    aVar.f28857d = jR;
                    aVar.f28858e = iD;
                    aVar.f28859f = bArr3;
                    cVar = new c(aVar);
                }
            }
            if (cVar != null) {
                long jElapsedRealtime = SystemClock.elapsedRealtime();
                long j = jElapsedRealtime - 30;
                this.f28840f.c(cVar, jElapsedRealtime);
                c cVarD = this.f28840f.d(j);
                if (cVarD != null) {
                    if (!this.f28842h) {
                        if (this.f28843i == -9223372036854775807L) {
                            this.f28843i = cVarD.f28851d;
                        }
                        if (this.j == -1) {
                            this.j = cVarD.f28850c;
                        }
                        this.f28835a.d(this.f28843i);
                        this.f28842h = true;
                    }
                    synchronized (this.f28839e) {
                        try {
                            if (!this.f28844k) {
                                do {
                                    x xVar2 = this.f28837c;
                                    byte[] bArr4 = cVarD.f28853f;
                                    xVar2.getClass();
                                    xVar2.y(bArr4.length, bArr4);
                                    this.f28835a.c(this.f28837c, cVarD.f28851d, cVarD.f28850c, cVarD.f28848a);
                                    cVarD = this.f28840f.d(j);
                                } while (cVarD != null);
                            } else if (this.f28845l != -9223372036854775807L && this.f28846m != -9223372036854775807L) {
                                this.f28840f.e();
                                this.f28835a.b(this.f28845l, this.f28846m);
                                this.f28844k = false;
                                this.f28845l = -9223372036854775807L;
                                this.f28846m = -9223372036854775807L;
                            }
                        } catch (Throwable th2) {
                            throw th2;
                        }
                    }
                    return 0;
                }
            }
        }
        return 0;
    }

    @Override // l5.h
    public final void release() {
    }
}
