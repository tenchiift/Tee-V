package lh;

/* JADX INFO: loaded from: classes4.dex */
public final class z extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public /* synthetic */ Object f27994a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ a0 f27995b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f27996c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(a0 a0Var, ic.c cVar) {
        super(cVar);
        this.f27995b = a0Var;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.f27994a = obj;
        this.f27996c |= Integer.MIN_VALUE;
        return this.f27995b.a(null, this);
    }
}
