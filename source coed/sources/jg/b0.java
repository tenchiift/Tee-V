package jg;

import android.view.View;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes4.dex */
public final class b0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f25660a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ studio.scillarium.ottnavigator.c f25661b;

    public b0(WeakReference weakReference, studio.scillarium.ottnavigator.c cVar) {
        this.f25660a = weakReference;
        this.f25661b = cVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        View view;
        try {
            WeakReference weakReference = this.f25660a;
            if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                studio.scillarium.ottnavigator.c.V(this.f25661b);
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
