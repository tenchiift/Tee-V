package a5;

/* JADX INFO: loaded from: classes.dex */
public final class i implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f357a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ long f358b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ long f359c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ j f360d;

    public i(j jVar, int i10, long j, long j10) {
        this.f360d = jVar;
        this.f357a = i10;
        this.f358b = j;
        this.f359c = j10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f360d.f362b.g(this.f357a, this.f358b, this.f359c);
    }
}
