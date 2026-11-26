package e5;

import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class k implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ l.a f22212a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ long f22213b;

    public /* synthetic */ k(l.a aVar, long j) {
        this.f22212a = aVar;
        this.f22213b = j;
    }

    @Override // java.lang.Runnable
    public final void run() {
        l lVar = this.f22212a.f22215b;
        int i10 = j0.f21513a;
        lVar.y(this.f22213b);
    }
}
