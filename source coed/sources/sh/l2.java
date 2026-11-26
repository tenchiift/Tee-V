package sh;

import android.view.View;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes4.dex */
public final class l2 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f33001a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ h2 f33002b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ fg.c f33003c;

    public l2(WeakReference weakReference, h2 h2Var, fg.c cVar) {
        this.f33001a = weakReference;
        this.f33002b = h2Var;
        this.f33003c = cVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        View view;
        try {
            WeakReference weakReference = this.f33001a;
            if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                h2.a aVar = this.f33002b.f32872g;
                if (aVar == null) {
                    ah.a.f(137189845368832L, xa.k.f36809a);
                    aVar = null;
                }
                aVar.f32881h.setText(this.f33003c.f22868a);
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
