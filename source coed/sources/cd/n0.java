package cd;

/* JADX INFO: loaded from: classes3.dex */
public final class n0 extends dd.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long f5703a = -1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public zc.i f5704b;

    @Override // dd.d
    public final boolean a(dd.b bVar) {
        k0 k0Var = (k0) bVar;
        if (this.f5703a >= 0) {
            return false;
        }
        long j = k0Var.f5672h;
        if (j < k0Var.f5673i) {
            k0Var.f5673i = j;
        }
        this.f5703a = j;
        return true;
    }

    @Override // dd.d
    public final gc.d[] b(dd.b bVar) {
        long j = this.f5703a;
        this.f5703a = -1L;
        this.f5704b = null;
        return ((k0) bVar).s(j);
    }
}
