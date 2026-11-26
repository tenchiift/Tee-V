package mg;

import ag.g0;

/* JADX INFO: loaded from: classes4.dex */
public final class i implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ h f28408a;

    public i(h hVar) {
        this.f28408a = hVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            pc.a<cc.r> aVar = this.f28408a.f28379e;
            if (aVar != null) {
                aVar.invoke();
            }
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
