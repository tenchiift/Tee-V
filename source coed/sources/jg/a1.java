package jg;

import android.view.View;
import java.lang.ref.WeakReference;
import studio.scillarium.ottnavigator.StudioActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class a1 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f25656a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ StudioActivity f25657b;

    public a1(WeakReference weakReference, StudioActivity studioActivity) {
        this.f25656a = weakReference;
        this.f25657b = studioActivity;
    }

    @Override // java.lang.Runnable
    public final void run() {
        StudioActivity studioActivity = this.f25657b;
        try {
            View view = (View) this.f25656a.get();
            if (view != null && view.isAttachedToWindow()) {
                studioActivity.t();
                studioActivity.w();
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
