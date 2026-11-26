package c4;

/* JADX INFO: loaded from: classes.dex */
public final class t implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ w.a f4852a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ w f4853b;

    public t(w wVar, w.a aVar) {
        this.f4853b = wVar;
        this.f4852a = aVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f4853b.f4865n.d(this.f4852a);
    }
}
