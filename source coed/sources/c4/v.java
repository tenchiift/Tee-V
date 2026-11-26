package c4;

/* JADX INFO: loaded from: classes.dex */
public final class v implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ String f4856a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ long f4857b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ long f4858c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ w f4859d;

    public v(w wVar, String str, long j, long j10) {
        this.f4859d = wVar;
        this.f4856a = str;
        this.f4857b = j;
        this.f4858c = j10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f4859d.f4865n.c(this.f4857b, this.f4858c, this.f4856a);
    }
}
