package gc;

import pc.p;

/* JADX INFO: loaded from: classes3.dex */
public abstract class a implements f.b {
    private final f.c<?> key;

    public a(f.c<?> cVar) {
        this.key = cVar;
    }

    @Override // gc.f
    public <R> R fold(R r10, p<? super R, ? super f.b, ? extends R> pVar) {
        return (R) pVar.invoke(r10, this);
    }

    @Override // gc.f
    public <E extends f.b> E get(f.c<E> cVar) {
        return (E) f.b.a.a(this, cVar);
    }

    @Override // gc.f.b
    public f.c<?> getKey() {
        return this.key;
    }

    @Override // gc.f
    public f minusKey(f.c<?> cVar) {
        return f.b.a.b(this, cVar);
    }

    @Override // gc.f
    public f plus(f fVar) {
        return f.a.a(this, fVar);
    }
}
