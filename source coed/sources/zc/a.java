package zc;

/* JADX INFO: loaded from: classes3.dex */
public abstract class a extends p1 implements gc.d, c0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final gc.f f37465c;

    public a(gc.f fVar, boolean z10) {
        super(z10);
        U((j1) fVar.get(j1.a.f37523a));
        this.f37465c = fVar.plus(this);
    }

    @Override // zc.p1
    public final String F() {
        return getClass().getSimpleName().concat(" was cancelled");
    }

    @Override // zc.p1
    public final void T(u uVar) {
        a0.a(this.f37465c, uVar);
    }

    @Override // zc.p1
    public final void d0(Object obj) {
        if (!(obj instanceof s)) {
            k0(obj);
        } else {
            s sVar = (s) obj;
            j0(sVar.f37558a, s.f37557b.get(sVar) != 0);
        }
    }

    @Override // gc.d
    public final gc.f getContext() {
        return this.f37465c;
    }

    @Override // zc.c0
    public final gc.f getCoroutineContext() {
        return this.f37465c;
    }

    public void j0(Throwable th2, boolean z10) {
    }

    public void k0(T t10) {
    }

    public final void l0(e0 e0Var, a aVar, pc.p pVar) {
        Object objInvoke;
        int iOrdinal = e0Var.ordinal();
        if (iOrdinal == 0) {
            ag.w.q(pVar, aVar, this);
            return;
        }
        if (iOrdinal != 1) {
            if (iOrdinal == 2) {
                androidx.appcompat.widget.i.n(androidx.appcompat.widget.i.i(aVar, this, pVar)).resumeWith(cc.r.f5602a);
                return;
            }
            if (iOrdinal != 3) {
                throw new cc.h();
            }
            try {
                gc.f fVar = this.f37465c;
                Object objB = ed.b0.b(fVar, null);
                try {
                    if (pVar instanceof ic.a) {
                        kotlin.jvm.internal.d0.b(2, pVar);
                        objInvoke = pVar.invoke(aVar, this);
                    } else {
                        objInvoke = androidx.appcompat.widget.i.v(pVar, aVar, this);
                    }
                    ed.b0.a(fVar, objB);
                    if (objInvoke != hc.a.f23978a) {
                        resumeWith(objInvoke);
                    }
                } catch (Throwable th2) {
                    ed.b0.a(fVar, objB);
                    throw th2;
                }
            } catch (Throwable th3) {
                resumeWith(new cc.k.a(th3));
            }
        }
    }

    @Override // gc.d
    public final void resumeWith(Object obj) {
        Throwable thA = cc.k.a(obj);
        if (thA != null) {
            obj = new s(thA, false);
        }
        Object objZ = Z(obj);
        if (objZ == j.f37517c) {
            return;
        }
        z(objZ);
    }
}
