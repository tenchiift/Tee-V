package androidx.lifecycle;

/* JADX INFO: loaded from: classes.dex */
public final class h0 implements p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f2941a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final f0 f2942b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f2943c;

    public h0(String str, f0 f0Var) {
        this.f2941a = str;
        this.f2942b = f0Var;
    }

    @Override // androidx.lifecycle.p
    public final void onStateChanged(r rVar, k.a aVar) {
        if (aVar == k.a.ON_DESTROY) {
            this.f2943c = false;
            rVar.getLifecycle().c(this);
        }
    }
}
