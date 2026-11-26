package o7;

/* JADX INFO: loaded from: classes.dex */
public final class j implements o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ o f29691a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ n f29692b;

    public j(n nVar, o oVar) {
        this.f29692b = nVar;
        this.f29691a = oVar;
    }

    @Override // o7.o
    public final void a(long j) {
        o oVar = this.f29691a;
        if (oVar != null) {
            oVar.a(j);
        }
    }

    @Override // o7.o
    public final void e(Object obj, long j, int i10) {
        this.f29692b.f29697g = null;
        o oVar = this.f29691a;
        if (oVar != null) {
            oVar.e(obj, j, i10);
        }
    }
}
