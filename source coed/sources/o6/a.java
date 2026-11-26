package o6;

import d7.j0;
import d7.w;
import d7.x;
import l5.j;
import n6.f;

/* JADX INFO: loaded from: classes.dex */
public final class a implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final f f29644a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final w f29645b = new w();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f29646c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f29647d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f29648e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f29649f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f29650g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public l5.w f29651h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f29652i;

    public a(f fVar) {
        this.f29644a = fVar;
        this.f29646c = fVar.f28867b;
        String str = fVar.f28869d.get("mode");
        str.getClass();
        if (cd.f.j(str, "AAC-hbr")) {
            this.f29647d = 13;
            this.f29648e = 3;
        } else {
            if (!cd.f.j(str, "AAC-lbr")) {
                throw new UnsupportedOperationException("AAC mode not supported");
            }
            this.f29647d = 6;
            this.f29648e = 2;
        }
        this.f29649f = this.f29648e + this.f29647d;
    }

    @Override // o6.d
    public final void a(j jVar, int i10) {
        l5.w wVarB = jVar.b(i10, 1);
        this.f29651h = wVarB;
        wVarB.b(this.f29644a.f28868c);
    }

    @Override // o6.d
    public final void b(long j, long j10) {
        this.f29650g = j;
        this.f29652i = j10;
    }

    @Override // o6.d
    public final void c(x xVar, long j, int i10, boolean z10) {
        this.f29651h.getClass();
        short sN = xVar.n();
        int i11 = sN / this.f29649f;
        long j10 = this.f29652i;
        long j11 = j - this.f29650g;
        long j12 = this.f29646c;
        long jK = j10 + j0.K(j11, 1000000L, j12);
        w wVar = this.f29645b;
        wVar.getClass();
        wVar.i(xVar.f21583c, xVar.f21581a);
        wVar.j(xVar.f21582b * 8);
        int i12 = this.f29648e;
        int i13 = this.f29647d;
        if (i11 == 1) {
            int iF = wVar.f(i13);
            wVar.l(i12);
            this.f29651h.a(xVar.a(), xVar);
            if (z10) {
                this.f29651h.d(jK, 1, iF, 0, null);
                return;
            }
            return;
        }
        xVar.B((sN + 7) / 8);
        for (int i14 = 0; i14 < i11; i14++) {
            int iF2 = wVar.f(i13);
            wVar.l(i12);
            this.f29651h.a(iF2, xVar);
            this.f29651h.d(jK, 1, iF2, 0, null);
            long j13 = j12;
            j12 = j13;
            jK += j0.K(i11, 1000000L, j13);
        }
    }

    @Override // o6.d
    public final void d(long j) {
        this.f29650g = j;
    }
}
