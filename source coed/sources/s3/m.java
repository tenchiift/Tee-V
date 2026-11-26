package s3;

/* JADX INFO: loaded from: classes.dex */
public final class m implements u3.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final w3.c f32407a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x3.k f32408b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final qd.d f32409c;

    public m(w3.c cVar, x3.k kVar, qd.d dVar) {
        this.f32407a = cVar;
        this.f32408b = kVar;
        this.f32409c = dVar;
    }

    @Override // bc.a
    public final Object get() {
        return new k(new a4.c(), new a4.b(), (w3.d) this.f32407a.get(), (x3.j) this.f32408b.get(), (x3.l) this.f32409c.get());
    }
}
