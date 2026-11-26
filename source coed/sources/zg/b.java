package zg;

import ag.g0;

/* JADX INFO: loaded from: classes4.dex */
public final class b implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ c f37666a;

    public b(c cVar) {
        this.f37666a = cVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f37666a.f29996a.f29189a.z();
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
