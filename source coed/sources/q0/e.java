package q0;

/* JADX INFO: loaded from: classes.dex */
public final class e implements s0.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ a f31103a;

    public e(a aVar) {
        this.f31103a = aVar;
    }

    @Override // s0.b
    public final void accept(Object obj) {
        h.a aVar = (h.a) obj;
        if (aVar == null) {
            aVar = new h.a(-3);
        }
        this.f31103a.a(aVar);
    }
}
