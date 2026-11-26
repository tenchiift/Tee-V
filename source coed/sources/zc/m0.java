package zc;

/* JADX INFO: loaded from: classes3.dex */
public final class m0 {
    public static final Object a(long j, ic.c cVar) {
        if (j <= 0) {
            return cc.r.f5602a;
        }
        i iVar = new i(1, androidx.appcompat.widget.i.n(cVar));
        iVar.s();
        if (j < Long.MAX_VALUE) {
            b(iVar.f37511e).D(j, iVar);
        }
        Object objR = iVar.r();
        return objR == hc.a.f23978a ? objR : cc.r.f5602a;
    }

    public static final l0 b(gc.f fVar) {
        gc.f.b bVar = fVar.get(gc.e.a.f23465a);
        l0 l0Var = bVar instanceof l0 ? (l0) bVar : null;
        return l0Var == null ? i0.f37512a : l0Var;
    }

    public static final long c(long j) {
        int i10 = yc.b.f37161d;
        boolean z10 = j > 0;
        if (z10) {
            long jE = yc.b.e(j, androidx.appcompat.widget.i.s(999999L, yc.d.NANOSECONDS));
            return ((((int) jE) & 1) != 1 || yc.b.d(jE)) ? yc.b.g(jE, yc.d.MILLISECONDS) : jE >> 1;
        }
        if (z10) {
            throw new cc.h();
        }
        return 0L;
    }
}
