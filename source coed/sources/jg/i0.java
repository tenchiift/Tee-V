package jg;

import android.view.View;
import studio.scillarium.ottnavigator.PlayerActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class i0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ PlayerActivity f25693a;

    public i0(PlayerActivity playerActivity) {
        this.f25693a = playerActivity;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            View view = this.f25693a.f33408w;
            if (view != null) {
                view.setVisibility(0);
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
