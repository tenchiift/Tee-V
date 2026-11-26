package sh;

import android.app.Activity;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes4.dex */
public final class a4 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f32698a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ pc.l f32699b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f32700c;

    public a4(WeakReference weakReference, pc.l lVar, Object obj) {
        this.f32698a = weakReference;
        this.f32699b = lVar;
        this.f32700c = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        Activity activity;
        try {
            WeakReference weakReference = this.f32698a;
            if (weakReference != null && ((activity = (Activity) weakReference.get()) == null || activity.isFinishing())) {
                return;
            }
            this.f32699b.invoke(this.f32700c);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
