package zc;

/* JADX INFO: loaded from: classes3.dex */
public final class d0 {
    public static final ed.e a(gc.f fVar) {
        if (fVar.get(j1.a.f37523a) == null) {
            fVar = fVar.plus(new m1());
        }
        return new ed.e(fVar);
    }

    public static final ed.e b() {
        a2 a2Var = new a2();
        gd.c cVar = r0.f37554a;
        return new ed.e(gc.f.a.a(a2Var, ed.r.f22573a));
    }

    public static void c(c0 c0Var) {
        j1 j1Var = (j1) c0Var.getCoroutineContext().get(j1.a.f37523a);
        if (j1Var != null) {
            j1Var.a(null);
        } else {
            throw new IllegalStateException(("Scope cannot be cancelled because it does not have a job: " + c0Var).toString());
        }
    }

    public static final <R> Object d(pc.p<? super c0, ? super gc.d<? super R>, ? extends Object> pVar, gc.d<? super R> dVar) {
        ed.w wVar = new ed.w(dVar, dVar.getContext());
        return g0.d(wVar, wVar, pVar);
    }

    public static final boolean e(c0 c0Var) {
        j1 j1Var = (j1) c0Var.getCoroutineContext().get(j1.a.f37523a);
        if (j1Var != null) {
            return j1Var.isActive();
        }
        return true;
    }

    public static final ed.e f(c0 c0Var, gc.f fVar) {
        return new ed.e(c0Var.getCoroutineContext().plus(fVar));
    }
}
