package a1;

/* JADX INFO: loaded from: classes.dex */
public final class y extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Object f246a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public r f247b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public zc.p f248c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public /* synthetic */ Object f249d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ r<Object> f250e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f251f;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y(r rVar, ic.c cVar) {
        super(cVar);
        this.f250e = rVar;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.f249d = obj;
        this.f251f |= Integer.MIN_VALUE;
        return r.b(this.f250e, null, this);
    }
}
