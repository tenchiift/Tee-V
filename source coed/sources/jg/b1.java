package jg;

import android.view.View;
import java.lang.ref.WeakReference;
import studio.scillarium.ottnavigator.StudioActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class b1 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f25662a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ StudioActivity f25663b;

    public b1(WeakReference weakReference, StudioActivity studioActivity) {
        this.f25662a = weakReference;
        this.f25663b = studioActivity;
    }

    @Override // java.lang.Runnable
    public final void run() {
        StudioActivity studioActivity = this.f25663b;
        try {
            View view = (View) this.f25662a.get();
            if (view != null && view.isAttachedToWindow()) {
                studioActivity.t();
                studioActivity.w();
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
