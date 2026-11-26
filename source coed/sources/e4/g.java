package e4;

/* JADX INFO: loaded from: classes.dex */
public final class g implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ long f22052a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f22053b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f22054c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ o f22055d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ long f22056e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ long f22057f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ long f22058g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ long f22059h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ h f22060i;

    public g(h hVar, long j, int i10, int i11, o oVar, long j10, long j11, long j12, long j13) {
        this.f22060i = hVar;
        this.f22052a = j;
        this.f22053b = i10;
        this.f22054c = i11;
        this.f22055d = oVar;
        this.f22056e = j10;
        this.f22057f = j11;
        this.f22058g = j12;
        this.f22059h = j13;
    }

    @Override // java.lang.Runnable
    public final void run() {
        h hVar = this.f22060i;
        hVar.j.l(hVar.f22062b, this.f22052a, this.f22053b, this.f22054c, this.f22055d, this.f22056e / 1000, this.f22057f / 1000, this.f22058g, this.f22059h);
    }
}
