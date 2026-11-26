package zc;

/* JADX INFO: loaded from: classes3.dex */
public abstract class w0 extends y {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long f37567a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f37568b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public dc.i<p0<?>> f37569c;

    @Override // zc.y
    public final y S(int i10) {
        androidx.appcompat.widget.i.f(1);
        return this;
    }

    public final void T(boolean z10) {
        long j = this.f37567a - (z10 ? 4294967296L : 1L);
        this.f37567a = j;
        if (j <= 0 && this.f37568b) {
            shutdown();
        }
    }

    public final void U(p0<?> p0Var) {
        dc.i<p0<?>> iVar = this.f37569c;
        if (iVar == null) {
            iVar = new dc.i();
            this.f37569c = iVar;
        }
        iVar.addLast(p0Var);
    }

    public final void V(boolean z10) {
        this.f37567a = (z10 ? 4294967296L : 1L) + this.f37567a;
        if (z10) {
            return;
        }
        this.f37568b = true;
    }

    public long W() {
        return !X() ? Long.MAX_VALUE : 0L;
    }

    public final boolean X() {
        dc.i<p0<?>> iVar = this.f37569c;
        if (iVar == null) {
            return false;
        }
        p0 p0Var = (p0) (iVar.isEmpty() ? null : iVar.removeFirst());
        if (p0Var == null) {
            return false;
        }
        p0Var.run();
        return true;
    }

    public void shutdown() {
    }
}
