package w5;

import d7.j0;
import l5.u;
import l5.v;

/* JADX INFO: loaded from: classes.dex */
public final class d implements u {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f36136a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f36137b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f36138c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f36139d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f36140e;

    public d(b bVar, int i10, long j, long j10) {
        this.f36136a = bVar;
        this.f36137b = i10;
        this.f36138c = j;
        long j11 = (j10 - j) / ((long) bVar.f36131d);
        this.f36139d = j11;
        this.f36140e = j0.K(j11 * ((long) i10), 1000000L, bVar.f36130c);
    }

    @Override // l5.u
    public final boolean c() {
        return true;
    }

    @Override // l5.u
    public final long d() {
        return this.f36140e;
    }

    @Override // l5.u
    public final u.a g(long j) {
        b bVar = this.f36136a;
        long j10 = ((long) bVar.f36130c) * j;
        int i10 = this.f36137b;
        long j11 = this.f36139d - 1;
        long jL = j0.l(j10 / (((long) i10) * 1000000), 0L, j11);
        int i11 = bVar.f36131d;
        long j12 = this.f36138c;
        long jK = j0.K(jL * ((long) i10), 1000000L, bVar.f36130c);
        v vVar = new v(jK, (((long) i11) * jL) + j12);
        if (jK >= j || jL == j11) {
            return new u.a(vVar, vVar);
        }
        long j13 = jL + 1;
        return new u.a(vVar, new v(j0.K(j13 * ((long) i10), 1000000L, bVar.f36130c), (((long) i11) * j13) + j12));
    }
}
