package cd;

/* JADX INFO: loaded from: classes3.dex */
public final class c0 implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d f5632a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ s0 f5633b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ic.i f5634c;

    /* JADX WARN: Multi-variable type inference failed */
    public c0(d dVar, s0 s0Var, pc.q qVar) {
        this.f5632a = dVar;
        this.f5633b = s0Var;
        this.f5634c = (ic.i) qVar;
    }

    /* JADX WARN: Type inference failed for: r0v3, types: [ic.i, pc.q] */
    @Override // cd.d
    public final Object collect(e<Object> eVar, gc.d<? super cc.r> dVar) throws Throwable {
        dd.h hVar = new dd.h(new d[]{this.f5632a, this.f5633b}, e0.f5639a, new d0(this.f5634c, null), eVar, null);
        dd.j jVar = new dd.j(dVar, dVar.getContext());
        Object objD = zc.g0.d(jVar, jVar, hVar);
        hc.a aVar = hc.a.f23978a;
        if (objD != aVar) {
            objD = cc.r.f5602a;
        }
        return objD == aVar ? objD : cc.r.f5602a;
    }
}
