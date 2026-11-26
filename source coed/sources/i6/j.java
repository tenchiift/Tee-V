package i6;

import c7.b0;
import com.google.android.exoplayer2.Format;
import d7.j0;
import g6.z;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class j extends a {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f24401o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final long f24402p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final f f24403q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public long f24404r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public volatile boolean f24405s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f24406t;

    public j(c7.i iVar, c7.l lVar, Format format, int i10, Object obj, long j, long j10, long j11, long j12, long j13, int i11, long j14, f fVar) {
        super(iVar, lVar, format, i10, obj, j, j10, j11, j12, j13);
        this.f24401o = i11;
        this.f24402p = j14;
        this.f24403q = fVar;
    }

    @Override // c7.x.d
    public final void a() throws IOException {
        if (this.f24404r == 0) {
            c cVar = this.f24342m;
            d7.a.e(cVar);
            long j = this.f24402p;
            for (z zVar : cVar.f24348b) {
                if (zVar.G != j) {
                    zVar.G = j;
                    zVar.A = true;
                }
            }
            f fVar = this.f24403q;
            long j10 = this.f24340k;
            long j11 = j10 == -9223372036854775807L ? -9223372036854775807L : j10 - this.f24402p;
            long j12 = this.f24341l;
            ((d) fVar).c(cVar, j11, j12 != -9223372036854775807L ? j12 - this.f24402p : -9223372036854775807L);
        }
        try {
            c7.l lVarB = this.f24365b.b(this.f24404r);
            b0 b0Var = this.f24372i;
            l5.e eVar = new l5.e(b0Var, lVarB.f5418e, b0Var.m(lVarB));
            while (!this.f24405s) {
                try {
                    int i10 = ((d) this.f24403q).f24349a.i(eVar, d.j);
                    d7.a.d(i10 != 1);
                    if (!(i10 == 0)) {
                        break;
                    }
                } catch (Throwable th2) {
                    this.f24404r = eVar.f27330d - this.f24365b.f5418e;
                    throw th2;
                }
            }
            this.f24404r = eVar.f27330d - this.f24365b.f5418e;
            j0.h(this.f24372i);
            this.f24406t = !this.f24405s;
        } catch (Throwable th3) {
            j0.h(this.f24372i);
            throw th3;
        }
    }

    @Override // c7.x.d
    public final void b() {
        this.f24405s = true;
    }

    @Override // i6.m
    public final long c() {
        return this.j + ((long) this.f24401o);
    }

    @Override // i6.m
    public final boolean d() {
        return this.f24406t;
    }
}
