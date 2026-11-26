package cd;

import zc.j1;

/* JADX INFO: loaded from: classes3.dex */
@ic.e(c = "kotlinx.coroutines.flow.SharedFlowImpl", f = "SharedFlow.kt", l = {382, 389, 392}, m = "collect$suspendImpl")
public final class l0 extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public k0 f5686a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public e f5687b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public n0 f5688c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public j1 f5689d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f5690e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ k0<T> f5691f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f5692g;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l0(k0<T> k0Var, gc.d<? super l0> dVar) {
        super(dVar);
        this.f5691f = k0Var;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) throws Throwable {
        this.f5690e = obj;
        this.f5692g |= Integer.MIN_VALUE;
        k0.i(this.f5691f, null, this);
        return hc.a.f23978a;
    }
}
