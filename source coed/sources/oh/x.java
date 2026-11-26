package oh;

import ah.l4;
import android.app.Activity;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class x implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30686a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ b0 f30687b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Activity f30688c;

    public /* synthetic */ x(b0 b0Var, Activity activity, int i10) {
        this.f30686a = i10;
        this.f30687b = b0Var;
        this.f30688c = activity;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f30686a;
        Activity activity = this.f30688c;
        b0 b0Var = this.f30687b;
        switch (i10) {
            case 0:
                ArrayList arrayList = new ArrayList();
                ah.e2.f761a.getClass();
                ah.e2.f765e.i(null, new ah.y(1, arrayList));
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                b0Var.p(activity, a9.b.c(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_channels), "/", studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_favorite)), dc.s.r0(arrayList, new g0()));
                break;
            default:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_categories), new ah.t2(4, b0Var, activity), 4);
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_unsorted), null, null, false, false, null, 1724, null, null, null, null, true, null, null, false, new l4(3, b0Var, activity), 63422);
                sh.h.d(hVar, a9.b.c(studio.scillarium.ottnavigator.b.a.a().getString(R.string.mass_hide_header), ", ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.channel_more_hide_desc)), null, null, false, false, null, 2154, null, null, null, null, false, null, null, false, new y(activity, b0Var), 65470);
                sh.h.d(hVar, a9.b.c(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_filters), ": ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_status_hidden)), null, null, false, false, null, 1742, null, null, null, null, false, null, null, false, new ig.a(3, b0Var, activity), 65470);
                ah.e2.f761a.getClass();
                List listJ = ah.i0.j(ah.e2.f765e, 5);
                if (!(listJ instanceof Collection) || !listJ.isEmpty()) {
                    Iterator it = listJ.iterator();
                    while (it.hasNext()) {
                        if (((ng.c) it.next()).p().f993g != null) {
                            studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                            sh.h.d(hVar, com.applovin.impl.mediation.ads.d.c(R.string.cfg_channel_manager_filters, ": folded"), null, null, false, false, null, 586, null, null, null, null, false, null, null, false, new jg.p0(3, b0Var, activity), 65470);
                            break;
                        }
                    }
                }
                hVar.g(activity);
                break;
        }
        return cc.r.f5602a;
    }
}
