package cd;

/* JADX INFO: loaded from: classes3.dex */
public final class q implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d f5721a;

    @ic.e(c = "kotlinx.coroutines.flow.FlowKt__LimitKt$take$$inlined$unsafeFlow$1", f = "Limit.kt", l = {115}, m = "collect")
    public static final class a extends ic.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public /* synthetic */ Object f5722a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f5723b;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Object f5725d;

        public a(gc.d dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.f5722a = obj;
            this.f5723b |= Integer.MIN_VALUE;
            return q.this.collect(null, this);
        }
    }

    public q(d dVar) {
        this.f5721a = dVar;
    }

    /* JADX WARN: Code duplicated, block: B:29:0x005d  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // cd.d
    public final Object collect(e<Object> eVar, gc.d<? super cc.r> dVar) {
        a aVar;
        dd.a e10;
        Object obj;
        if (dVar instanceof a) {
            aVar = (a) dVar;
            int i10 = aVar.f5723b;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                aVar.f5723b = i10 - Integer.MIN_VALUE;
            } else {
                aVar = new a(dVar);
            }
        } else {
            aVar = new a(dVar);
        }
        Object obj2 = aVar.f5722a;
        int i11 = aVar.f5723b;
        if (i11 == 0) {
            cc.l.a(obj2);
            Object obj3 = new Object();
            kotlin.jvm.internal.y yVar = new kotlin.jvm.internal.y();
            try {
                d dVar2 = this.f5721a;
                r rVar = new r(yVar, eVar, obj3);
                aVar.f5725d = obj3;
                aVar.f5723b = 1;
                Object objCollect = dVar2.collect(rVar, aVar);
                hc.a aVar2 = hc.a.f23978a;
                if (objCollect == aVar2) {
                    return aVar2;
                }
            } catch (dd.a e11) {
                e10 = e11;
                obj = obj3;
                if (e10.f21762a != obj) {
                    throw e10;
                }
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            obj = aVar.f5725d;
            try {
                cc.l.a(obj2);
            } catch (dd.a e12) {
                e10 = e12;
                if (e10.f21762a != obj) {
                    throw e10;
                }
            }
        }
        return cc.r.f5602a;
    }
}
