package cd;

/* JADX INFO: loaded from: classes3.dex */
public final class y implements e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.a0<Object> f5789a;

    public y(kotlin.jvm.internal.a0<Object> a0Var) {
        this.f5789a = a0Var;
    }

    @Override // cd.e
    public final Object emit(T t10, gc.d<? super cc.r> dVar) {
        kotlin.jvm.internal.a0<Object> a0Var = this.f5789a;
        if (a0Var.f27018a != dd.m.f21797a) {
            throw new IllegalArgumentException("Flow has more than one element");
        }
        a0Var.f27018a = t10;
        return cc.r.f5602a;
    }
}
