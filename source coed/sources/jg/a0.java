package jg;

import android.view.View;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes4.dex */
public final class a0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f25654a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ studio.scillarium.ottnavigator.c f25655b;

    public a0(WeakReference weakReference, studio.scillarium.ottnavigator.c cVar) {
        this.f25654a = weakReference;
        this.f25655b = cVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        View view;
        try {
            WeakReference weakReference = this.f25654a;
            if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                this.f25655b.h0();
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
