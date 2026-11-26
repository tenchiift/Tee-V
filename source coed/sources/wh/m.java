package wh;

import android.app.Activity;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class m implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ e f36504a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f36505b;

    public m(e eVar, String str) {
        this.f36504a = eVar;
        this.f36505b = str;
    }

    @Override // java.lang.Runnable
    public final void run() {
        String string;
        e eVar = this.f36504a;
        try {
            boolean z10 = m1.f35931a;
            Activity activity = eVar.f36444a;
            String str = this.f36505b;
            String[] strArr = xa.j.f36808a;
            if (str == null) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.nothing_to_backup);
                ah.a.f(4294967296L, strArr);
            } else {
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred);
                ah.a.f(73014444032L, strArr);
            }
            m1.B(activity, string, null);
            eVar.b();
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
