package ah;

import android.app.Activity;
import studio.scillarium.ottnavigator.MainActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class o0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Activity f941a;

    public o0(Activity activity) {
        this.f941a = activity;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            Activity activity = this.f941a;
            if (!(activity instanceof MainActivity)) {
                activity.finish();
                return;
            }
            studio.scillarium.ottnavigator.c cVarP = ((MainActivity) activity).p();
            if (cVarP != null) {
                cVarP.h0();
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
