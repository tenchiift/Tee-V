package s0;

/* JADX INFO: loaded from: classes.dex */
public final class e extends d {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f32336c;

    public e(int i10) {
        super(i10);
        this.f32336c = new Object();
    }

    /* JADX WARN: Type inference failed for: r1v1, types: [T, java.lang.Object] */
    @Override // s0.d
    public final T a() {
        ?? A;
        synchronized (this.f32336c) {
            A = super.a();
        }
        return A;
    }

    @Override // s0.d
    public final boolean c(T t10) {
        boolean zC;
        synchronized (this.f32336c) {
            zC = super.c(t10);
        }
        return zC;
    }
}
