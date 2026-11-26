package cd;

/* JADX INFO: loaded from: classes3.dex */
public abstract class a implements d {

    /* JADX INFO: renamed from: cd.a$a, reason: collision with other inner class name */
    @ic.e(c = "kotlinx.coroutines.flow.AbstractFlow", f = "Flow.kt", l = {226}, m = "collect")
    public static final class C0055a extends ic.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public dd.n f5605a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public /* synthetic */ Object f5606b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ a<T> f5607c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f5608d;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C0055a(a<T> aVar, gc.d<? super C0055a> dVar) {
            super(dVar);
            this.f5607c = aVar;
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.f5606b = obj;
            this.f5608d |= Integer.MIN_VALUE;
            return this.f5607c.collect(null, this);
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Type inference failed for: r6v5, types: [ic.i, pc.p] */
    @Override // cd.d
    public final Object collect(e<? super T> eVar, gc.d<? super cc.r> dVar) throws Throwable {
        C0055a c0055a;
        Throwable th2;
        dd.n nVar;
        if (dVar instanceof C0055a) {
            c0055a = (C0055a) dVar;
            int i10 = c0055a.f5608d;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                c0055a.f5608d = i10 - Integer.MIN_VALUE;
            } else {
                c0055a = new C0055a(this, dVar);
            }
        } else {
            c0055a = new C0055a(this, dVar);
        }
        Object obj = c0055a.f5606b;
        int i11 = c0055a.f5608d;
        if (i11 != 0) {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            nVar = c0055a.f5605a;
            try {
                cc.l.a(obj);
                nVar.releaseIntercepted();
                return cc.r.f5602a;
            } catch (Throwable th3) {
                th2 = th3;
                nVar.releaseIntercepted();
                throw th2;
            }
        }
        cc.l.a(obj);
        dd.n nVar2 = new dd.n(eVar, c0055a.getContext());
        try {
            c0055a.f5605a = nVar2;
            c0055a.f5608d = 1;
            Object objInvoke = ((i0) this).f5652a.invoke(nVar2, c0055a);
            Object obj2 = hc.a.f23978a;
            if (objInvoke != obj2) {
                objInvoke = cc.r.f5602a;
            }
            if (objInvoke == obj2) {
                return obj2;
            }
            nVar = nVar2;
            nVar.releaseIntercepted();
            return cc.r.f5602a;
        } catch (Throwable th4) {
            th2 = th4;
            nVar = nVar2;
            nVar.releaseIntercepted();
            throw th2;
        }
    }
}
