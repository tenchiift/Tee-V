package og;

import android.app.Activity;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes4.dex */
public final class n0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f30076a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ i0 f30077b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ long f30078c;

    public n0(WeakReference weakReference, i0 i0Var, long j) {
        this.f30076a = weakReference;
        this.f30077b = i0Var;
        this.f30078c = j;
    }

    @Override // java.lang.Runnable
    public final void run() {
        Activity activity;
        try {
            WeakReference weakReference = this.f30076a;
            if (weakReference != null && ((activity = (Activity) weakReference.get()) == null || activity.isFinishing())) {
                return;
            }
            cc.n nVar = ag.g0.f588c;
            this.f30077b.f29996a.f29189a.G(this.f30078c);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
