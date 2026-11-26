package b5;

/* JADX INFO: loaded from: classes.dex */
public final class d implements i4.l {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ long f4457b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ long f4458c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ e f4459d;

    public d(e eVar, long j, long j10) {
        this.f4459d = eVar;
        this.f4457b = j;
        this.f4458c = j10;
    }

    @Override // i4.l
    public final boolean c() {
        return true;
    }

    @Override // i4.l
    public final long h(long j) {
        long j10 = (j * this.f4457b) / 1000000;
        e eVar = this.f4459d;
        return this.f4458c + eVar.f4461b[r.c(eVar.f4460a, j10, true)];
    }
}
