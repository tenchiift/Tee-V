package dd;

/* JADX INFO: loaded from: classes3.dex */
public final class i implements gc.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Throwable f21793a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ gc.f f21794b;

    public i(gc.f fVar, Throwable th2) {
        this.f21793a = th2;
        this.f21794b = fVar;
    }

    @Override // gc.f
    public final <R> R fold(R r10, pc.p<? super R, ? super gc.f.b, ? extends R> pVar) {
        return (R) this.f21794b.fold(r10, pVar);
    }

    @Override // gc.f
    public final <E extends gc.f.b> E get(gc.f.c<E> cVar) {
        return (E) this.f21794b.get(cVar);
    }

    @Override // gc.f
    public final gc.f minusKey(gc.f.c<?> cVar) {
        return this.f21794b.minusKey(cVar);
    }

    @Override // gc.f
    public final gc.f plus(gc.f fVar) {
        return this.f21794b.plus(fVar);
    }
}
