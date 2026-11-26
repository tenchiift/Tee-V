package vh;

import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class j0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ h0.c f35896a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ CopyOnWriteArrayList f35897b;

    public j0(h0.c cVar, CopyOnWriteArrayList copyOnWriteArrayList) {
        this.f35896a = cVar;
        this.f35897b = copyOnWriteArrayList;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f35896a.a(this.f35897b);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
