package cd;

/* JADX INFO: loaded from: classes3.dex */
public final class x0 implements j0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j0<T> f5784a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ic.i f5785b;

    @ic.e(c = "kotlinx.coroutines.flow.SubscribedSharedFlow", f = "Share.kt", l = {405}, m = "collect")
    public static final class a extends ic.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public /* synthetic */ Object f5786a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ x0<T> f5787b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f5788c;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(x0<T> x0Var, gc.d<? super a> dVar) {
            super(dVar);
            this.f5787b = x0Var;
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.f5786a = obj;
            this.f5788c |= Integer.MIN_VALUE;
            this.f5787b.collect(null, this);
            return hc.a.f23978a;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public x0(j0<? extends T> j0Var, pc.p<? super e<? super T>, ? super gc.d<? super cc.r>, ? extends Object> pVar) {
        this.f5784a = j0Var;
        this.f5785b = (ic.i) pVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Type inference failed for: r1v1, types: [ic.i, pc.p] */
    @Override // cd.d
    public final Object collect(e<? super T> eVar, gc.d<?> dVar) {
        a aVar;
        if (dVar instanceof a) {
            aVar = (a) dVar;
            int i10 = aVar.f5788c;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                aVar.f5788c = i10 - Integer.MIN_VALUE;
            } else {
                aVar = new a(this, dVar);
            }
        } else {
            aVar = new a(this, dVar);
        }
        Object obj = aVar.f5786a;
        int i11 = aVar.f5788c;
        if (i11 == 0) {
            cc.l.a(obj);
            w0 w0Var = new w0(eVar, this.f5785b);
            aVar.f5788c = 1;
            Object objCollect = this.f5784a.collect(w0Var, aVar);
            hc.a aVar2 = hc.a.f23978a;
            if (objCollect == aVar2) {
                return aVar2;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            cc.l.a(obj);
        }
        throw new cc.c();
    }
}
