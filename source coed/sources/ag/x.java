package ag;

/* JADX INFO: loaded from: classes.dex */
public final class x {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final pc.a<T> f620a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a f621b = new a(this);

    /* JADX INFO: Add missing generic type declarations: [T] */
    public static final class a<T> extends ThreadLocal<T> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ x<T> f622a;

        public a(x<T> xVar) {
            this.f622a = xVar;
        }

        @Override // java.lang.ThreadLocal
        public final T initialValue() {
            return (T) this.f622a.f620a.invoke();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public x(pc.a<? extends T> aVar) {
        this.f620a = aVar;
    }
}
