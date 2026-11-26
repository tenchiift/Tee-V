package ed;

/* JADX INFO: loaded from: classes3.dex */
public final class e implements zc.c0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final gc.f f22536a;

    public e(gc.f fVar) {
        this.f22536a = fVar;
    }

    @Override // zc.c0
    public final gc.f getCoroutineContext() {
        return this.f22536a;
    }

    public final String toString() {
        return "CoroutineScope(coroutineContext=" + this.f22536a + ')';
    }
}
