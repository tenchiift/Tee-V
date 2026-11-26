package wh;

import android.app.Activity;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class n implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ boolean f36510a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ e f36511b;

    public n(boolean z10, e eVar) {
        this.f36510a = z10;
        this.f36511b = eVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        e eVar = this.f36511b;
        Activity activity = eVar.f36444a;
        try {
            boolean z10 = this.f36510a;
            String[] strArr = xa.j.f36808a;
            if (z10) {
                boolean z11 = m1.f35931a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.action_complete);
                ah.a.f(210453397504L, strArr);
                m1.B(activity, string, null);
            } else {
                boolean z12 = m1.f35931a;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred);
                ah.a.f(141733920768L, strArr);
                m1.B(activity, string2, null);
            }
            eVar.b();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
