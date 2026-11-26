package ah;

import android.app.Activity;
import android.os.Build;
import com.applovin.impl.v8;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class f implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f784a;

    public /* synthetic */ f(int i10) {
        this.f784a = i10;
    }

    /* JADX WARN: Code duplicated, block: B:70:0x01c6  */
    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f784a;
        String[] strArr = xa.k.f36809a;
        boolean z10 = false;
        switch (i10) {
            case 0:
                cg.v.a aVar = (cg.v.a) obj;
                e2.f761a.getClass();
                ng.e eVarH = i0.h(e2.f765e, aVar.f5916f.f22876i);
                if (eVarH != null && eVarH.f29052k && eVarH.p() <= aVar.f5916f.f22874g) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 1:
                ((d1.a) obj).g();
                return cc.r.f5602a;
            case 2:
                return Boolean.valueOf(!((q5.a) obj).f986b);
            case 3:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                a.f(27865747816448L, strArr);
                ((d1.a) obj).getClass();
                return cc.r.f5602a;
            case 4:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.blacklist_afr_modes);
            case 5:
                return (String) vh.f1.C.getValue();
            case 6:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return com.applovin.impl.mediation.ads.d.c(R.string.rewind_speed, "…");
            case 7:
                kg.k kVar = (kg.k) obj;
                a.f(201674484350976L, strArr);
                new mg.h(kVar.f26826a, null, kVar.j, 12).f(true);
                return cc.r.f5602a;
            case 8:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.do_not_show)), new cc.j("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.enable)));
            case 9:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.codecs_hardware);
            case 10:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return com.applovin.impl.mediation.ads.d.c(R.string.cfg_tv_guide_transparency, "…");
            case 11:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.reload_on_new_channels);
            case 12:
                kg.k kVar2 = (kg.k) obj;
                if (!kVar2.f26833h) {
                    if (kVar2.f26832g) {
                        studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                        if (!studio.scillarium.ottnavigator.b.a.a().l()) {
                            z10 = true;
                        }
                    } else {
                        z10 = true;
                    }
                }
                return Boolean.valueOf(z10);
            case 13:
                a.f(149864293859328L, strArr);
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended_auto_start_last_channel);
                a.f(149881473728512L, strArr);
                return string;
            case 14:
                a.f(150766236991488L, strArr);
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_child_mode);
                a.f(150783416860672L, strArr);
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.parental_control);
                a.f(150852136337408L, strArr);
                return v8.d(string2, " (", string3, ")");
            case 15:
                a.f(151994597638144L, strArr);
                cc.n nVar = vh.p.f35950a;
                if (vh.p.g() && Build.VERSION.SDK_INT >= 26 && kg.v0.a.f26946i) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 16:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_external_services);
            case 17:
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                return a9.b.c(studio.scillarium.ottnavigator.b.a.a().getString(R.string.launcher_button), ": ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_sort_order));
            case 18:
                kg.k kVar3 = (kg.k) obj;
                final Activity activity = kVar3.f26826a;
                pc.a<cc.r> aVar2 = kVar3.j;
                cc.n nVar2 = vh.p.f35950a;
                List list = (List) vh.p.f35962n.getValue();
                String strC = kg.f3.P.c();
                final List listX = strC != null ? xc.n.X(strC, new String[]{","}, 0, 6) : dc.u.f21755a;
                lh.t tVar = new lh.t(activity, list, new v3(aVar2, 1), new j(19));
                ArrayList arrayList = new ArrayList();
                for (Object obj2 : list) {
                    if (listX.contains(((vh.p.a) obj2).f35963a)) {
                        arrayList.add(obj2);
                    }
                }
                tVar.b(arrayList, new pc.p() { // from class: kg.d1
                    @Override // pc.p
                    public final Object invoke(Object obj3, Object obj4) {
                        Collection collection = (Collection) obj4;
                        LinkedHashSet linkedHashSet = new LinkedHashSet();
                        linkedHashSet.addAll(listX);
                        Collection collection2 = (Collection) obj3;
                        ArrayList arrayList2 = new ArrayList(dc.m.O(collection2));
                        Iterator it = collection2.iterator();
                        while (it.hasNext()) {
                            arrayList2.add(((vh.p.a) it.next()).f35963a);
                        }
                        linkedHashSet.addAll(arrayList2);
                        Collection collection3 = collection;
                        ArrayList arrayList3 = new ArrayList(dc.m.O(collection3));
                        Iterator it2 = collection3.iterator();
                        while (it2.hasNext()) {
                            arrayList3.add(((vh.p.a) it2.next()).f35963a);
                        }
                        linkedHashSet.removeAll(dc.s.A0(arrayList3));
                        f3.P.e(dc.s.h0(linkedHashSet, ",", null, null, null, 62));
                        boolean z11 = vh.m1.f35931a;
                        studio.scillarium.ottnavigator.c cVarO = vh.m1.o(activity);
                        if (cVarO != null) {
                            studio.scillarium.ottnavigator.c.k0(cVarO, false, false, 3);
                        }
                        return cc.r.f5602a;
                    }
                });
                return cc.r.f5602a;
            case 19:
                return Boolean.valueOf(!((kg.k) obj).f26833h);
            case 20:
                studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.ensure_vpn_on_start);
            case 21:
                studio.scillarium.ottnavigator.b bVar14 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_section_lists);
            case 22:
                return new gg.a(55);
            case 23:
                kg.k kVar4 = (kg.k) obj;
                if (!kVar4.f26833h && !kVar4.f26832g) {
                    og.a0 a0Var = og.a0.f29882a;
                    if (og.a0.h()) {
                        z10 = true;
                    }
                }
                return Boolean.valueOf(z10);
            case 24:
                return 43;
            case 25:
                kg.n1.a((kg.k) obj);
                return cc.r.f5602a;
            case 26:
                studio.scillarium.ottnavigator.b bVar15 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_tv_guide);
            case 27:
                studio.scillarium.ottnavigator.b bVar16 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.delay_before_retrying_video_on_error);
            case 28:
                return 212;
            default:
                return 748;
        }
    }
}
