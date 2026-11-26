package jg;

import android.view.View;
import java.lang.ref.WeakReference;
import kg.g3;
import studio.scillarium.ottnavigator.PlayerActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class m0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f25723a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ PlayerActivity f25724b;

    public m0(WeakReference weakReference, PlayerActivity playerActivity) {
        this.f25723a = weakReference;
        this.f25724b = playerActivity;
    }

    @Override // java.lang.Runnable
    public final void run() {
        View view;
        PlayerActivity playerActivity = this.f25724b;
        try {
            WeakReference weakReference = this.f25723a;
            if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                PlayerActivity.q(playerActivity, true);
                if (g3.W1.l(true)) {
                    return;
                }
                cc.n nVar = ag.g0.f588c;
                playerActivity.f33400n = System.currentTimeMillis() + ag.g0.f586a;
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
