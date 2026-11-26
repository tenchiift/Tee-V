package e4;

/* JADX INFO: loaded from: classes.dex */
public final class k implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ o f22087a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f22088b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ long f22089c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ h f22090d;

    public k(h hVar, o oVar, int i10, long j) {
        this.f22090d = hVar;
        this.f22087a = oVar;
        this.f22088b = i10;
        this.f22089c = j;
    }

    @Override // java.lang.Runnable
    public final void run() {
        h hVar = this.f22090d;
        hVar.j.h(hVar.f22062b, this.f22087a, this.f22088b, this.f22089c / 1000);
    }
}
