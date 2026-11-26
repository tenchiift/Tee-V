package sh;

import android.app.Activity;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ng.h f33210a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Activity f33211b;

    public r(ng.h hVar, Activity activity) {
        this.f33210a = hVar;
        this.f33211b = activity;
    }

    public final void a() {
        h hVar = new h(this.f33210a.r(), (pc.a) null, 4);
        h.h(hVar, androidx.appcompat.app.s.f(vh.j1.c(this.f33210a.u()), " ", vh.j1.f(this.f33210a.u(), vh.j1.f35898a), aw.ky, vh.j1.f(this.f33210a.v(), vh.j1.f35898a)), null, 2);
        long jV = this.f33210a.v();
        cc.n nVar = ag.g0.f588c;
        if (jV > System.currentTimeMillis() + ag.g0.f586a) {
            ah.e2.f761a.getClass();
            if (ah.e2.f767g.f(this.f33210a.A())) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.future_show_sheet_add_wl_title), null, null, false, false, null, null, null, null, null, Boolean.TRUE, false, null, null, false, new dh.g(this, 12), 64510);
            } else {
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.future_show_sheet_add_wl_title);
                Boolean bool = Boolean.FALSE;
                h.d(hVar, string, null, null, false, false, null, null, null, null, null, bool, false, null, null, false, new dh.h(this, 13), 64510);
                h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.future_show_sheet_autoswitch_wl), null, null, false, true, null, null, null, null, null, bool, false, null, null, false, new dh.i(this, 11), 64494);
            }
        }
        og.a0 a0Var = og.a0.f29882a;
        if (og.a0.f()) {
            studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
            h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.future_show_sheet_search_title), null, null, false, false, null, 840, null, null, null, null, false, null, null, false, new ah.p1(this, 13), 65470);
        }
        if (og.a0.f() && !studio.scillarium.ottnavigator.a.f33453f) {
            studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
            h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.show_menu_add_to_cont_watching), null, null, false, true, null, 1676, null, null, null, null, false, null, null, false, new ah.q1(this, 8), 65454);
        }
        hVar.g(this.f33211b);
    }
}
