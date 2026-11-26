package zc;

/* JADX INFO: loaded from: classes3.dex */
public final class j2 implements gc.f.b, gc.f.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final j2 f37524a = new j2();

    @Override // gc.f
    public final <R> R fold(R r10, pc.p<? super R, ? super gc.f.b, ? extends R> pVar) {
        return (R) pVar.invoke(r10, this);
    }

    @Override // gc.f
    public final <E extends gc.f.b> E get(gc.f.c<E> cVar) {
        return (E) gc.f.b.a.a(this, cVar);
    }

    @Override // gc.f.b
    public final gc.f.c<?> getKey() {
        return this;
    }

    @Override // gc.f
    public final gc.f minusKey(gc.f.c<?> cVar) {
        return gc.f.b.a.b(this, cVar);
    }

    @Override // gc.f
    public final gc.f plus(gc.f fVar) {
        return gc.f.a.a(this, fVar);
    }
}
