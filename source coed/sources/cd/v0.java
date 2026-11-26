package cd;

/* JADX INFO: loaded from: classes3.dex */
public final class v0 extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public w0 f5769a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public dd.n f5770b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public /* synthetic */ Object f5771c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ w0<Object> f5772d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f5773e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v0(w0 w0Var, ic.c cVar) {
        super(cVar);
        this.f5772d = w0Var;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.f5771c = obj;
        this.f5773e |= Integer.MIN_VALUE;
        return this.f5772d.a(this);
    }
}
