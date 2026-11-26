package sh;

import android.app.Activity;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class g2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f32793a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final pc.a<cc.r> f32794b;

    public g2(Activity activity, pc.a<cc.r> aVar) {
        this.f32793a = activity;
        this.f32794b = aVar;
        a();
    }

    public final void a() {
        int i10;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        boolean zL = studio.scillarium.ottnavigator.b.a.a().l();
        Activity activity = this.f32793a;
        pc.a aVar = null;
        if (!zL) {
            boolean z10 = vh.m1.f35931a;
            a3.c.e(R.string.feature_requires_premium, activity, null);
            return;
        }
        ah.e2.f761a.getClass();
        List listL = ah.i0.l(ah.e2.f765e, null, false, 51);
        ah.e2.f764d.getClass();
        int[] iArrF = ah.p2.f();
        h hVar = new h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_qs_provider), aVar, 6);
        h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_qs_provider_all), listL.size() + " " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.browse_description_header_live) + "\n" + dc.s.h0(og.a0.f29884c, " + ", null, null, new lh.m(7), 30), null, false, false, null, 1724, null, null, null, iArrF.length == 0 ? Boolean.TRUE : null, false, null, null, false, new ch.f(this, 15), 64444);
        if (og.a0.f29884c.size() > 2) {
            h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_qs_provider_multiple), null, null, false, false, null, 1156, null, null, null, null, false, null, null, false, new dh.g(this, 14), 65470);
        }
        for (og.a0.a aVar2 : og.a0.f29884c) {
            String str = aVar2.f29889d;
            boolean zS = dc.k.s(aVar2.f29886a, iArrF);
            List list = listL;
            if ((list instanceof Collection) && list.isEmpty()) {
                i10 = 0;
            } else {
                Iterator it = list.iterator();
                i10 = 0;
                while (it.hasNext()) {
                    if (((ng.e) it.next()).f29054m == aVar2.f29886a && (i10 = i10 + 1) < 0) {
                        dc.l.M();
                        throw null;
                    }
                }
            }
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            h.d(hVar, str, androidx.appcompat.widget.z.e(i10, " ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.browse_description_header_live)), null, false, false, null, null, null, null, null, Boolean.valueOf(zS), false, null, null, false, new jg.p0(7, aVar2, this), 64508);
        }
        studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
        hVar.i(studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings));
        int i11 = 16;
        h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_qs_keep_fav), null, new t1(2), false, false, null, null, null, null, null, Boolean.valueOf(kg.f3.f26606d.a()), false, null, null, false, new ah.a3(i11), 64506);
        if (!studio.scillarium.ottnavigator.a.f33453f) {
            kg.g3 g3Var = kg.g3.S2;
            if (g3Var.l(true)) {
                h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_qs_provider_cfg), null, new ch.j(this, 5), false, false, null, null, null, null, null, Boolean.valueOf(g3Var.l(true)), false, null, null, false, new ah.r1(i11), 64506);
            }
        }
        hVar.g(activity);
    }
}
