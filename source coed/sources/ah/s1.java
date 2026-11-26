package ah;

import android.app.Activity;
import android.content.Intent;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class s1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1010a;

    public /* synthetic */ s1(int i10) {
        this.f1010a = i10;
    }

    /* JADX WARN: Code duplicated, block: B:66:0x02f9  */
    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean z10;
        String strB;
        int i10 = this.f1010a;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                return Boolean.valueOf(((ng.e) obj).f29057p > 0);
            case 1:
                return Boolean.TRUE;
            case 2:
                ng.e eVar = (ng.e) obj;
                oe.a aVarA = oe.g.a();
                try {
                    ag.n nVar = new ag.n(aVarA);
                    nVar.c((byte) 2);
                    mg.v.a(nVar, eVar);
                    byte[] bArrF = aVarA.F();
                    aVarA.close();
                    cg.l.f5871g.a(new cg.w((fg.c) null, (Map) null, new cg.s(bArrF), 7));
                    return cc.r.f5602a;
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(aVarA, th2);
                        throw th3;
                    }
                }
            case 3:
                return Boolean.valueOf(((cg.z) obj).f5927b);
            case 4:
                a.f(34849364639744L, strArr);
                return ag.h0.E((String) obj);
            case 5:
                return 1488;
            case 6:
                boolean z11 = vh.m1.f35931a;
                return Boolean.valueOf(vh.m1.n());
            case 7:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return com.applovin.impl.mediation.ads.d.c(R.string.show_preview_on_seek, ". 2131952560");
            case 8:
                a.f(203615809568768L, strArr);
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.save_load_to_user_url);
                a.f(203632989437952L, strArr);
                return string.concat(" (API)");
            case 9:
                kg.k kVar = (kg.k) obj;
                a.f(202786880880640L, strArr);
                Intent intent = new Intent(a.f(202804060749824L, strArr));
                intent.addCategory(a.f(202958679572480L, strArr));
                intent.setType(a.f(203100413493248L, strArr));
                intent.setFlags(65);
                try {
                    kVar.f26826a.startActivityForResult(intent, 1013);
                    break;
                } catch (Exception unused) {
                    boolean z12 = vh.m1.f35931a;
                    Activity activity = kVar.f26826a;
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred);
                    a.f(203151953100800L, strArr);
                    vh.m1.B(activity, string2, null);
                }
                return cc.r.f5602a;
            case 10:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.do_not_show)), new cc.j("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.enable)), new cc.j("1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.only_manually_added)));
            case 11:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return com.applovin.impl.mediation.ads.d.c(R.string.cfg_enable_resolution_fix, " (AmLogic)");
            case 12:
                return new gg.a(80);
            case 13:
                uc.f fVar = new uc.f(0, 20, 1);
                int iC = dc.a0.c(dc.m.O(fVar));
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC >= 16 ? iC : 16);
                Iterator it = fVar.iterator();
                while (((uc.e) it).f34761c) {
                    int iNextInt = ((uc.e) it).nextInt();
                    linkedHashMap.put(String.valueOf(iNextInt), String.valueOf(iNextInt));
                }
                return linkedHashMap;
            case 14:
                uc.f fVar2 = new uc.f(1, 22, 1);
                int iC2 = dc.a0.c(dc.m.O(fVar2));
                LinkedHashMap linkedHashMap2 = new LinkedHashMap(iC2 >= 16 ? iC2 : 16);
                Iterator it2 = fVar2.iterator();
                while (((uc.e) it2).f34761c) {
                    int iNextInt2 = ((uc.e) it2).nextInt();
                    String strValueOf = String.valueOf(iNextInt2);
                    studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                    linkedHashMap2.put(strValueOf, iNextInt2 + " " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.hours));
                }
                uc.f fVar3 = new uc.f(1, 7, 1);
                ArrayList arrayList = new ArrayList(dc.m.O(fVar3));
                Iterator it3 = fVar3.iterator();
                while (((uc.e) it3).f34761c) {
                    int iNextInt3 = ((uc.e) it3).nextInt();
                    String strValueOf2 = String.valueOf(iNextInt3 * 24);
                    studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                    androidx.appcompat.view.menu.r.i(strValueOf2, androidx.appcompat.widget.z.e(iNextInt3, " ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.days)), arrayList);
                }
                return dc.b0.k(linkedHashMap2, arrayList);
            case 15:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended);
            case 16:
                a.f(150525718822912L, strArr);
                if (kg.g3.f26666e0.l(true)) {
                    z10 = false;
                } else {
                    kg.g3 g3Var = kg.g3.f26661d0;
                    if (kotlin.jvm.internal.l.a(g3Var.y(true), g3Var.v())) {
                        z10 = false;
                    } else {
                        z10 = true;
                    }
                }
                return Boolean.valueOf(z10);
            case 17:
                a.f(151513561300992L, strArr);
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_fav_channels);
                a.f(151530741170176L, strArr);
                return string3;
            case 18:
                return "TMDB (themoviedb) API Key";
            case 19:
                kg.k kVar2 = (kg.k) obj;
                if (!kVar2.f26830e) {
                    return cc.r.f5602a;
                }
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                new sh.a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_select_screen_main), true, null, 4).q(kVar2.f26826a, new kg.c1(kVar2, 0), new m5(19));
                return cc.r.f5602a;
            case 20:
                kg.z0 z0Var = kg.e1.f26549x;
                return 1106;
            case 21:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.logo_pack_url);
            case 22:
                return new gg.a(2);
            case 23:
                if (!kg.f3.X.a()) {
                    e2.f761a.getClass();
                    for (ng.c cVar : i0.j(e2.f765e, 5)) {
                        e2.f761a.getClass();
                        v1 v1Var = e2.f769i;
                        r rVarK = v1Var.k(cVar);
                        if (rVarK.f993g == null) {
                            rVarK = null;
                        }
                        if (rVarK != null) {
                            rVarK.f993g = null;
                            cc.r rVar = cc.r.f5602a;
                            v1Var.m();
                        }
                    }
                }
                return cc.r.f5602a;
            case 24:
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                return com.applovin.impl.mediation.ads.d.c(R.string.cfg_list_pos_on_screen, "…");
            case 25:
                cc.n nVar2 = vh.p.f35950a;
                if (vh.p.i()) {
                    studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                    strB = a0.a.b(" (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.not_supported_by_device), ")");
                } else {
                    strB = "";
                }
                studio.scillarium.ottnavigator.b bVar14 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("list", studio.scillarium.ottnavigator.b.a.a().getString(R.string.setting_list_view1)), new cc.j("list_s", studio.scillarium.ottnavigator.b.a.a().getString(R.string.compact_list)), new cc.j("list_s2", com.applovin.impl.mediation.ads.d.c(R.string.compact_list, " 2")), new cc.j("card_l", studio.scillarium.ottnavigator.b.a.a().getString(R.string.large_cards)), new cc.j("card_s", studio.scillarium.ottnavigator.b.a.a().getString(R.string.small_cards)), new cc.j("card_xs", studio.scillarium.ottnavigator.b.a.a().getString(R.string.tiny_cards)), new cc.j("cards_xxs", studio.scillarium.ottnavigator.b.a.a().getString(R.string.xt_compact_card)), new cc.j("sbs", a9.a.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.list_view_side_by_side), strB)), new cc.j("sbs_s", androidx.appcompat.app.s.f(studio.scillarium.ottnavigator.b.a.a().getString(R.string.list_view_side_by_side), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.font_size_sm), ")", strB)), new cc.j("sbs_l", androidx.appcompat.app.s.f(studio.scillarium.ottnavigator.b.a.a().getString(R.string.list_view_side_by_side), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.font_size_lr), ")", strB)), new cc.j("sbs_h", androidx.appcompat.app.s.f(studio.scillarium.ottnavigator.b.a.a().getString(R.string.list_view_side_by_side), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.font_size_hg), ")", strB)));
            case 26:
                return Boolean.valueOf(((int) kg.g3.P0.t(true)) >= 0 && ((int) kg.g3.f26730p3.t(true)) >= 0);
            case 27:
                studio.scillarium.ottnavigator.b bVar15 = studio.scillarium.ottnavigator.b.f33462g;
                return com.applovin.impl.mediation.ads.d.c(R.string.fold_duplicate_channels, "…");
            case 28:
                uc.f fVar4 = new uc.f(1, 24, 1);
                int iC3 = dc.a0.c(dc.m.O(fVar4));
                LinkedHashMap linkedHashMap3 = new LinkedHashMap(iC3 >= 16 ? iC3 : 16);
                Iterator it4 = fVar4.iterator();
                while (((uc.e) it4).f34761c) {
                    int iNextInt4 = ((uc.e) it4).nextInt();
                    String strValueOf3 = String.valueOf(iNextInt4);
                    studio.scillarium.ottnavigator.b bVar16 = studio.scillarium.ottnavigator.b.f33462g;
                    linkedHashMap3.put(strValueOf3, iNextInt4 + " " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.hours));
                }
                return linkedHashMap3;
            default:
                studio.scillarium.ottnavigator.b bVar17 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.streams_just_started);
        }
    }
}
