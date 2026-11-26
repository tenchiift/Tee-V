package j$.util.stream;

/* JADX INFO: loaded from: classes2.dex */
public final class r5 extends h5 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f25268b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f25269c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ s5 f25270d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r5(s5 s5Var, m5 m5Var) {
        super(m5Var);
        this.f25270d = s5Var;
        this.f25268b = s5Var.f25288s;
        long j = s5Var.f25289t;
        this.f25269c = j < 0 ? Long.MAX_VALUE : j;
    }

    @Override // j$.util.stream.l5, j$.util.stream.m5
    public final void accept(long j) {
        long j10 = this.f25268b;
        if (j10 != 0) {
            this.f25268b = j10 - 1;
            return;
        }
        long j11 = this.f25269c;
        if (j11 > 0) {
            this.f25269c = j11 - 1;
            this.f25130a.accept(j);
        }
    }

    @Override // j$.util.stream.h5, j$.util.stream.m5
    public final void c(long j) {
        this.f25130a.c(w3.W(j, this.f25270d.f25288s, this.f25269c));
    }

    @Override // j$.util.stream.h5, j$.util.stream.m5
    public final boolean e() {
        return this.f25269c == 0 || this.f25130a.e();
    }
}
