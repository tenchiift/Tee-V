package zc;

/* JADX INFO: loaded from: classes3.dex */
public final class h2 extends y {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int f37506a = 0;

    static {
        new h2();
    }

    @Override // zc.y
    public final void P(gc.f fVar, Runnable runnable) {
        l2 l2Var = (l2) fVar.get(l2.f37528b);
        if (l2Var == null) {
            throw new UnsupportedOperationException("Dispatchers.Unconfined.dispatch function can only be used by the yield function. If you wrap Unconfined dispatcher in your code, make sure you properly delegate isDispatchNeeded and dispatch calls.");
        }
        l2Var.f37529a = true;
    }

    @Override // zc.y
    public final y S(int i10) {
        throw new UnsupportedOperationException("limitedParallelism is not supported for Dispatchers.Unconfined");
    }

    @Override // zc.y
    public final String toString() {
        return "Dispatchers.Unconfined";
    }
}
