package oh;

import ah.b5;
import ah.c5;
import android.app.Activity;
import com.applovin.impl.v8;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class w implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30668a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ b0 f30669b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Activity f30670c;

    public /* synthetic */ w(b0 b0Var, Activity activity, int i10) {
        this.f30668a = i10;
        this.f30669b = b0Var;
        this.f30670c = activity;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f30668a;
        int i11 = 4;
        Activity activity = this.f30670c;
        b0 b0Var = this.f30669b;
        switch (i10) {
            case 0:
                ArrayList arrayList = new ArrayList();
                ah.e2.f761a.getClass();
                ah.e2.f765e.i(null, new jg.f(arrayList, i11));
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                b0Var.p(activity, a9.b.c(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_channels), "/", studio.scillarium.ottnavigator.b.a.a().getString(R.string.access_restricted)), dc.s.r0(arrayList, new ah.k3(3)));
                break;
            default:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager), b0Var.f30134e, 4);
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_categories), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new x(b0Var, activity, 1), 65534);
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_channels), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new b5(7, b0Var, activity), 65534);
                hVar.i(studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended));
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.clear_data_not_currently_used), null, null, false, true, new gg.a(85), null, null, null, null, null, false, null, null, false, new bg.c(11), 65486);
                sh.h.d(hVar, v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.restore_original_state), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_all_channels), ")"), null, null, false, false, new gg.a(67), null, null, null, null, null, false, null, null, false, new c5(activity, 5), 65502);
                hVar.g(activity);
                break;
        }
        return cc.r.f5602a;
    }
}
