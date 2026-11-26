package oh;

import ah.l5;
import ah.m4;
import android.app.Activity;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class u3 {
    /* JADX WARN: Type inference failed for: r2v16, types: [java.lang.Object, java.util.List] */
    public static void a(Activity activity, jh.j jVar, jh.j jVar2, boolean z10, pc.a aVar) {
        sh.h hVar;
        int i10;
        sh.h hVar2;
        sh.h hVar3;
        int iOrdinal = jVar.f25966b.ordinal();
        int i11 = 5;
        int i12 = 12;
        int i13 = 6;
        pc.a aVar2 = null;
        int i14 = 1;
        if (iOrdinal != 0 && iOrdinal != 1 && iOrdinal != 2) {
            int i15 = 3;
            if (iOrdinal == 3) {
                sh.h hVar4 = new sh.h(jVar.f25967c.f22868a, aVar2, i13);
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar5 = hVar4;
                sh.h.d(hVar5, studio.scillarium.ottnavigator.b.a.a().getString(R.string.play_switch_codec_ext), null, null, false, false, null, 1033, null, null, null, null, false, null, null, false, new m4(i11, activity, jVar), 65470);
                sh.h.d(hVar5, studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_player_to_use), studio.scillarium.ottnavigator.b.a.a().getString(R.string.play_switch_codec_ext), null, false, false, null, 1040, null, null, null, null, false, null, null, false, new ah.x0(i15, activity, jVar), 65468);
                int i16 = 10;
                if (((int) kg.g3.P0.t(true)) >= 0 && !z10) {
                    ah.e2.f761a.getClass();
                    if (ah.e2.f768h.f746g.contains(jVar.f25967c.f22868a)) {
                        hVar3 = hVar5;
                        sh.h.d(hVar3, studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_favorite_off_details), null, null, false, true, new gg.a(99), null, null, null, null, null, false, null, null, false, new ah.y0(jVar, i16), 65486);
                    } else if (!((Boolean) new cc.n(new l5(jVar, 13)).getValue()).booleanValue()) {
                        hVar3 = hVar5;
                        sh.h.d(hVar3, studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_favorite_on_details), null, null, false, true, new gg.a(100), null, null, null, null, null, false, null, null, false, new ah.a1(jVar, i12), 65486);
                    }
                    hVar5 = hVar3;
                }
                if (jVar2 != null && jVar2.f25966b == ng.j.f29083h) {
                    sh.h hVar6 = hVar5;
                    sh.h.d(hVar6, studio.scillarium.ottnavigator.b.a.a().getString(R.string.channel_more_hide_desc), null, null, false, true, null, 1776, null, null, null, null, false, null, null, false, new ah.r2(jVar, i12), 65454);
                    hVar5 = hVar6;
                }
                if ((jVar2 != null ? jVar2.f25966b : null) != ng.j.f29083h) {
                    sh.h hVar7 = hVar5;
                    sh.h.d(hVar7, studio.scillarium.ottnavigator.b.a.a().getString(R.string.show_menu_add_to_cont_watching), null, null, false, true, null, 1676, null, null, null, null, false, null, null, false, new ah.c1(jVar, i16), 65454);
                    hVar2 = hVar7;
                } else {
                    hVar2 = hVar5;
                }
                hVar2.g(activity);
                return;
            }
            if (iOrdinal != 4) {
                cc.n nVar = ag.g0.f588c;
                return;
            }
        }
        sh.h hVar8 = new sh.h(jVar.f25967c.f22868a, (pc.a) null, i13);
        if (z10) {
            sh.h.h(hVar8, jVar.d(), null, 2);
        }
        ng.j jVar3 = jVar.f25966b;
        ng.j jVar4 = ng.j.f29080e;
        if (jVar3 == jVar4 || jVar3 == ng.j.f29083h) {
            hVar = hVar8;
        } else {
            ah.e2.f761a.getClass();
            if (ah.e2.f768h.z(jVar)) {
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                hVar = hVar8;
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_show), null, null, false, true, null, 1743, null, null, null, null, false, null, null, false, new ah.d0(jVar, i12), 65454);
            } else {
                hVar = hVar8;
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.channel_more_hide_desc), null, null, false, true, null, 1742, null, null, null, null, false, null, null, false, new r(jVar, aVar, activity), 65454);
            }
        }
        kg.g3 g3Var = kg.g3.P0;
        int i17 = 8;
        if (((int) g3Var.t(true)) >= 0) {
            if (z10) {
                ah.e2.f761a.getClass();
                if (ah.e2.f768h.f746g.contains(jVar.f25967c.f22868a)) {
                    studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                    sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_favorite_off_details), null, null, false, true, new gg.a(99), null, null, null, null, null, false, null, null, false, new ah.j4(i14, jVar), 65486);
                } else {
                    studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                    sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_favorite_on_details), null, null, false, true, new gg.a(100), null, null, null, null, null, false, null, null, false, new dh.g(jVar, i17), 65486);
                }
            } else {
                jh.j jVar5 = (jh.j) dc.s.e0(1, jVar.l());
                ng.j jVar6 = jVar5 != null ? jVar5.f25966b : null;
                boolean z11 = false;
                if (jVar6 != null && jVar6.f29091a) {
                    z11 = true;
                }
                if ((jVar6 == ng.j.j || !z11) && ((int) g3Var.t(true)) >= 0) {
                    if (jVar.f25966b == jVar4) {
                        studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_favorite_off_details), null, null, false, true, new gg.a(78), null, null, null, null, null, false, null, null, false, new dh.h(jVar, 9), 65486);
                    } else {
                        studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_favorite_on_details), null, null, false, true, new gg.a(77), null, null, null, null, null, false, null, null, false, new dh.i(jVar, i11), 65486);
                    }
                }
            }
        }
        if (jVar.f25966b == ng.j.f29083h) {
            studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.clear_list);
            ah.e2.f761a.getClass();
            i10 = 8;
            sh.h.d(hVar, string, androidx.appcompat.widget.q.d(ah.e2.f768h.f742c.size(), "[", "]"), null, false, true, null, 1776, null, null, null, null, false, null, null, false, new ah.a3(14), 65452);
        } else {
            i10 = 8;
        }
        if (!jVar.f25966b.f29091a) {
            ArrayList arrayListV = dc.k.v(new String[]{kg.f3.f26621l.c(), kg.f3.f26623m.c(), kg.f3.f26625n.c()});
            String strD = jVar.d();
            studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.show_on_main_screen), null, null, false, true, null, null, null, null, null, Boolean.valueOf(arrayListV.contains(strD)), false, null, null, false, new ah.z3(i10, strD, activity), 64494);
        }
        hVar.g(activity);
    }

    public static /* synthetic */ void b(Activity activity, jh.j jVar, jh.j jVar2, boolean z10, pc.a aVar, int i10) {
        if ((i10 & 4) != 0) {
            jVar2 = null;
        }
        if ((i10 & 8) != 0) {
            z10 = false;
        }
        if ((i10 & 16) != 0) {
            aVar = null;
        }
        a(activity, jVar, jVar2, z10, aVar);
    }

    public static boolean c(jh.j jVar, pc.l lVar) {
        if (jVar == null) {
            return false;
        }
        if (((Boolean) lVar.invoke(jVar)).booleanValue()) {
            return true;
        }
        return c(jVar.f25965a, lVar);
    }
}
