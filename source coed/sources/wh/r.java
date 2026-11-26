package wh;

import android.app.Activity;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class r implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ e f36528a;

    public r(e eVar) {
        this.f36528a = eVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        e eVar = this.f36528a;
        try {
            boolean z10 = m1.f35931a;
            Activity activity = eVar.f36444a;
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred);
            ah.a.f(4844723109888L, xa.j.f36808a);
            m1.B(activity, string, null);
            eVar.b();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
