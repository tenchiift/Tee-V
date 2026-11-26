package oh;

import android.app.Activity;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes4.dex */
public final class l3 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f30421a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ og.a0.a f30422b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ h3 f30423c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Activity f30424d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ String f30425e;

    public l3(WeakReference weakReference, og.a0.a aVar, h3 h3Var, Activity activity, String str) {
        this.f30421a = weakReference;
        this.f30422b = aVar;
        this.f30423c = h3Var;
        this.f30424d = activity;
        this.f30425e = str;
    }

    @Override // java.lang.Runnable
    public final void run() {
        Activity activity;
        try {
            WeakReference weakReference = this.f30421a;
            if (weakReference == null || !((activity = (Activity) weakReference.get()) == null || activity.isFinishing())) {
                og.a0.a aVar = this.f30422b;
                Activity activity2 = this.f30424d;
                h3 h3Var = this.f30423c;
                if (aVar == null) {
                    h3Var.s(activity2, this.f30425e);
                } else {
                    h3Var.d();
                    new sh.a(aVar, null, new k3(h3Var), 6).m(activity2);
                }
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
