package zc;

/* JADX INFO: loaded from: classes3.dex */
public final class n extends l1 implements m {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final p1 f37531e;

    public n(p1 p1Var) {
        this.f37531e = p1Var;
    }

    @Override // zc.f1
    public final void a(Throwable th2) {
        p1 p1Var = this.f37533d;
        if (p1Var == null) {
            p1Var = null;
        }
        this.f37531e.C(p1Var);
    }

    @Override // zc.m
    public final boolean b(Throwable th2) {
        p1 p1Var = this.f37533d;
        if (p1Var == null) {
            p1Var = null;
        }
        return p1Var.H(th2);
    }

    @Override // zc.m
    public final j1 getParent() {
        p1 p1Var = this.f37533d;
        if (p1Var != null) {
            return p1Var;
        }
        return null;
    }
}
