package zc;

/* JADX INFO: loaded from: classes3.dex */
public interface f1 {

    public static final class a implements f1 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final pc.l<Throwable, cc.r> f37493a;

        /* JADX WARN: Multi-variable type inference failed */
        public a(pc.l<? super Throwable, cc.r> lVar) {
            this.f37493a = lVar;
        }

        @Override // zc.f1
        public final void a(Throwable th2) {
            this.f37493a.invoke(th2);
        }

        public final String toString() {
            return "InternalCompletionHandler.UserSupplied[" + this.f37493a.getClass().getSimpleName() + '@' + g0.b(this) + ']';
        }
    }

    void a(Throwable th2);
}
