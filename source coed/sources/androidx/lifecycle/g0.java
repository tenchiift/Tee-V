package androidx.lifecycle;

/* JADX INFO: loaded from: classes.dex */
public final class g0 implements p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j0 f2940a;

    public g0(j0 j0Var) {
        this.f2940a = j0Var;
    }

    @Override // androidx.lifecycle.p
    public final void onStateChanged(r rVar, k.a aVar) {
        if (aVar == k.a.ON_CREATE) {
            rVar.getLifecycle().c(this);
            this.f2940a.b();
        } else {
            throw new IllegalStateException(("Next event must be ON_CREATE, it was " + aVar).toString());
        }
    }
}
