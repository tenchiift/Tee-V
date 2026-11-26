package e5;

import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class h implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ l.a f22202a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f22203b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ long f22204c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ long f22205d;

    public /* synthetic */ h(l.a aVar, int i10, long j, long j10) {
        this.f22202a = aVar;
        this.f22203b = i10;
        this.f22204c = j;
        this.f22205d = j10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        l lVar = this.f22202a.f22215b;
        int i10 = j0.f21513a;
        lVar.W(this.f22203b, this.f22204c, this.f22205d);
    }
}
