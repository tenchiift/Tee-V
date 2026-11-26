package c4;

/* JADX INFO: loaded from: classes.dex */
public final class p implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d4.b.f f4842a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ r f4843b;

    public p(r rVar, d4.b.f fVar) {
        this.f4843b = rVar;
        this.f4842a = fVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f4843b.T.m(this.f4842a);
    }
}
