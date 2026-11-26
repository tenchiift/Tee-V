package vh;

import android.app.Activity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class i implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Activity f35889a;

    public i(Activity activity) {
        this.f35889a = activity;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            boolean z10 = m1.f35931a;
            Activity activity = this.f35889a;
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            m1.B(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred), null);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
