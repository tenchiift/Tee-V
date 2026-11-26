package ic;

/* JADX INFO: loaded from: classes3.dex */
public abstract class g extends a {
    public g(gc.d<Object> dVar) {
        super(dVar);
        if (dVar != null && dVar.getContext() != gc.g.f23466a) {
            throw new IllegalArgumentException("Coroutines with restricted suspension must have EmptyCoroutineContext");
        }
    }

    @Override // gc.d
    public gc.f getContext() {
        return gc.g.f23466a;
    }
}
