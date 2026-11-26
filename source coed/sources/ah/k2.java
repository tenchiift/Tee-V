package ah;

/* JADX INFO: loaded from: classes4.dex */
@ic.e(c = "studio.scillarium.ottnavigator.model.PostProcessChannelsTask$placeShortcutsApi25$result$1", f = "PostProcessChannelsTask.kt", l = {82}, m = "invokeSuspend")
public final class k2 extends ic.i implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f873a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ studio.scillarium.ottnavigator.b f874b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ h3.g f875c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k2(studio.scillarium.ottnavigator.b bVar, h3.g gVar, gc.d<? super k2> dVar) {
        super(2, dVar);
        this.f874b = bVar;
        this.f875c = gVar;
    }

    @Override // ic.a
    public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
        return new k2(this.f874b, this.f875c, dVar);
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((k2) create((zc.c0) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        int i10 = this.f873a;
        if (i10 != 0) {
            if (i10 != 1) {
                throw new IllegalStateException(a.f(24378234372096L, xa.k.f36809a));
            }
            cc.l.a(obj);
            return obj;
        }
        cc.l.a(obj);
        y2.d dVarA = y2.a.a(this.f874b);
        this.f873a = 1;
        Object objC = dVarA.c(this.f875c, this);
        hc.a aVar = hc.a.f23978a;
        return objC == aVar ? aVar : objC;
    }
}
