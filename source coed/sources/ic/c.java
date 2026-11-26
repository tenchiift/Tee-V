package ic;

/* JADX INFO: loaded from: classes3.dex */
public abstract class c extends a {
    private final gc.f _context;
    private transient gc.d<Object> intercepted;

    public c(gc.d<Object> dVar) {
        this(dVar, dVar != null ? dVar.getContext() : null);
    }

    public c(gc.d<Object> dVar, gc.f fVar) {
        super(dVar);
        this._context = fVar;
    }

    @Override // gc.d
    public gc.f getContext() {
        return this._context;
    }

    public final gc.d<Object> intercepted() {
        gc.d<Object> dVarD = this.intercepted;
        if (dVarD == null) {
            gc.e eVar = (gc.e) getContext().get(gc.e.a.f23465a);
            dVarD = eVar != null ? eVar.d(this) : this;
            this.intercepted = dVarD;
        }
        return dVarD;
    }

    @Override // ic.a
    public void releaseIntercepted() {
        gc.d<?> dVar = this.intercepted;
        if (dVar != null && dVar != this) {
            ((gc.e) getContext().get(gc.e.a.f23465a)).L(dVar);
        }
        this.intercepted = b.f24523a;
    }
}
