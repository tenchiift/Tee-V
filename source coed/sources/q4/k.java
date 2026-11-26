package q4;

/* JADX INFO: loaded from: classes.dex */
public final class k implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ long f31241a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f31242b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f31243c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ e4.o f31244d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ long f31245e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ long f31246f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ p f31247g;

    public k(p pVar, long j, int i10, int i11, e4.o oVar, long j10, long j11) {
        this.f31247g = pVar;
        this.f31241a = j;
        this.f31242b = i10;
        this.f31243c = i11;
        this.f31244d = oVar;
        this.f31245e = j10;
        this.f31246f = j11;
    }

    @Override // java.lang.Runnable
    public final void run() {
        p pVar = this.f31247g;
        pVar.f31269h.j(pVar.f31266e, this.f31241a, this.f31242b, this.f31243c, this.f31244d, this.f31245e / 1000, this.f31246f / 1000);
    }
}
