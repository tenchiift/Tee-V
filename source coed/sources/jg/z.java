package jg;

import android.view.View;
import androidx.fragment.app.FragmentActivity;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes4.dex */
public final class z implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f25822a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ studio.scillarium.ottnavigator.c f25823b;

    public z(WeakReference weakReference, studio.scillarium.ottnavigator.c cVar) {
        this.f25822a = weakReference;
        this.f25823b = cVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        View view;
        try {
            WeakReference weakReference = this.f25822a;
            if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                try {
                    ag.w wVar = vf.a.f35505a;
                    studio.scillarium.ottnavigator.c cVar = this.f25823b;
                    studio.scillarium.ottnavigator.c.d dVar = cVar.f33476f0;
                    if (dVar == null) {
                        dVar = null;
                    }
                    View view2 = dVar.f33515n;
                    FragmentActivity fragmentActivityK = cVar.K();
                    vf.a.f35508d.getClass();
                    vf.a.f35505a.k(view2, fragmentActivityK, true);
                    cc.r rVar = cc.r.f5602a;
                } catch (IllegalStateException unused) {
                }
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
