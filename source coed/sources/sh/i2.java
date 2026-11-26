package sh;

import android.view.View;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes4.dex */
public final class i2 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f32901a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ h2 f32902b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ String f32903c;

    public i2(WeakReference weakReference, h2 h2Var, String str) {
        this.f32901a = weakReference;
        this.f32902b = h2Var;
        this.f32903c = str;
    }

    @Override // java.lang.Runnable
    public final void run() {
        View view;
        try {
            WeakReference weakReference = this.f32901a;
            if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                h2.a aVar = this.f32902b.f32872g;
                if (aVar == null) {
                    ah.a.f(137009456742400L, xa.k.f36809a);
                    aVar = null;
                }
                aVar.f32881h.setText(this.f32903c);
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
