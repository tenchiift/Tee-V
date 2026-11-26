package ic;

/* JADX INFO: loaded from: classes3.dex */
public final class b implements gc.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final b f24523a = new b();

    @Override // gc.d
    public final gc.f getContext() {
        throw new IllegalStateException("This continuation is already complete");
    }

    @Override // gc.d
    public final void resumeWith(Object obj) {
        throw new IllegalStateException("This continuation is already complete");
    }

    public final String toString() {
        return "This continuation is already complete";
    }
}
