package og;

/* JADX INFO: loaded from: classes4.dex */
public final class j0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ i0.a.e f30044a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.a0 f30045b;

    public j0(i0.a.e eVar, kotlin.jvm.internal.a0 a0Var) {
        this.f30044a = eVar;
        this.f30045b = a0Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            i0.a.e eVar = this.f30044a;
            Object obj = this.f30045b.f27018a;
            eVar.invoke(obj == null ? null : (i0) obj);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
