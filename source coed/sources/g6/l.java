package g6;

import c5.m1;
import com.google.android.exoplayer2.source.TrackGroupArray;
import d7.j0;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class l implements o, o.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final q.a f23226a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f23227b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c7.m f23228c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public q f23229d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public o f23230e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public o.a f23231f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f23232g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f23233h = -9223372036854775807L;

    public l(q.a aVar, c7.m mVar, long j) {
        this.f23226a = aVar;
        this.f23228c = mVar;
        this.f23227b = j;
    }

    @Override // g6.b0.a
    public final void a(b0 b0Var) {
        o.a aVar = this.f23231f;
        int i10 = j0.f21513a;
        aVar.a(this);
    }

    public final void b(q.a aVar) {
        long j = this.f23233h;
        if (j == -9223372036854775807L) {
            j = this.f23227b;
        }
        q qVar = this.f23229d;
        qVar.getClass();
        o oVarN = qVar.n(aVar, this.f23228c, j);
        this.f23230e = oVarN;
        if (this.f23231f != null) {
            oVarN.h(this, j);
        }
    }

    @Override // g6.o
    public final long c(long j) {
        o oVar = this.f23230e;
        int i10 = j0.f21513a;
        return oVar.c(j);
    }

    @Override // g6.o.a
    public final void e(o oVar) {
        o.a aVar = this.f23231f;
        int i10 = j0.f21513a;
        aVar.e(this);
    }

    @Override // g6.o
    public final long f(long j, m1 m1Var) {
        o oVar = this.f23230e;
        int i10 = j0.f21513a;
        return oVar.f(j, m1Var);
    }

    @Override // g6.b0
    public final long g() {
        o oVar = this.f23230e;
        int i10 = j0.f21513a;
        return oVar.g();
    }

    @Override // g6.o
    public final void h(o.a aVar, long j) {
        this.f23231f = aVar;
        o oVar = this.f23230e;
        if (oVar != null) {
            long j10 = this.f23233h;
            if (j10 == -9223372036854775807L) {
                j10 = this.f23227b;
            }
            oVar.h(this, j10);
        }
    }

    @Override // g6.b0
    public final long i() {
        o oVar = this.f23230e;
        int i10 = j0.f21513a;
        return oVar.i();
    }

    @Override // g6.b0
    public final boolean isLoading() {
        o oVar = this.f23230e;
        return oVar != null && oVar.isLoading();
    }

    @Override // g6.o
    public final long k() {
        o oVar = this.f23230e;
        int i10 = j0.f21513a;
        return oVar.k();
    }

    @Override // g6.o
    public final long l(com.google.android.exoplayer2.trackselection.b[] bVarArr, boolean[] zArr, a0[] a0VarArr, boolean[] zArr2, long j) {
        long j10;
        long j11 = this.f23233h;
        if (j11 == -9223372036854775807L || j != this.f23227b) {
            j10 = j;
        } else {
            this.f23233h = -9223372036854775807L;
            j10 = j11;
        }
        o oVar = this.f23230e;
        int i10 = j0.f21513a;
        return oVar.l(bVarArr, zArr, a0VarArr, zArr2, j10);
    }

    @Override // g6.o
    public final void n() throws IOException {
        try {
            o oVar = this.f23230e;
            if (oVar != null) {
                oVar.n();
                return;
            }
            q qVar = this.f23229d;
            if (qVar != null) {
                qVar.k();
            }
        } catch (IOException e10) {
            throw e10;
        }
    }

    @Override // g6.b0
    public final boolean o(long j) {
        o oVar = this.f23230e;
        return oVar != null && oVar.o(j);
    }

    @Override // g6.o
    public final TrackGroupArray q() {
        o oVar = this.f23230e;
        int i10 = j0.f21513a;
        return oVar.q();
    }

    @Override // g6.o
    public final void s(long j, boolean z10) {
        o oVar = this.f23230e;
        int i10 = j0.f21513a;
        oVar.s(j, z10);
    }

    @Override // g6.b0
    public final void t(long j) {
        o oVar = this.f23230e;
        int i10 = j0.f21513a;
        oVar.t(j);
    }
}
