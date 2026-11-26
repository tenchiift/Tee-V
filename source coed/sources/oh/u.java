package oh;

import ah.j5;
import android.app.Activity;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class u {

    public static final class a<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            String strName = ((og.i) t10).name();
            int length = strName.length();
            String[] strArr = xa.k.f36809a;
            if (length != 0) {
                Locale locale = Locale.getDefault();
                ah.a.f(117123758161920L, strArr);
                strName = strName.toLowerCase(locale);
                ah.a.f(117192477638656L, strArr);
            }
            String strName2 = ((og.i) t11).name();
            if (strName2.length() != 0) {
                Locale locale2 = Locale.getDefault();
                ah.a.f(117265492082688L, strArr);
                strName2 = strName2.toLowerCase(locale2);
                ah.a.f(117334211559424L, strArr);
            }
            return com.google.android.gms.common.api.internal.n.b(strName, strName2);
        }
    }

    public static void a(ng.c cVar, Activity activity, pc.a aVar) {
        sh.h hVar;
        String[] strArr;
        lh.f fVar;
        cc.n nVar;
        cc.n nVar2;
        String[] strArr2;
        sh.h hVar2;
        String[] strArr3;
        String[] strArr4;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.action_with_multiple_channels);
        String[] strArr5 = xa.k.f36809a;
        ah.a.f(124425202565120L, strArr5);
        sh.h hVar3 = new sh.h(string, new cg.d(cVar, activity, aVar, 5), 4);
        sh.h.h(hVar3, cVar.f29018b, null, 2);
        cc.n nVar3 = new cc.n(new ah.p1(cVar, 6));
        cc.n nVar4 = new cc.n(new ah.q1(cVar, 2));
        lh.f fVar2 = new lh.f(cVar, activity, aVar, 1);
        if (((int) kg.g3.P0.t(true)) >= 0) {
            String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_fav_channels);
            ah.a.f(124493922041856L, strArr5);
            fVar = fVar2;
            nVar = nVar3;
            nVar2 = nVar4;
            strArr = strArr5;
            sh.h.d(hVar3, string2, null, null, false, true, new gg.a(99), null, null, null, null, null, false, null, null, false, new f(activity, fVar2, nVar3, aVar, 0), 65486);
            hVar = hVar3;
        } else {
            hVar = hVar3;
            strArr = strArr5;
            fVar = fVar2;
            nVar = nVar3;
            nVar2 = nVar4;
        }
        String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.channel_more_hide_desc);
        ah.a.f(124562641518592L, strArr);
        sh.h hVar4 = hVar;
        sh.h.d(hVar4, string3, null, null, false, true, null, 447, null, null, null, null, false, null, null, false, new ah.n3(activity, fVar, nVar2, aVar, 2), 65454);
        String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.channel_move_cat);
        ah.a.f(124631360995328L, strArr);
        String[] strArr6 = strArr;
        cc.n nVar5 = nVar;
        sh.h.d(hVar4, string4, null, null, false, true, null, 593, null, null, null, null, false, null, null, false, new g(activity, fVar, cVar, nVar5, aVar), 65454);
        sh.h hVar5 = hVar4;
        cc.n nVar6 = ah.x3.f1092a;
        if (!ah.x3.b() || cVar.f29017a.k()) {
            strArr2 = strArr6;
        } else {
            String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_man_restrict_access);
            ah.a.f(124700080472064L, strArr6);
            strArr2 = strArr6;
            sh.h.d(hVar5, string5, null, null, false, true, null, 776, null, null, null, null, false, null, null, false, new kg.n0(activity, fVar, nVar5, aVar, 2), 65454);
            hVar5 = hVar5;
        }
        if (kg.g3.f26661d0.r()) {
            hVar2 = hVar5;
            strArr3 = strArr2;
        } else {
            String string6 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_child_on);
            String[] strArr7 = strArr2;
            ah.a.f(124768799948800L, strArr7);
            hVar2 = hVar5;
            strArr3 = strArr7;
            sh.h.d(hVar2, string6, null, null, false, true, null, 1677, null, null, null, null, false, null, null, false, new h(activity, fVar, nVar5, aVar, 0), 65454);
        }
        String string7 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_opt_change_number);
        String[] strArr8 = strArr3;
        ah.a.f(124837519425536L, strArr8);
        lh.f fVar3 = fVar;
        sh.h.d(hVar2, string7, null, null, false, true, null, 932, null, null, null, null, false, null, null, false, new i(fVar3, activity, aVar, nVar5), 65454);
        String string8 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.play_switch_codec);
        ah.a.f(124906238902272L, strArr8);
        sh.h.d(hVar2, string8, null, null, false, true, null, 1040, null, null, null, null, false, null, null, false, new jh.v(fVar3, activity, nVar5, 1), 65454);
        sh.h hVar6 = hVar2;
        String string9 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_tags);
        ah.a.f(124974958379008L, strArr8);
        sh.h.d(hVar6, string9, null, null, false, true, null, 1272, null, null, null, null, false, null, null, false, new nh.x(activity, fVar3, nVar5, aVar, 1), 65454);
        sh.h hVar7 = hVar6;
        if (kg.f3.f26626n0.a()) {
            String string10 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_time_shift_from_utc);
            ah.a.f(125043677855744L, strArr8);
            strArr4 = strArr8;
            sh.h.d(hVar7, string10.concat(" (TZ)"), null, null, false, true, null, 2387, null, null, null, null, false, null, null, false, new d(activity, cVar, fVar3, nVar5, 0), 65454);
            hVar7 = hVar7;
        } else {
            strArr4 = strArr8;
        }
        String string11 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.restore_state);
        ah.a.f(125112397332480L, strArr4);
        sh.h hVar8 = hVar7;
        sh.h.d(hVar8, string11, null, null, false, true, new gg.a(67), null, null, null, null, null, false, null, null, false, new e(fVar3, activity, aVar, nVar2, 0), 65486);
        hVar8.g(activity);
    }

    public static void b(ng.c cVar, Activity activity, pc.a aVar, pc.l lVar) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(121994251075584L, strArr);
        ah.a.f(122011430944768L, strArr);
        if (cVar instanceof ng.i) {
            return;
        }
        oh.a aVar2 = new oh.a(0, activity, cVar, aVar, lVar);
        if (kg.g3.Y.l(true)) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            if (studio.scillarium.ottnavigator.b.a.a().l()) {
                cc.n nVar = ah.x3.f1092a;
                if (ah.x3.c(2)) {
                    boolean z10 = vh.m1.f35931a;
                    vh.m1.B(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.editing_is_restricted), null);
                    ah.x3.d(activity, 2, true, new ng.a(aVar2, 1));
                    return;
                }
            }
        }
        aVar2.invoke();
    }

    public static /* synthetic */ void c(ng.c cVar, Activity activity, pc.a aVar, int i10) {
        if ((i10 & 4) != 0) {
            aVar = null;
        }
        b(cVar, activity, aVar, null);
    }

    public static void d(final ng.c cVar, Activity activity, pc.a aVar, pc.l lVar) {
        boolean zL;
        sh.h hVar;
        int i10;
        String string;
        long j;
        sh.h hVar2;
        String string2;
        long j10;
        String[] strArr = xa.k.f36809a;
        int iT = (int) kg.g3.f26778y0.t(true);
        Boolean bool = ah.p0.f956a;
        if (bool != null) {
            zL = bool.booleanValue();
        } else {
            zL = kg.g3.f26666e0.l(true);
            ah.p0.f956a = Boolean.valueOf(zL);
        }
        if (zL || iT < 0) {
            return;
        }
        int i11 = 6;
        if (!cVar.f29017a.k()) {
            final int i12 = 1;
            sh.h hVar3 = new sh.h(cVar.f29018b, (pc.a) null, 6);
            Boolean bool2 = cVar.p().f989c;
            Boolean bool3 = Boolean.TRUE;
            boolean zA = kotlin.jvm.internal.l.a(bool2, bool3);
            if (zA) {
                sh.h.h(hVar3, null, Integer.valueOf(R.string.ch_manage_status_hidden), 1);
            }
            if (zA) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_show);
                ah.a.f(122054380617728L, strArr);
                hVar = hVar3;
                sh.h.d(hVar, string3, null, null, false, true, null, 2071, null, null, null, null, false, null, null, false, new pc.a() { // from class: oh.b
                    @Override // pc.a
                    public final Object invoke() {
                        int i13 = i12;
                        ng.c cVar2 = cVar;
                        switch (i13) {
                            case 0:
                                ah.r rVarP = cVar2.p();
                                rVarP.getClass();
                                ah.a.f(125503239356416L, xa.k.f36809a);
                                boolean zA2 = kotlin.jvm.internal.l.a(rVarP.f994h, Boolean.TRUE);
                                rVarP.f994h = zA2 ? null : Boolean.valueOf(!zA2);
                                cc.r rVar = cc.r.f5602a;
                                ah.e2.f761a.getClass();
                                ah.e2.f769i.m();
                                break;
                            default:
                                ah.e2.f761a.getClass();
                                ah.i0.w(ah.e2.f765e, cVar2, null, false, 2);
                                break;
                        }
                        return cc.r.f5602a;
                    }
                }, 65454);
            } else {
                hVar = hVar3;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.channel_more_hide_desc);
                ah.a.f(122123100094464L, strArr);
                sh.h.d(hVar, string4, null, null, false, true, null, 447, null, null, null, null, false, null, null, false, new ag.i(cVar, aVar, activity, 3), 65454);
            }
            String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_rename);
            ah.a.f(122191819571200L, strArr);
            sh.h.d(hVar, string5, null, null, false, true, null, 1108, null, null, null, null, false, null, null, false, new r(cVar, activity, aVar, 0), 65454);
            if (iT > 0) {
                String string6 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.change_category_type);
                ah.a.f(122260539047936L, strArr);
                og.i iVar = cVar.f29017a;
                iVar.getClass();
                Integer numValueOf = Integer.valueOf(iVar.f29994b);
                i10 = R.string.show_on_main_screen;
                sh.h.d(hVar, string6, null, null, false, true, null, numValueOf, null, null, null, null, false, null, null, false, new j5(activity, cVar, aVar, lVar, 1), 65422);
            } else {
                i10 = R.string.show_on_main_screen;
            }
            if (lVar != null) {
                String string7 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_rearrange);
                ah.a.f(122329258524672L, strArr);
                sh.h.d(hVar, string7, null, null, false, true, null, 1211, null, null, null, null, false, null, null, false, new ah.v(5, lVar, cVar), 65454);
            }
            cc.n nVar = ah.x3.f1092a;
            if (ah.x3.b()) {
                String string8 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_man_restrict_access);
                ah.a.f(122397978001408L, strArr);
                final int i13 = 0;
                sh.h.d(hVar, string8, null, new dc.a(cVar, 3), false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(cVar.p().f994h, bool3)), false, null, null, false, new pc.a() { // from class: oh.b
                    @Override // pc.a
                    public final Object invoke() {
                        int i14 = i13;
                        ng.c cVar2 = cVar;
                        switch (i14) {
                            case 0:
                                ah.r rVarP = cVar2.p();
                                rVarP.getClass();
                                ah.a.f(125503239356416L, xa.k.f36809a);
                                boolean zA2 = kotlin.jvm.internal.l.a(rVarP.f994h, Boolean.TRUE);
                                rVarP.f994h = zA2 ? null : Boolean.valueOf(!zA2);
                                cc.r rVar = cc.r.f5602a;
                                ah.e2.f761a.getClass();
                                ah.e2.f769i.m();
                                break;
                            default:
                                ah.e2.f761a.getClass();
                                ah.i0.w(ah.e2.f765e, cVar2, null, false, 2);
                                break;
                        }
                        return cc.r.f5602a;
                    }
                }, 64506);
            }
            String string9 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.action_with_multiple_channels);
            ah.a.f(122466697478144L, strArr);
            int i14 = 1;
            sh.h.d(hVar, string9, null, null, false, true, null, 958, null, null, null, null, false, null, null, false, new jg.q1(cVar, activity, aVar, i14), 65454);
            String str = cVar.f29018b;
            ah.e2.f761a.getClass();
            boolean zR = xc.l.r(str, ah.p2.j(ah.e2.f764d, ah.a.f(122531121987584L, strArr)));
            String string10 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cat_manage_start_this_cat_on);
            ah.a.f(122552596824064L, strArr);
            sh.h.d(hVar, string10, null, null, false, false, null, null, null, null, null, Boolean.valueOf(zR), false, null, null, false, new ah.e0(zR, cVar), 64510);
            String string11 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_sort_order);
            ah.a.f(122621316300800L, strArr);
            if (cVar.p().f992f != null) {
                string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.yes);
                j = 122690035777536L;
            } else {
                string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default);
                j = 122758755254272L;
            }
            ah.a.f(j, strArr);
            sh.h hVar4 = hVar;
            sh.h.d(hVar4, string11, string, null, false, true, null, 1210, null, null, null, null, false, null, null, false, new kg.s0(cVar, activity, aVar, i14), 65452);
            ArrayList arrayListV = dc.k.v(new String[]{kg.f3.f26610f.c(), kg.f3.f26612g.c(), kg.f3.f26614h.c()});
            String string12 = studio.scillarium.ottnavigator.b.a.a().getString(i10);
            ah.a.f(122827474731008L, strArr);
            sh.h.d(hVar, string12, null, null, false, true, null, null, null, null, null, Boolean.valueOf(arrayListV.contains(cVar.f29019c)), false, null, null, false, new ag.h(4, cVar, activity), 64494);
            String str2 = cVar.p().f993g;
            String string13 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.place_in_other_category);
            ah.a.f(122896194207744L, strArr);
            sh.h.d(hVar, string13, str2, null, false, true, null, 586, null, null, null, null, false, null, null, false, new jg.y(activity, cVar, aVar, lVar, 2), 65452);
            hVar4.g(activity);
            return;
        }
        int iOrdinal = cVar.f29017a.ordinal();
        if (iOrdinal != 15) {
            if (iOrdinal == 16) {
                sh.h hVar5 = new sh.h(cVar.f29018b, (pc.a) null, 6);
                String strE = androidx.appcompat.widget.y.e("f:", cVar.f29018b);
                List listAsList = Arrays.asList(kg.f3.f26610f, kg.f3.f26612g, kg.f3.f26614h);
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string14 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_rename);
                ah.a.f(123583388975104L, strArr);
                sh.h.d(hVar5, string14, null, null, false, true, null, 1108, null, null, null, null, false, null, null, false, new j(cVar, activity, listAsList, aVar, strE), 65454);
                String string15 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.show_on_main_screen);
                ah.a.f(123652108451840L, strArr);
                ArrayList arrayList = new ArrayList();
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    String strC = ((cg.z) it.next()).c();
                    if (strC != null) {
                        arrayList.add(strC);
                    }
                }
                sh.h.d(hVar5, string15, null, null, false, true, null, null, null, null, null, Boolean.valueOf(arrayList.contains(strE)), false, null, null, false, new jh.u(strE, listAsList, activity, 1), 64494);
                hVar5.g(activity);
                return;
            }
            sh.h hVar6 = new sh.h(cVar.f29018b, (pc.a) null, 6);
            og.i iVar2 = cVar.f29017a;
            og.i iVar3 = og.i.Recent;
            if (iVar2 == iVar3) {
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                String string16 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.clear_list);
                ah.a.f(123720827928576L, strArr);
                hVar2 = hVar6;
                sh.h.d(hVar2, string16, null, null, false, false, new gg.a(37), null, null, null, null, null, false, null, null, false, new dh.c(13), 65502);
            } else {
                hVar2 = hVar6;
            }
            if (lVar != null && vh.c0.f35794c) {
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                String string17 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_rearrange);
                ah.a.f(123789547405312L, strArr);
                sh.h.d(hVar2, string17, null, null, false, true, null, 1211, null, null, null, null, false, null, null, false, new ag.a(4, lVar, cVar), 65454);
            }
            String str3 = cVar.f29018b;
            ah.e2.f761a.getClass();
            final boolean zR2 = xc.l.r(str3, ah.p2.j(ah.e2.f764d, ah.a.f(123853971914752L, strArr)));
            studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
            String string18 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cat_manage_start_this_cat_on);
            ah.a.f(123875446751232L, strArr);
            sh.h.d(hVar2, string18, null, null, false, false, null, null, null, null, null, Boolean.valueOf(zR2), false, null, null, false, new pc.a() { // from class: oh.k
                @Override // pc.a
                public final Object invoke() {
                    boolean z10 = zR2;
                    String[] strArr2 = xa.k.f36809a;
                    if (z10) {
                        ah.e2.f761a.getClass();
                        ah.p2 p2Var = ah.e2.f764d;
                        String strF = ah.a.f(125808182034432L, strArr2);
                        p2Var.getClass();
                        cg.k.l(strF, "");
                    } else {
                        ah.e2.f761a.getClass();
                        ah.p2 p2Var2 = ah.e2.f764d;
                        String strF2 = ah.a.f(125791002165248L, strArr2);
                        String str4 = cVar.f29018b;
                        p2Var2.getClass();
                        cg.k.l(strF2, str4);
                    }
                    return cc.r.f5602a;
                }
            }, 64510);
            if (cVar.f29017a == og.i.New) {
                String string19 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.mark_all_viewed);
                ah.a.f(123944166227968L, strArr);
                sh.h.d(hVar2, string19, null, null, false, false, null, 300, null, null, null, null, false, null, null, false, new dh.g(aVar, i11), 65470);
            }
            String string20 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.action_with_multiple_channels);
            ah.a.f(124012885704704L, strArr);
            sh.h.d(hVar2, string20, null, null, false, true, null, 958, null, null, null, null, false, null, null, false, new kg.b0(cVar, activity, aVar, 3), 65454);
            if (cVar.f29017a != iVar3) {
                String string21 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_sort_order);
                ah.a.f(124081605181440L, strArr);
                if (cVar.p().f992f != null) {
                    string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.yes);
                    j10 = 124150324658176L;
                } else {
                    string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default);
                    j10 = 124219044134912L;
                }
                ah.a.f(j10, strArr);
                sh.h.d(hVar2, string21, string2, null, false, true, null, 1210, null, null, null, null, false, null, null, false, new lh.u(cVar, activity, aVar, 2), 65452);
            }
            ArrayList arrayListV2 = dc.k.v(new String[]{kg.f3.f26610f.c(), kg.f3.f26612g.c(), kg.f3.f26614h.c()});
            String string22 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.show_on_main_screen);
            ah.a.f(124287763611648L, strArr);
            sh.h.d(hVar2, string22, null, null, false, true, null, null, null, null, null, Boolean.valueOf(arrayListV2.contains(cVar.f29019c)), false, null, null, false, new ah.z3(5, cVar, activity), 64494);
            String string23 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_categories);
            ah.a.f(124356483088384L, strArr);
            sh.h.d(hVar2, string23, null, null, false, false, new gg.a(73), null, null, null, null, null, false, null, null, false, new l(activity, 0), 65502);
            hVar2.g(activity);
        }
    }

    public static void e(ng.c cVar, Activity activity, pc.a aVar) {
        Activity activity2 = activity;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_channel_sort_mode);
        String[] strArr = xa.k.f36809a;
        ah.a.f(123171072114688L, strArr);
        pc.a aVar2 = aVar;
        sh.h hVar = new sh.h(string, new mg.e(cVar, activity2, aVar2, 1), 4);
        Integer num = cVar.p().f992f;
        String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default);
        ah.a.f(123239791591424L, strArr);
        cc.j jVar = new cc.j(null, string2);
        vh.c0.b bVar2 = vh.c0.b.f35799a;
        String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_channel_sort_mode_freq);
        ah.a.f(123308511068160L, strArr);
        cc.j jVar2 = new cc.j(0, string3);
        String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_channel_sort_mode_prov);
        ah.a.f(123377230544896L, strArr);
        cc.j jVar3 = new cc.j(1, string4);
        String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_channel_sort_mode_name);
        ah.a.f(123445950021632L, strArr);
        cc.j jVar4 = new cc.j(2, string5);
        String string6 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_channel_sort_mode_numb);
        sh.h hVar2 = hVar;
        ah.a.f(123514669498368L, strArr);
        for (Map.Entry entry : dc.b0.g(jVar, jVar2, jVar3, jVar4, new cc.j(3, string6)).entrySet()) {
            Integer num2 = (Integer) entry.getKey();
            sh.h hVar3 = hVar2;
            sh.h.d(hVar3, (String) entry.getValue(), null, null, false, true, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(num, num2)), false, null, null, false, new ah.n3(cVar, activity2, aVar2, num2, 3), 64494);
            activity2 = activity;
            aVar2 = aVar;
            hVar2 = hVar3;
            num = num;
        }
        hVar2.g(activity2);
    }
}
