package zc;

/* JADX INFO: loaded from: classes3.dex */
public interface g extends v1 {

    public static final class a implements g {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final pc.l<Throwable, cc.r> f37495a;

        /* JADX WARN: Multi-variable type inference failed */
        public a(pc.l<? super Throwable, cc.r> lVar) {
            this.f37495a = lVar;
        }

        @Override // zc.g
        public final void a(Throwable th2) {
            this.f37495a.invoke(th2);
        }

        public final String toString() {
            return "CancelHandler.UserSupplied[" + this.f37495a.getClass().getSimpleName() + '@' + g0.b(this) + ']';
        }
    }

    void a(Throwable th2);
}
