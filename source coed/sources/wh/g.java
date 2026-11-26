package wh;

import android.app.Activity;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class g implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ String f36461a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ sh.x f36462b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ e f36463c;

    public g(String str, sh.x xVar, e eVar) {
        this.f36461a = str;
        this.f36462b = xVar;
        this.f36463c = eVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        e eVar = this.f36463c;
        Activity activity = eVar.f36444a;
        try {
            String str = this.f36461a;
            sh.x xVar = this.f36462b;
            if (str != null) {
                new mg.h(activity, null, new f(eVar), 14).c(activity, null, str, xVar);
                return;
            }
            xVar.b();
            boolean z10 = m1.f35931a;
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred);
            ah.a.f(4363686772736L, xa.j.f36808a);
            m1.B(activity, string, null);
            eVar.b();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
