package c4;

/* JADX INFO: loaded from: classes.dex */
public final class q implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4844a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ long f4845b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ long f4846c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ r f4847d;

    public q(r rVar, int i10, long j, long j10) {
        this.f4847d = rVar;
        this.f4844a = i10;
        this.f4845b = j;
        this.f4846c = j10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f4847d.T.o(this.f4844a, this.f4845b, this.f4846c);
    }
}
