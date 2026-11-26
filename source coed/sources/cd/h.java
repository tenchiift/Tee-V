package cd;

/* JADX INFO: loaded from: classes3.dex */
@ic.e(c = "kotlinx.coroutines.flow.FlowKt__CollectKt$launchIn$1", f = "Collect.kt", l = {46}, m = "invokeSuspend")
public final class h extends ic.i implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f5646a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ d<Object> f5647b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(d<Object> dVar, gc.d<? super h> dVar2) {
        super(2, dVar2);
        this.f5647b = dVar;
    }

    @Override // ic.a
    public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
        return new h(this.f5647b, dVar);
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((zc.c0) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        int i10 = this.f5646a;
        if (i10 == 0) {
            cc.l.a(obj);
            this.f5646a = 1;
            Object objCollect = this.f5647b.collect(dd.l.f21796a, this);
            hc.a aVar = hc.a.f23978a;
            if (objCollect != aVar) {
                objCollect = cc.r.f5602a;
            }
            if (objCollect == aVar) {
                return aVar;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            cc.l.a(obj);
        }
        return cc.r.f5602a;
    }
}
