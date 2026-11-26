package zc;

/* JADX INFO: loaded from: classes3.dex */
public final class c2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final ThreadLocal<w0> f37478a = new ThreadLocal<>();

    public static w0 a() {
        ThreadLocal<w0> threadLocal = f37478a;
        w0 w0Var = threadLocal.get();
        if (w0Var != null) {
            return w0Var;
        }
        e eVar = new e(Thread.currentThread());
        threadLocal.set(eVar);
        return eVar;
    }
}
