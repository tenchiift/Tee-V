package androidx.lifecycle;

import zc.j1;

/* JADX INFO: loaded from: classes.dex */
@ic.e(c = "androidx.lifecycle.LifecycleCoroutineScopeImpl$register$1", f = "Lifecycle.kt", l = {}, m = "invokeSuspend")
public final class m extends ic.i implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public /* synthetic */ Object f2968a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ n f2969b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(n nVar, gc.d<? super m> dVar) {
        super(2, dVar);
        this.f2969b = nVar;
    }

    @Override // ic.a
    public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
        m mVar = new m(this.f2969b, dVar);
        mVar.f2968a = obj;
        return mVar;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((m) create((zc.c0) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        cc.l.a(obj);
        zc.c0 c0Var = (zc.c0) this.f2968a;
        n nVar = this.f2969b;
        k kVar = nVar.f2972a;
        if (kVar.b().compareTo(k.b.f2957b) >= 0) {
            kVar.a(nVar);
        } else {
            j1 j1Var = (j1) c0Var.getCoroutineContext().get(j1.a.f37523a);
            if (j1Var != null) {
                j1Var.a(null);
            }
        }
        return cc.r.f5602a;
    }
}
