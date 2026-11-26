package a1;

/* JADX INFO: loaded from: classes.dex */
public final class a0 extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Object f137a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f138b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f139c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public kotlin.jvm.internal.a0 f140d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public r f141e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public /* synthetic */ Object f142f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ b0 f143g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f144h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a0(b0 b0Var, ic.c cVar) {
        super(cVar);
        this.f143g = b0Var;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.f142f = obj;
        this.f144h |= Integer.MIN_VALUE;
        return this.f143g.a(null, this);
    }
}
