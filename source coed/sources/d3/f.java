package d3;

/* JADX INFO: loaded from: classes.dex */
public final class f extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public a f21348a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public k f21349b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public /* synthetic */ Object f21350c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ a f21351d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21352e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(a aVar, ic.c cVar) {
        super(cVar);
        this.f21351d = aVar;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.f21350c = obj;
        this.f21352e |= Integer.MIN_VALUE;
        return this.f21351d.a(null, this);
    }
}
