package wh;

import android.app.Activity;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class j implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ boolean f36482a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ e f36483b;

    public j(boolean z10, e eVar) {
        this.f36482a = z10;
        this.f36483b = eVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            boolean z10 = this.f36482a;
            e eVar = this.f36483b;
            if (!z10) {
                boolean z11 = m1.f35931a;
                Activity activity = eVar.f36444a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred);
                ah.a.f(390842023936L, xa.j.f36808a);
                m1.B(activity, string, null);
            }
            eVar.b();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
