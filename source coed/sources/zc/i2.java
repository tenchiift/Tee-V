package zc;

/* JADX INFO: loaded from: classes3.dex */
public final class i2 extends ed.w {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ThreadLocal<cc.j<gc.f, Object>> f37514e;
    private volatile boolean threadLocalIsSet;

    /* JADX WARN: Illegal instructions before constructor call */
    public i2(gc.d dVar, gc.f fVar) {
        j2 j2Var = j2.f37524a;
        super(dVar, fVar.get(j2Var) == null ? fVar.plus(j2Var) : fVar);
        this.f37514e = new ThreadLocal<>();
        if (dVar.getContext().get(gc.e.a.f23465a) instanceof y) {
            return;
        }
        Object objB = ed.b0.b(fVar, null);
        ed.b0.a(fVar, objB);
        n0(fVar, objB);
    }

    public final boolean m0() {
        boolean z10 = this.threadLocalIsSet && this.f37514e.get() == null;
        this.f37514e.remove();
        return !z10;
    }

    public final void n0(gc.f fVar, Object obj) {
        this.threadLocalIsSet = true;
        this.f37514e.set(new cc.j(fVar, obj));
    }

    @Override // ed.w, zc.p1
    public final void z(Object obj) {
        if (this.threadLocalIsSet) {
            cc.j<gc.f, Object> jVar = this.f37514e.get();
            if (jVar != null) {
                ed.b0.a((gc.f) jVar.f5588a, jVar.f5589b);
            }
            this.f37514e.remove();
        }
        Object objF = b5.i.f(obj);
        gc.d<T> dVar = this.f22575d;
        gc.f context = dVar.getContext();
        Object objB = ed.b0.b(context, null);
        i2<?> i2VarC = objB != ed.b0.f22524a ? w.c(dVar, context, objB) : null;
        try {
            this.f22575d.resumeWith(objF);
            cc.r rVar = cc.r.f5602a;
        } finally {
            if (i2VarC == null || i2VarC.m0()) {
                ed.b0.a(context, objB);
            }
        }
    }
}
