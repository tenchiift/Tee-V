package androidx.lifecycle;

import zc.j1;

/* JADX INFO: loaded from: classes.dex */
public final class n extends l implements p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final k f2972a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final gc.f f2973b;

    public n(k kVar, gc.f fVar) {
        j1 j1Var;
        this.f2972a = kVar;
        this.f2973b = fVar;
        if (kVar.b() != k.b.f2956a || (j1Var = (j1) fVar.get(j1.a.f37523a)) == null) {
            return;
        }
        j1Var.a(null);
    }

    @Override // zc.c0
    public final gc.f getCoroutineContext() {
        return this.f2973b;
    }

    @Override // androidx.lifecycle.p
    public final void onStateChanged(r rVar, k.a aVar) {
        k kVar = this.f2972a;
        if (kVar.b().compareTo(k.b.f2956a) <= 0) {
            kVar.c(this);
            j1 j1Var = (j1) this.f2973b.get(j1.a.f37523a);
            if (j1Var != null) {
                j1Var.a(null);
            }
        }
    }
}
