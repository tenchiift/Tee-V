package j$.util.stream;

/* JADX INFO: loaded from: classes2.dex */
public final class p5 extends g5 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f25251b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f25252c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ q5 f25253d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p5(q5 q5Var, m5 m5Var) {
        super(m5Var);
        this.f25253d = q5Var;
        this.f25251b = q5Var.f25261s;
        long j = q5Var.f25262t;
        this.f25252c = j < 0 ? Long.MAX_VALUE : j;
    }

    @Override // j$.util.stream.k5, j$.util.stream.m5
    public final void accept(int i10) {
        long j = this.f25251b;
        if (j != 0) {
            this.f25251b = j - 1;
            return;
        }
        long j10 = this.f25252c;
        if (j10 > 0) {
            this.f25252c = j10 - 1;
            this.f25121a.accept(i10);
        }
    }

    @Override // j$.util.stream.g5, j$.util.stream.m5
    public final void c(long j) {
        this.f25121a.c(w3.W(j, this.f25253d.f25261s, this.f25252c));
    }

    @Override // j$.util.stream.g5, j$.util.stream.m5
    public final boolean e() {
        return this.f25252c == 0 || this.f25121a.e();
    }
}
