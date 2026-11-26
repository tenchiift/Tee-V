package j$.util.stream;

/* JADX INFO: loaded from: classes2.dex */
public final class t5 extends f5 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f25300b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f25301c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ u5 f25302d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t5(u5 u5Var, m5 m5Var) {
        super(m5Var);
        this.f25302d = u5Var;
        this.f25300b = u5Var.f25313s;
        long j = u5Var.f25314t;
        this.f25301c = j < 0 ? Long.MAX_VALUE : j;
    }

    @Override // j$.util.stream.j5, java.util.function.DoubleConsumer
    public final void accept(double d10) {
        long j = this.f25300b;
        if (j != 0) {
            this.f25300b = j - 1;
            return;
        }
        long j10 = this.f25301c;
        if (j10 > 0) {
            this.f25301c = j10 - 1;
            this.f25108a.accept(d10);
        }
    }

    @Override // j$.util.stream.f5, j$.util.stream.m5
    public final void c(long j) {
        this.f25108a.c(w3.W(j, this.f25302d.f25313s, this.f25301c));
    }

    @Override // j$.util.stream.f5, j$.util.stream.m5
    public final boolean e() {
        return this.f25301c == 0 || this.f25108a.e();
    }
}
