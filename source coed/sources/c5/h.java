package c5;

/* JADX INFO: loaded from: classes.dex */
public final class h implements g {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f5011b = -9223372036854775807L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f5010a = -9223372036854775807L;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f5012c = false;

    public h() {
    }

    public h(int i10) {
    }

    @Override // c5.g
    public final void a(g1 g1Var, f1 f1Var) {
        g1Var.setPlaybackParameters(f1Var);
    }

    @Override // c5.g
    public final void b(g1 g1Var) {
        g1Var.i();
    }

    @Override // c5.g
    public final void c(g1 g1Var) {
        g1Var.j();
    }

    @Override // c5.g
    public final void d(g1 g1Var) {
        if (!this.f5012c) {
            g1Var.N();
            return;
        }
        if (k() && g1Var.f()) {
            long currentPosition = g1Var.getCurrentPosition() + this.f5011b;
            long duration = g1Var.getDuration();
            if (duration != -9223372036854775807L) {
                currentPosition = Math.min(currentPosition, duration);
            }
            g1Var.s(Math.max(currentPosition, 0L));
        }
    }

    @Override // c5.g
    public final void e(g1 g1Var, int i10) {
        g1Var.z(i10, -9223372036854775807L);
    }

    @Override // c5.g
    public final void f(g1 g1Var, boolean z10) {
        g1Var.m(z10);
    }

    @Override // c5.g
    public final void g(g1 g1Var) {
        g1Var.x();
    }

    @Override // c5.g
    public final boolean h() {
        return !this.f5012c || this.f5010a > 0;
    }

    @Override // c5.g
    public final void i(g1 g1Var) {
        if (!this.f5012c) {
            g1Var.O();
            return;
        }
        if (h() && g1Var.f()) {
            long currentPosition = g1Var.getCurrentPosition() + (-this.f5010a);
            long duration = g1Var.getDuration();
            if (duration != -9223372036854775807L) {
                currentPosition = Math.min(currentPosition, duration);
            }
            g1Var.s(Math.max(currentPosition, 0L));
        }
    }

    @Override // c5.g
    public final void j(g1 g1Var, int i10) {
        g1Var.u(i10);
    }

    @Override // c5.g
    public final boolean k() {
        return !this.f5012c || this.f5011b > 0;
    }
}
