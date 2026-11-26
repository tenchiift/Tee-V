package wh;

import android.app.Activity;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class x implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ boolean f36572a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ e f36573b;

    public x(boolean z10, e eVar) {
        this.f36572a = z10;
        this.f36573b = eVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            boolean z10 = this.f36572a;
            e eVar = this.f36573b;
            if (!z10) {
                boolean z11 = m1.f35931a;
                Activity activity = eVar.f36444a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred);
                ah.a.f(459561500672L, xa.j.f36808a);
                m1.B(activity, string, null);
            }
            eVar.b();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
