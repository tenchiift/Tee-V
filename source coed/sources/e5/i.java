package e5;

import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class i implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ l.a f22206a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ boolean f22207b;

    public /* synthetic */ i(l.a aVar, boolean z10) {
        this.f22206a = aVar;
        this.f22207b = z10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        l lVar = this.f22206a.f22215b;
        int i10 = j0.f21513a;
        lVar.a(this.f22207b);
    }
}
