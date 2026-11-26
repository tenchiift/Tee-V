package cd;

/* JADX INFO: loaded from: classes3.dex */
public final class j implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ k f5653a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ pc.q f5654b;

    @ic.e(c = "kotlinx.coroutines.flow.FlowKt__EmittersKt$onCompletion$$inlined$unsafeFlow$1", f = "Emitters.kt", l = {113, 120, 127}, m = "collect")
    public static final class a extends ic.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public /* synthetic */ Object f5655a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f5656b;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Object f5658d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public e f5659e;

        public a(gc.d dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.f5655a = obj;
            this.f5656b |= Integer.MIN_VALUE;
            return j.this.collect(null, this);
        }
    }

    public j(k kVar, pc.q qVar) {
        this.f5653a = kVar;
        this.f5654b = qVar;
    }

    /* JADX WARN: Code duplicated, block: B:35:0x007b  */
    /* JADX WARN: Code duplicated, block: B:56:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // cd.d
    public final Object collect(e<Object> eVar, gc.d<? super cc.r> dVar) throws Throwable {
        a aVar;
        j jVar;
        y0 y0Var;
        pc.q qVar;
        dd.n nVar;
        Throwable th2;
        dd.n nVar2;
        pc.q qVar2;
        if (dVar instanceof a) {
            aVar = (a) dVar;
            int i10 = aVar.f5656b;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                aVar.f5656b = i10 - Integer.MIN_VALUE;
            } else {
                aVar = new a(dVar);
            }
        } else {
            aVar = new a(dVar);
        }
        Object obj = aVar.f5655a;
        int i11 = aVar.f5656b;
        hc.a aVar2 = hc.a.f23978a;
        if (i11 == 0) {
            cc.l.a(obj);
            try {
                k kVar = this.f5653a;
                aVar.f5658d = this;
                aVar.f5659e = eVar;
                aVar.f5656b = 1;
                if (kVar.collect(eVar, aVar) != aVar2) {
                    jVar = this;
                    nVar = new dd.n(eVar, aVar.getContext());
                    qVar2 = jVar.f5654b;
                    aVar.f5658d = nVar;
                    aVar.f5659e = null;
                    aVar.f5656b = 3;
                    if (qVar2.invoke(nVar, null, aVar) != aVar2) {
                        nVar2 = nVar;
                        nVar2.releaseIntercepted();
                        return cc.r.f5602a;
                    }
                }
            } catch (Throwable th3) {
                th = th3;
                jVar = this;
                y0Var = new y0(th);
                qVar = jVar.f5654b;
                aVar.f5658d = th;
                aVar.f5659e = null;
                aVar.f5656b = 2;
                if (ah.a.b(y0Var, qVar, th, aVar) == aVar2) {
                    throw th;
                }
            }
            return aVar2;
        }
        if (i11 != 1) {
            if (i11 == 2) {
                Throwable th4 = (Throwable) aVar.f5658d;
                cc.l.a(obj);
                throw th4;
            }
            if (i11 != 3) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            nVar2 = (dd.n) aVar.f5658d;
            try {
                cc.l.a(obj);
                nVar2.releaseIntercepted();
                return cc.r.f5602a;
            } catch (Throwable th5) {
                th2 = th5;
                nVar2.releaseIntercepted();
                throw th2;
            }
        }
        eVar = aVar.f5659e;
        jVar = (j) aVar.f5658d;
        try {
            cc.l.a(obj);
            nVar = new dd.n(eVar, aVar.getContext());
            try {
                qVar2 = jVar.f5654b;
                aVar.f5658d = nVar;
                aVar.f5659e = null;
                aVar.f5656b = 3;
                if (qVar2.invoke(nVar, null, aVar) != aVar2) {
                    nVar2 = nVar;
                    nVar2.releaseIntercepted();
                    return cc.r.f5602a;
                }
            } catch (Throwable th6) {
                th2 = th6;
                nVar2 = nVar;
                nVar2.releaseIntercepted();
                throw th2;
            }
        } catch (Throwable th7) {
            th = th7;
            y0Var = new y0(th);
            qVar = jVar.f5654b;
            aVar.f5658d = th;
            aVar.f5659e = null;
            aVar.f5656b = 2;
            if (ah.a.b(y0Var, qVar, th, aVar) == aVar2) {
                throw th;
            }
        }
        return aVar2;
    }
}
