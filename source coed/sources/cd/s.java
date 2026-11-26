package cd;

/* JADX INFO: loaded from: classes3.dex */
@ic.e(c = "kotlinx.coroutines.flow.FlowKt__LimitKt$transformWhile$1", f = "Limit.kt", l = {149}, m = "invokeSuspend")
public final class s extends ic.i implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f5734a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public /* synthetic */ Object f5735b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ d<Object> f5736c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ ic.i f5737d;

    public static final class a implements e<Object> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ ic.i f5738a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ e f5739b;

        /* JADX INFO: renamed from: cd.s$a$a, reason: collision with other inner class name */
        @ic.e(c = "kotlinx.coroutines.flow.FlowKt__LimitKt$transformWhile$1$invokeSuspend$$inlined$collectWhile$1", f = "Limit.kt", l = {139}, m = "emit")
        public static final class C0058a extends ic.c {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public a f5740a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public /* synthetic */ Object f5741b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public int f5742c;

            public C0058a(gc.d dVar) {
                super(dVar);
            }

            @Override // ic.a
            public final Object invokeSuspend(Object obj) {
                this.f5741b = obj;
                this.f5742c |= Integer.MIN_VALUE;
                return a.this.emit(null, this);
            }
        }

        /* JADX WARN: Multi-variable type inference failed */
        public a(pc.q qVar, e eVar) {
            this.f5738a = (ic.i) qVar;
            this.f5739b = eVar;
        }

        /* JADX WARN: Code duplicated, block: B:7:0x0013  */
        /* JADX WARN: Type inference failed for: r6v2, types: [ic.i, pc.q] */
        @Override // cd.e
        public final Object emit(Object obj, gc.d<? super cc.r> dVar) {
            C0058a c0058a;
            a aVar;
            if (dVar instanceof C0058a) {
                c0058a = (C0058a) dVar;
                int i10 = c0058a.f5742c;
                if ((i10 & Integer.MIN_VALUE) != 0) {
                    c0058a.f5742c = i10 - Integer.MIN_VALUE;
                } else {
                    c0058a = new C0058a(dVar);
                }
            } else {
                c0058a = new C0058a(dVar);
            }
            Object objInvoke = c0058a.f5741b;
            int i11 = c0058a.f5742c;
            if (i11 == 0) {
                cc.l.a(objInvoke);
                c0058a.f5740a = this;
                c0058a.f5742c = 1;
                objInvoke = this.f5738a.invoke(this.f5739b, obj, c0058a);
                hc.a aVar2 = hc.a.f23978a;
                if (objInvoke == aVar2) {
                    return aVar2;
                }
                aVar = this;
            } else {
                if (i11 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                aVar = c0058a.f5740a;
                cc.l.a(objInvoke);
            }
            if (((Boolean) objInvoke).booleanValue()) {
                return cc.r.f5602a;
            }
            throw new dd.a(aVar);
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public s(d<Object> dVar, pc.q<? super e<Object>, Object, ? super gc.d<? super Boolean>, ? extends Object> qVar, gc.d<? super s> dVar2) {
        super(2, dVar2);
        this.f5736c = dVar;
        this.f5737d = (ic.i) qVar;
    }

    /* JADX WARN: Type inference failed for: r2v0, types: [ic.i, pc.q] */
    @Override // ic.a
    public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
        s sVar = new s(this.f5736c, this.f5737d, dVar);
        sVar.f5735b = obj;
        return sVar;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((s) create((e) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
    }

    /* JADX WARN: Code duplicated, block: B:23:0x003f  */
    /* JADX WARN: Type inference failed for: r3v0, types: [ic.i, pc.q] */
    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        a aVar;
        int i10 = this.f5734a;
        if (i10 == 0) {
            cc.l.a(obj);
            e eVar = (e) this.f5735b;
            d<Object> dVar = this.f5736c;
            a aVar2 = new a(this.f5737d, eVar);
            try {
                this.f5735b = aVar2;
                this.f5734a = 1;
                Object objCollect = dVar.collect(aVar2, this);
                hc.a aVar3 = hc.a.f23978a;
                if (objCollect == aVar3) {
                    return aVar3;
                }
            } catch (dd.a e10) {
                e = e10;
                aVar = aVar2;
                if (e.f21762a != aVar) {
                    throw e;
                }
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            aVar = (a) this.f5735b;
            try {
                cc.l.a(obj);
            } catch (dd.a e11) {
                e = e11;
                if (e.f21762a != aVar) {
                    throw e;
                }
            }
        }
        return cc.r.f5602a;
    }
}
