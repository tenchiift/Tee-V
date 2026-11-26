package cd;

/* JADX INFO: loaded from: classes3.dex */
public final class u implements e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ pc.p f5757a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.a0 f5758b;

    @ic.e(c = "kotlinx.coroutines.flow.FlowKt__ReduceKt$first$$inlined$collectWhile$2", f = "Reduce.kt", l = {139}, m = "emit")
    public static final class a extends ic.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public u f5759a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public /* synthetic */ Object f5760b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f5761c;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public Object f5763e;

        public a(gc.d dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.f5760b = obj;
            this.f5761c |= Integer.MIN_VALUE;
            return u.this.emit(null, this);
        }
    }

    public u(pc.p pVar, kotlin.jvm.internal.a0 a0Var) {
        this.f5757a = pVar;
        this.f5758b = a0Var;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // cd.e
    public final Object emit(Object obj, gc.d<? super cc.r> dVar) {
        a aVar;
        u uVar;
        T t10;
        if (dVar instanceof a) {
            aVar = (a) dVar;
            int i10 = aVar.f5761c;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                aVar.f5761c = i10 - Integer.MIN_VALUE;
            } else {
                aVar = new a(dVar);
            }
        } else {
            aVar = new a(dVar);
        }
        Object objInvoke = aVar.f5760b;
        int i11 = aVar.f5761c;
        if (i11 == 0) {
            cc.l.a(objInvoke);
            aVar.f5759a = this;
            aVar.f5763e = obj;
            aVar.f5761c = 1;
            objInvoke = this.f5757a.invoke(obj, aVar);
            hc.a aVar2 = hc.a.f23978a;
            if (objInvoke == aVar2) {
                return aVar2;
            }
            uVar = this;
            t10 = obj;
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            Object obj2 = aVar.f5763e;
            uVar = aVar.f5759a;
            cc.l.a(objInvoke);
            t10 = obj2;
        }
        if (!((Boolean) objInvoke).booleanValue()) {
            return cc.r.f5602a;
        }
        uVar.f5758b.f27018a = t10;
        throw new dd.a(uVar);
    }
}
