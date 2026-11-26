package ig;

import ag.g0;

/* JADX INFO: loaded from: classes.dex */
public final class c implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ pc.a f24579a;

    public c(pc.a aVar) {
        this.f24579a = aVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f24579a.invoke();
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
