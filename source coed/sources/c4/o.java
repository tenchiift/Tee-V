package c4;

/* JADX INFO: loaded from: classes.dex */
public final class o implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d4.b.e f4840a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ r f4841b;

    public o(r rVar, d4.b.e eVar) {
        this.f4841b = rVar;
        this.f4840a = eVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f4841b.T.r(this.f4840a);
    }
}
