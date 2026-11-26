package coil.memory;

/* JADX INFO: loaded from: classes.dex */
public final class d implements MemoryCache {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final g f5977a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h f5978b;

    public d(g gVar, h hVar) {
        this.f5977a = gVar;
        this.f5978b = hVar;
    }

    @Override // coil.memory.MemoryCache
    public final void a(int i10) {
        this.f5977a.a(i10);
        this.f5978b.a(i10);
    }

    @Override // coil.memory.MemoryCache
    public final MemoryCache.b b(MemoryCache.Key key) {
        MemoryCache.b bVarB = this.f5977a.b(key);
        return bVarB == null ? this.f5978b.b(key) : bVarB;
    }

    @Override // coil.memory.MemoryCache
    public final void c(MemoryCache.Key key, MemoryCache.b bVar) {
        this.f5977a.d(new MemoryCache.Key(key.f5967a, m3.b.b(key.f5968b)), bVar.f5973a, m3.b.b(bVar.f5974b));
    }

    @Override // coil.memory.MemoryCache
    public final void clear() {
        this.f5977a.c();
        this.f5978b.c();
    }
}
