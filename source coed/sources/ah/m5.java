package ah;

import android.app.Activity;
import android.os.Build;
import com.applovin.impl.v8;
import com.ctc.wstx.cfg.XmlConsts;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class m5 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f920a;

    public /* synthetic */ m5(int i10) {
        this.f920a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f920a;
        String[] strArr = xa.k.f36809a;
        boolean z10 = false;
        switch (i10) {
            case 0:
                return Boolean.valueOf(((q5.a) obj).f986b);
            case 1:
                return "Global Search";
            case 2:
                fh.c.a aVar = (fh.c.a) obj;
                if (!aVar.f22909a && !aVar.f22910b) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 3:
                cc.n nVar = vh.p.f35950a;
                return Boolean.valueOf(!vh.p.i());
            case 4:
                if (kotlin.jvm.internal.l.a(kg.g3.I.y(true), XmlConsts.XML_SA_NO) && Build.VERSION.SDK_INT >= 23) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 5:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.show_installation_number);
                cc.n nVar2 = vh.b0.f35783a;
                new sh.b2(string, vh.b0.a(vh.k.f()), true).m(((kg.k) obj).f26826a);
                return cc.r.f5602a;
            case 6:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                Map mapG = dc.b0.g(new cc.j("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.no)), new cc.j("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default)));
                List listAsList = Arrays.asList(10, 20, 30, 40, 50);
                ArrayList arrayList = new ArrayList(dc.m.O(listAsList));
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    int iIntValue = ((Number) it.next()).intValue();
                    String strValueOf = String.valueOf(iIntValue);
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    androidx.appcompat.view.menu.r.i(strValueOf, androidx.appcompat.widget.z.e(iIntValue, " ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds)), arrayList);
                }
                Map mapK = dc.b0.k(mapG, arrayList);
                List listAsList2 = Arrays.asList(1, 2, 3, 4, 5, 10, 15, 20, 25, 30, 40, 50);
                ArrayList arrayList2 = new ArrayList(dc.m.O(listAsList2));
                Iterator it2 = listAsList2.iterator();
                while (it2.hasNext()) {
                    int iIntValue2 = ((Number) it2.next()).intValue();
                    String strValueOf2 = String.valueOf(iIntValue2 * 60);
                    studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                    androidx.appcompat.view.menu.r.i(strValueOf2, androidx.appcompat.widget.z.e(iIntValue2, " ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.minutes)), arrayList2);
                }
                Map mapK2 = dc.b0.k(mapK, arrayList2);
                List listAsList3 = Arrays.asList(1, 2, 3);
                ArrayList arrayList3 = new ArrayList(dc.m.O(listAsList3));
                Iterator it3 = listAsList3.iterator();
                while (it3.hasNext()) {
                    int iIntValue3 = ((Number) it3.next()).intValue();
                    String strValueOf3 = String.valueOf(iIntValue3 * 3600);
                    studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                    androidx.appcompat.view.menu.r.i(strValueOf3, androidx.appcompat.widget.z.e(iIntValue3, " ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.hours)), arrayList3);
                }
                return dc.b0.k(mapK2, arrayList3);
            case 7:
                a.f(203804788129792L, strArr);
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_backup_data);
                a.f(203821967998976L, strArr);
                return string2.concat("…");
            case 8:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.do_not_show)), new cc.j("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.enable)), new cc.j("1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.enable) + " (" + studio.scillarium.ottnavigator.b.a.a().getString(R.string.also_allow_in_recommendations) + ", " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_cat_recent) + "…)"));
            case 9:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("prepend", studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_prov_categories_merge_prepend)), new cc.j("mix", studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_prov_categories_merge_mix)), new cc.j("append", studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_prov_categories_merge_append)));
            case 10:
                return Boolean.valueOf(!((kg.k) obj).f26832g);
            case 11:
                e2 e2Var = e2.f761a;
                boolean zL = kg.g3.f26745s0.l(true);
                e2Var.getClass();
                e2.f762b = zL;
                return cc.r.f5602a;
            case 12:
                return 1220;
            case 13:
                kg.k kVar = (kg.k) obj;
                if (kg.v0.a.f26941d && !kVar.f26832g && kVar.f26834i && kg.f3.f26626n0.a()) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 14:
                a.f(148477019422720L, strArr);
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended);
                a.f(148494199291904L, strArr);
                return string3;
            case 15:
                a.f(150658862809088L, strArr);
                kg.g3 g3Var = kg.g3.f26661d0;
                String strY = g3Var.y(true);
                if (strY != null && (strY.length() != 4 || !androidx.lifecycle.s.l(strY))) {
                    kg.g3.a.c(kg.g3.f26686i, g3Var, g3Var.v());
                }
                return cc.r.f5602a;
            case 16:
                a.f(151839978815488L, strArr);
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_media_library);
                a.f(151857158684672L, strArr);
                return string4;
            case 17:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_field_pass);
            case 18:
                boolean z11 = vh.m1.f35931a;
                Activity activity = ((kg.k) obj).f26826a;
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                a3.c.e(R.string.feature_requires_restart, activity, null);
                return cc.r.f5602a;
            case 19:
                String str = (String) obj;
                if (!jg.d.b(str)) {
                    fh.m.a(str);
                }
                return cc.r.f5602a;
            case 20:
                return new gg.a(39);
            case 21:
                studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.proxy_server);
            case 22:
                studio.scillarium.ottnavigator.b bVar14 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_time_shift_from_utc), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.internal_value), ")");
            case 23:
                studio.scillarium.ottnavigator.b bVar15 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_channel_sort_mode), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.with_lower_priority), ")");
            case 24:
                studio.scillarium.ottnavigator.b bVar16 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_show_ch_numbers);
            case 25:
                studio.scillarium.ottnavigator.b bVar17 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.fold_duplicate_channels);
            case 26:
                studio.scillarium.ottnavigator.b bVar18 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.left_right_as_pgdown);
            case 27:
                studio.scillarium.ottnavigator.b bVar19 = studio.scillarium.ottnavigator.b.f33462g;
                return com.applovin.impl.mediation.ads.d.c(R.string.user_vod_sources, " (json, m3u, otv, xml)");
            case 28:
                studio.scillarium.ottnavigator.b bVar20 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_epg);
            default:
                studio.scillarium.ottnavigator.b bVar21 = studio.scillarium.ottnavigator.b.f33462g;
                Map mapSingletonMap = Collections.singletonMap("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.no));
                List listAsList4 = Arrays.asList(2, 3, 4, 5, 6, 7, 8, 9, 10);
                ArrayList arrayList4 = new ArrayList(dc.m.O(listAsList4));
                Iterator it4 = listAsList4.iterator();
                while (it4.hasNext()) {
                    int iIntValue4 = ((Number) it4.next()).intValue();
                    String strValueOf4 = String.valueOf(iIntValue4 * 60);
                    studio.scillarium.ottnavigator.b bVar22 = studio.scillarium.ottnavigator.b.f33462g;
                    androidx.appcompat.view.menu.r.i(strValueOf4, androidx.appcompat.widget.z.e(iIntValue4, " ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.hours)), arrayList4);
                }
                return dc.b0.k(mapSingletonMap, arrayList4);
        }
    }
}
