package e4;

/* JADX INFO: loaded from: classes.dex */
public final class f implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ long f22045a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f22046b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f22047c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ o f22048d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ long f22049e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ long f22050f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ h f22051g;

    public f(h hVar, long j, int i10, int i11, o oVar, long j10, long j11) {
        this.f22051g = hVar;
        this.f22045a = j;
        this.f22046b = i10;
        this.f22047c = i11;
        this.f22048d = oVar;
        this.f22049e = j10;
        this.f22050f = j11;
    }

    @Override // java.lang.Runnable
    public final void run() {
        h hVar = this.f22051g;
        hVar.j.j(hVar.f22062b, this.f22045a, this.f22046b, this.f22047c, this.f22048d, this.f22049e / 1000, this.f22050f / 1000);
    }
}
