package kg;

import com.applovin.impl.v8;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class r1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26901a;

    public /* synthetic */ r1(int i10) {
        this.f26901a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean z10 = false;
        switch (this.f26901a) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                Map mapSingletonMap = Collections.singletonMap("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.never));
                List listAsList = Arrays.asList(2, 3, 4, 5, 6, 8, 10, 12, 15, 20, 25, 30, 40, 50, 60);
                ArrayList arrayList = new ArrayList(dc.m.O(listAsList));
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    int iIntValue = ((Number) it.next()).intValue();
                    String strValueOf = String.valueOf(iIntValue);
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    androidx.appcompat.view.menu.r.i(strValueOf, androidx.appcompat.widget.z.e(iIntValue, " ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds)), arrayList);
                }
                return dc.b0.k(mapSingletonMap, arrayList);
            case 1:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                LinkedHashMap linkedHashMapI = dc.b0.i(dc.b0.i(Collections.singletonMap("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_ext_player_chooser)), Collections.singletonMap("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.switch_instantly) + " (" + studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_select_channel_title) + ")")), Collections.singletonMap("-2", studio.scillarium.ottnavigator.b.a.a().getString(R.string.switch_instantly) + " (" + studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_play_action_next) + ")"));
                uc.f fVar = new uc.f(1, 10, 1);
                ArrayList arrayList2 = new ArrayList(dc.m.O(fVar));
                Iterator it2 = fVar.iterator();
                while (((uc.e) it2).f34761c) {
                    int iNextInt = ((uc.e) it2).nextInt();
                    androidx.appcompat.view.menu.r.i(String.valueOf(iNextInt), String.valueOf(iNextInt), arrayList2);
                }
                Map mapK = dc.b0.k(linkedHashMapI, arrayList2);
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.i(mapK, Collections.singletonMap("999", studio.scillarium.ottnavigator.b.a.a().getString(R.string.always)));
            case 2:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.set_for_phone);
            case 3:
                k kVar = (k) obj;
                if (!kVar.f26829d && !kVar.f26833h && !kVar.f26832g) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 4:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_play_deny_status);
            case 5:
                return new gg.a(55);
            case 6:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.support_1conn_provider);
            case 7:
                String[] strArr = xa.k.f36809a;
                ah.a.f(147214299037696L, strArr);
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_prov_remove_tz);
                ah.a.f(147231478906880L, strArr);
                return string;
            case 8:
                return "▽ ChDown / Prog-";
            case 9:
                return v0.c((k) obj);
            case 10:
                return "↓ Down";
            case 11:
                return "F6";
            case 12:
                return "F2";
            case 13:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_play_action_title);
            case 14:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_play_action_btn_yellow);
            case 15:
                return v0.c((k) obj);
            case 16:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.lock_editing);
            case 17:
                List listAsList2 = Arrays.asList(50, 55, 60, 65, 70, 75, 80, 85, 90, 95, 99);
                int iC = dc.a0.c(dc.m.O(listAsList2));
                if (iC < 16) {
                    iC = 16;
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                Iterator it3 = listAsList2.iterator();
                while (it3.hasNext()) {
                    int iIntValue2 = ((Number) it3.next()).intValue();
                    linkedHashMap.put(String.valueOf(iIntValue2), iIntValue2 + "%");
                }
                return linkedHashMap;
            case 18:
                String[] strArr2 = xa.k.f36809a;
                ah.a.f(205123343089664L, strArr2);
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.clear_modifications);
                ah.a.f(205140522958848L, strArr2);
                return string2;
            case 19:
                studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_top), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.reversed_direction), ")");
            case 20:
                studio.scillarium.ottnavigator.b bVar14 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_top);
            case 21:
                studio.scillarium.ottnavigator.b bVar15 = studio.scillarium.ottnavigator.b.f33462g;
                return androidx.appcompat.app.s.f(studio.scillarium.ottnavigator.b.a.a().getString(R.string.double_tap), ", ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.swipe_horizontal), ", ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.swipe_vertical));
            case 22:
                studio.scillarium.ottnavigator.b bVar16 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_tvguide_large_preview);
            case 23:
                studio.scillarium.ottnavigator.b bVar17 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.text_width_sz);
            case 24:
                vh.j1.f35898a = g3.Z3.l(true);
                return cc.r.f5602a;
            case 25:
                return new gg.a(29);
            case 26:
                studio.scillarium.ottnavigator.b bVar18 = studio.scillarium.ottnavigator.b.f33462g;
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_deactivate);
                if (string3.length() > 0) {
                    StringBuilder sb2 = new StringBuilder();
                    char cCharAt = string3.charAt(0);
                    string3 = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string3, 1);
                }
                Map mapSingletonMap2 = Collections.singletonMap("", string3);
                uc.f fVar2 = new uc.f(1, 12, 1);
                ArrayList arrayList3 = new ArrayList(dc.m.O(fVar2));
                Iterator it4 = fVar2.iterator();
                while (((uc.e) it4).f34761c) {
                    int iNextInt2 = ((uc.e) it4).nextInt();
                    String strValueOf2 = String.valueOf(iNextInt2);
                    studio.scillarium.ottnavigator.b bVar19 = studio.scillarium.ottnavigator.b.f33462g;
                    androidx.appcompat.view.menu.r.i(strValueOf2, androidx.appcompat.widget.z.e(iNextInt2, " ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.hours)), arrayList3);
                }
                return dc.b0.k(mapSingletonMap2, arrayList3);
            case 27:
                String[] strArr3 = xa.k.f36809a;
                ah.a.f(111634789957632L, strArr3);
                studio.scillarium.ottnavigator.b bVar20 = studio.scillarium.ottnavigator.b.f33462g;
                String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_select_screen_main);
                ah.a.f(111651969826816L, strArr3);
                return string4;
            case 28:
                ah.a.f(35828617183232L, xa.k.f36809a);
                new og.h(((k) obj).f26826a, 2);
                return cc.r.f5602a;
            default:
                ah.a.f(99501507346432L, xa.k.f36809a);
                return new vg.x(null, null, new ah.d0((og.a0.a) obj, 8), 7);
        }
    }
}
