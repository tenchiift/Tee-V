package kg;

import android.app.Activity;
import com.applovin.impl.v8;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.Comparator;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class z1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f27008a;

    public /* synthetic */ z1(int i10) {
        this.f27008a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        String string;
        int i10 = this.f27008a;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_aspect_ratio_title);
            case 1:
                List listAsList = Arrays.asList(0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25, 30, Integer.valueOf(Comparator.UNDECIDABLE));
                int iC = dc.a0.c(dc.m.O(listAsList));
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC >= 16 ? iC : 16);
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    int iIntValue = ((Number) it.next()).intValue();
                    String strValueOf = String.valueOf(iIntValue);
                    if (iIntValue == 0) {
                        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.do_not_show);
                    } else if (iIntValue != 999) {
                        studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                        string = androidx.appcompat.widget.z.e(iIntValue, " ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds));
                    } else {
                        studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.never);
                    }
                    linkedHashMap.put(strValueOf, string);
                }
                return linkedHashMap;
            case 2:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_player_hud);
            case 3:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_hide_ui);
            case 4:
                return new gg.a(57);
            case 5:
                ah.a.f(146887881523200L, strArr);
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_prov_remove_sd);
                ah.a.f(146905061392384L, strArr);
                return string2;
            case 6:
                return new gg.a(47);
            case 7:
                return new gg.a(47);
            case 8:
                return v0.c((k) obj);
            case 9:
                return "F5";
            case 10:
                return new gg.a(47);
            case 11:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_preset);
            case 12:
                return new gg.a(47);
            case 13:
                return "🔎 Search";
            case 14:
                List listAsList2 = Arrays.asList(1, 2, 5, 10, 15, 20, 30, 40, 50, 60, 80, 100, 120, 150);
                int iC2 = dc.a0.c(dc.m.O(listAsList2));
                if (iC2 < 16) {
                    iC2 = 16;
                }
                LinkedHashMap linkedHashMap2 = new LinkedHashMap(iC2);
                Iterator it2 = listAsList2.iterator();
                while (it2.hasNext()) {
                    int iIntValue2 = ((Number) it2.next()).intValue();
                    String strValueOf2 = String.valueOf(iIntValue2);
                    studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                    linkedHashMap2.put(strValueOf2, iIntValue2 + " " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.minutes));
                }
                List listAsList3 = Arrays.asList(3, 4, 5, 6, 7, 8, 9, 10, 11, 12);
                int iC3 = dc.a0.c(dc.m.O(listAsList3));
                LinkedHashMap linkedHashMap3 = new LinkedHashMap(iC3 >= 16 ? iC3 : 16);
                Iterator it3 = listAsList3.iterator();
                while (it3.hasNext()) {
                    int iIntValue3 = ((Number) it3.next()).intValue();
                    String strValueOf3 = String.valueOf(iIntValue3 * 60);
                    studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                    linkedHashMap3.put(strValueOf3, iIntValue3 + " " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.hours));
                }
                return dc.b0.i(linkedHashMap2, linkedHashMap3);
            case 15:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.swipe_horizontal);
            case 16:
                return v0.c((k) obj);
            case 17:
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_right), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.reversed_direction), ")");
            case 18:
                studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_tv_guide_transparency);
            case 19:
                return new gg.a(28);
            case 20:
                return new gg.a(34);
            case 21:
                k kVar = (k) obj;
                CopyOnWriteArrayList<String> copyOnWriteArrayList = x2.f26973a;
                Activity activity = kVar.f26826a;
                studio.scillarium.ottnavigator.b bVar14 = studio.scillarium.ottnavigator.b.f33462g;
                x2.a(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.background_color), f3.Z, kVar.j);
                return cc.r.f5602a;
            case 22:
                return new gg.a(32);
            case 23:
                f3.C.e(-99);
                f3.D.e(null);
                boolean z10 = vh.m1.f35931a;
                studio.scillarium.ottnavigator.c cVarO = vh.m1.o(((k) obj).f26826a);
                if (cVarO != null) {
                    studio.scillarium.ottnavigator.c.V(cVarO);
                }
                return cc.r.f5602a;
            case 24:
                ah.a.f(35661113458688L, strArr);
                List<String> list = og.h.f29947i;
                int iC4 = dc.a0.c(dc.m.O(list));
                LinkedHashMap linkedHashMap4 = new LinkedHashMap(iC4 >= 16 ? iC4 : 16);
                for (Object obj2 : list) {
                    linkedHashMap4.put(obj2, (String) obj2);
                }
                return linkedHashMap4;
            case 25:
                ah.a.f(103620380983296L, strArr);
                return new vg.e1(null, 63);
            case 26:
                ah.a.f(101193724461056L, strArr);
                return new vg.q();
            case 27:
                ah.a.f(127182571569152L, strArr);
                return ((ng.e) obj).displayName();
            case 28:
                new sh.r2(((nh.u) obj).f29189a, null, null, null, 118);
                return cc.r.f5602a;
            default:
                ah.a.f(68564857913344L, strArr);
                return Boolean.valueOf(((ng.e) obj).f29050h != null);
        }
    }
}
