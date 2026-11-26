package q4;

/* JADX INFO: loaded from: classes.dex */
public final class o implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ e4.o f31259a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ long f31260b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ p f31261c;

    public o(p pVar, e4.o oVar, long j) {
        this.f31261c = pVar;
        this.f31259a = oVar;
        this.f31260b = j;
    }

    @Override // java.lang.Runnable
    public final void run() {
        p pVar = this.f31261c;
        pVar.f31269h.h(pVar.f31266e, this.f31259a, 0, this.f31260b / 1000);
    }
}
