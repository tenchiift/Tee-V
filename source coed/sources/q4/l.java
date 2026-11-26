package q4;

/* JADX INFO: loaded from: classes.dex */
public final class l implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ long f31248a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f31249b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f31250c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ e4.o f31251d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ long f31252e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ long f31253f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ long f31254g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ long f31255h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ p f31256i;

    public l(p pVar, long j, int i10, int i11, e4.o oVar, long j10, long j11, long j12, long j13) {
        this.f31256i = pVar;
        this.f31248a = j;
        this.f31249b = i10;
        this.f31250c = i11;
        this.f31251d = oVar;
        this.f31252e = j10;
        this.f31253f = j11;
        this.f31254g = j12;
        this.f31255h = j13;
    }

    @Override // java.lang.Runnable
    public final void run() {
        p pVar = this.f31256i;
        pVar.f31269h.l(pVar.f31266e, this.f31248a, this.f31249b, this.f31250c, this.f31251d, this.f31252e / 1000, this.f31253f / 1000, this.f31254g, this.f31255h);
    }
}
