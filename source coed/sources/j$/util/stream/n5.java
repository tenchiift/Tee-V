package j$.util.stream;

/* JADX INFO: loaded from: classes2.dex */
public final class n5 extends i5 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f25220b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f25221c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ o5 f25222d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n5(o5 o5Var, m5 m5Var) {
        super(m5Var);
        this.f25222d = o5Var;
        this.f25220b = o5Var.f25239s;
        long j = o5Var.f25240t;
        this.f25221c = j < 0 ? Long.MAX_VALUE : j;
    }

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public final void n(Object obj) {
        long j = this.f25220b;
        if (j != 0) {
            this.f25220b = j - 1;
            return;
        }
        long j10 = this.f25221c;
        if (j10 > 0) {
            this.f25221c = j10 - 1;
            this.f25141a.n(obj);
        }
    }

    @Override // j$.util.stream.i5, j$.util.stream.m5
    public final void c(long j) {
        this.f25141a.c(w3.W(j, this.f25222d.f25239s, this.f25221c));
    }

    @Override // j$.util.stream.i5, j$.util.stream.m5
    public final boolean e() {
        return this.f25221c == 0 || this.f25141a.e();
    }
}
