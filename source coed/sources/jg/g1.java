package jg;

import android.view.SurfaceView;

/* JADX INFO: loaded from: classes4.dex */
public final class g1 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ j1 f25682a;

    public g1(j1 j1Var) {
        this.f25682a = j1Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            SurfaceView surfaceView = this.f25682a.Z;
            if (surfaceView != null) {
                surfaceView.setAlpha(1.0f);
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
