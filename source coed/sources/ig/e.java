package ig;

import ag.g0;

/* JADX INFO: loaded from: classes.dex */
public final class e implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ b f24581a;

    public e(b bVar) {
        this.f24581a = bVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f24581a.invoke();
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
