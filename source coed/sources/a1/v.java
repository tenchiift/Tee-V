package a1;

import cd.s0;
import cd.y0;

/* JADX INFO: loaded from: classes.dex */
@ic.e(c = "androidx.datastore.core.SingleProcessDataStore$data$1", f = "SingleProcessDataStore.kt", l = {117}, m = "invokeSuspend")
public final class v extends ic.i implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f236a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public /* synthetic */ Object f237b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ r<Object> f238c;

    @ic.e(c = "androidx.datastore.core.SingleProcessDataStore$data$1$1", f = "SingleProcessDataStore.kt", l = {}, m = "invokeSuspend")
    public static final class a extends ic.i implements pc.p<j0<Object>, gc.d<? super Boolean>, Object> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public /* synthetic */ Object f239a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ j0<Object> f240b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(j0<Object> j0Var, gc.d<? super a> dVar) {
            super(2, dVar);
            this.f240b = j0Var;
        }

        @Override // ic.a
        public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
            a aVar = new a(this.f240b, dVar);
            aVar.f239a = obj;
            return aVar;
        }

        @Override // pc.p
        public final Object invoke(Object obj, Object obj2) {
            return ((a) create((j0) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            cc.l.a(obj);
            j0<Object> j0Var = (j0) this.f239a;
            j0<Object> j0Var2 = this.f240b;
            boolean z10 = false;
            if (!(j0Var2 instanceof c) && !(j0Var2 instanceof k) && j0Var == j0Var2) {
                z10 = true;
            }
            return Boolean.valueOf(z10);
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(r<Object> rVar, gc.d<? super v> dVar) {
        super(2, dVar);
        this.f238c = rVar;
    }

    @Override // ic.a
    public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
        v vVar = new v(this.f238c, dVar);
        vVar.f237b = obj;
        return vVar;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((v) create((cd.e) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) throws Throwable {
        r<Object> rVar = this.f238c;
        s0 s0Var = rVar.f221g;
        int i10 = this.f236a;
        if (i10 != 0) {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            cc.l.a(obj);
            return cc.r.f5602a;
        }
        cc.l.a(obj);
        cd.e eVar = (cd.e) this.f237b;
        j0 j0Var = (j0) s0Var.getValue();
        if (!(j0Var instanceof c)) {
            rVar.f223i.a(new r.a.C0000a(j0Var));
        }
        a aVar = new a(j0Var, null);
        this.f236a = 1;
        if (eVar instanceof y0) {
            throw ((y0) eVar).f5790a;
        }
        s0Var.collect(new cd.o(new kotlin.jvm.internal.w(), new w(eVar), aVar), this);
        return hc.a.f23978a;
    }
}
