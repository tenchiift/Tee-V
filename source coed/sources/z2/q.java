package z2;

/* JADX INFO: loaded from: classes.dex */
public final class q extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public /* synthetic */ Object f37325a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ p f37326b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f37327c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(p pVar, ic.c cVar) {
        super(cVar);
        this.f37326b = pVar;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.f37325a = obj;
        this.f37327c |= Integer.MIN_VALUE;
        return this.f37326b.d(null, this);
    }
}
