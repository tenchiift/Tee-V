package zc;

/* JADX INFO: loaded from: classes3.dex */
public final class f2 extends ed.w implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f37494e;

    public f2(long j, ic.c cVar) {
        super(cVar, cVar.getContext());
        this.f37494e = j;
    }

    @Override // zc.p1
    public final String a0() {
        return super.a0() + "(timeMillis=" + this.f37494e + ')';
    }

    /* JADX WARN: Code duplicated, block: B:10:0x001f  */
    @Override // java.lang.Runnable
    public final void run() {
        String strE;
        l0 l0VarB = m0.b(this.f37465c);
        n0 n0Var = l0VarB instanceof n0 ? (n0) l0VarB : null;
        long j = this.f37494e;
        if (n0Var != null) {
            int i10 = yc.b.f37161d;
            androidx.appcompat.widget.i.s(j, yc.d.MILLISECONDS);
            strE = n0Var.b();
            if (strE == null) {
                strE = androidx.appcompat.app.s.e("Timed out waiting for ", j, " ms");
            }
        } else {
            strE = androidx.appcompat.app.s.e("Timed out waiting for ", j, " ms");
        }
        C(new e2(strE, this));
    }
}
