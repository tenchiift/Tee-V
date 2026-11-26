package d3;

/* JADX INFO: loaded from: classes.dex */
public final class j extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public k f21372a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public i f21373b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public /* synthetic */ Object f21374c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ k f21375d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21376e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(k kVar, ic.c cVar) {
        super(cVar);
        this.f21375d = kVar;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.f21374c = obj;
        this.f21376e |= Integer.MIN_VALUE;
        return this.f21375d.c(null, this);
    }
}
