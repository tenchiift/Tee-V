package cd;

/* JADX INFO: loaded from: classes3.dex */
public final class b extends c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final pc.p<bd.u<? super T>, gc.d<? super cc.r>, Object> f5614e;

    @ic.e(c = "kotlinx.coroutines.flow.CallbackFlowBuilder", f = "Builders.kt", l = {330}, m = "collectTo")
    public static final class a extends ic.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public bd.u f5615a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public /* synthetic */ Object f5616b;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f5618d;

        public a(ic.c cVar) {
            super(cVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.f5616b = obj;
            this.f5618d |= Integer.MIN_VALUE;
            return b.this.a(null, this);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public b(pc.p<? super bd.u<? super T>, ? super gc.d<? super cc.r>, ? extends Object> pVar, gc.f fVar, int i10, bd.a aVar) {
        super(pVar, fVar, i10, aVar);
        this.f5614e = pVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // cd.c
    public final Object a(bd.u<? super T> uVar, gc.d<? super cc.r> dVar) {
        a aVar;
        bd.u uVar2;
        if (dVar instanceof a) {
            aVar = (a) dVar;
            int i10 = aVar.f5618d;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                aVar.f5618d = i10 - Integer.MIN_VALUE;
            } else {
                aVar = new a((ic.c) dVar);
            }
        } else {
            aVar = new a((ic.c) dVar);
        }
        Object obj = aVar.f5616b;
        int i11 = aVar.f5618d;
        if (i11 == 0) {
            cc.l.a(obj);
            aVar.f5615a = uVar;
            aVar.f5618d = 1;
            Object objA = super.a(uVar, aVar);
            Object obj2 = hc.a.f23978a;
            if (objA == obj2) {
                uVar2 = uVar;
                return obj2;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            bd.u uVar3 = aVar.f5615a;
            cc.l.a(obj);
            uVar2 = uVar3;
        }
        uVar2 = uVar;
        if (uVar2.n()) {
            return cc.r.f5602a;
        }
        throw new IllegalStateException("'awaitClose { yourCallbackOrListener.cancel() }' should be used in the end of callbackFlow block.\nOtherwise, a callback/listener may leak in case of external cancellation.\nSee callbackFlow API documentation for the details.");
    }
}
