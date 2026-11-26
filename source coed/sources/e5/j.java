package e5;

import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class j implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ l.a f22208a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f22209b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ long f22210c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ long f22211d;

    public /* synthetic */ j(l.a aVar, String str, long j, long j10) {
        this.f22208a = aVar;
        this.f22209b = str;
        this.f22210c = j;
        this.f22211d = j10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        l lVar = this.f22208a.f22215b;
        int i10 = j0.f21513a;
        lVar.D(this.f22210c, this.f22211d, this.f22209b);
    }
}
