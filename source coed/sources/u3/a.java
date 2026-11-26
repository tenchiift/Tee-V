package u3;

/* JADX INFO: loaded from: classes.dex */
public final class a implements bc.a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Object f34617c = new Object();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public volatile b f34618a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public volatile Object f34619b;

    public static bc.a a(b bVar) {
        if (bVar instanceof a) {
            return bVar;
        }
        a aVar = new a();
        aVar.f34619b = f34617c;
        aVar.f34618a = bVar;
        return aVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0, types: [T, java.lang.Object] */
    @Override // bc.a
    public final T get() {
        T t10;
        ?? r10 = this.f34619b;
        Object obj = f34617c;
        if (r10 != obj) {
            return r10;
        }
        synchronized (this) {
            try {
                Object obj2 = this.f34619b;
                t10 = obj2;
                if (obj2 == obj) {
                    Object obj3 = this.f34618a.get();
                    Object obj4 = this.f34619b;
                    if (obj4 != obj && obj4 != obj3) {
                        throw new IllegalStateException("Scoped provider was invoked recursively returning different results: " + obj4 + " & " + obj3 + ". This is likely due to a circular dependency.");
                    }
                    this.f34619b = obj3;
                    this.f34618a = null;
                    t10 = obj3;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return t10;
    }
}
