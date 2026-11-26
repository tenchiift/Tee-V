package jg;

import android.view.View;
import java.lang.ref.WeakReference;
import studio.scillarium.ottnavigator.PlayerActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class l0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f25717a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ PlayerActivity f25718b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ boolean f25719c;

    public l0(WeakReference weakReference, PlayerActivity playerActivity, boolean z10) {
        this.f25717a = weakReference;
        this.f25718b = playerActivity;
        this.f25719c = z10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        View view;
        try {
            WeakReference weakReference = this.f25717a;
            if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                PlayerActivity.q(this.f25718b, this.f25719c);
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
