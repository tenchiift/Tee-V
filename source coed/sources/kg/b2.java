package kg;

import ah.l5;
import ah.x3;
import android.view.View;
import com.applovin.impl.v8;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class b2 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26522a;

    public /* synthetic */ b2(int i10) {
        this.f26522a = i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.l
    public final Object invoke(Object obj) {
        String string;
        int i10 = this.f26522a;
        boolean z10 = false;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("4", studio.scillarium.ottnavigator.b.a.a().getString(R.string.buffer_size_no)), new cc.j("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default)), new cc.j("1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.buffer_size_p1)), new cc.j("2", studio.scillarium.ottnavigator.b.a.a().getString(R.string.buffer_size_p2)), new cc.j("3", studio.scillarium.ottnavigator.b.a.a().getString(R.string.buffer_size_p3)));
            case 1:
                return 108;
            case 2:
                g3.f26686i.getClass();
                Map map = (Map) g3.f26726p.getValue();
                ArrayList arrayList = new ArrayList(map.size());
                for (Map.Entry entry : map.entrySet()) {
                    Object key = entry.getKey();
                    int iIntValue = ((Number) ((cc.j) entry.getValue()).f5589b).intValue();
                    if (iIntValue == 0) {
                        string = "";
                    } else {
                        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                        string = studio.scillarium.ottnavigator.b.a.a().getString(iIntValue);
                    }
                    arrayList.add(new cc.j(key, string));
                }
                return dc.b0.n(arrayList);
            case 3:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_premium_toggle_btn_title);
            case 4:
                ah.a.f(146711787864064L, strArr);
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_prov_settings);
                ah.a.f(146728967733248L, strArr);
                return string2;
            case 5:
                ah.a.f(147948738445312L, strArr);
                return 1108;
            case 6:
                return "▽ PgDown";
            case 7:
                return new gg.a(47);
            case 8:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_play_action_unbind);
                if (string3.length() > 0) {
                    StringBuilder sb2 = new StringBuilder();
                    char cCharAt = string3.charAt(0);
                    string3 = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string3, 1);
                }
                return androidx.appcompat.widget.y.e("0-9: ", string3);
            case 9:
                cc.n nVar = vh.p.f35950a;
                return Boolean.valueOf(!vh.p.i());
            case 10:
                return "F12";
            case 11:
                return new gg.a(47);
            case 12:
                return "🔉 VOL-";
            case 13:
                if (!((k) obj).f26831f) {
                    cc.n nVar2 = x3.f1092a;
                    if (x3.b()) {
                        z10 = true;
                    }
                }
                return Boolean.valueOf(z10);
            case 14:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings);
            case 15:
                ah.a.f(204586472177664L, strArr);
                return 2196;
            case 16:
                return v0.c((k) obj);
            case 17:
                return new gg.a(50);
            case 18:
                return v0.c((k) obj);
            case 19:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_right);
            case 20:
                new sh.j0(null, null, 29).m(((k) obj).f26826a);
                return cc.r.f5602a;
            case 21:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.text_color), ", ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.accent_text_color), "…");
            case 22:
                return new gg.a(30);
            case 23:
                String strC = f3.D.c();
                if (strC != null) {
                    return strC;
                }
                uc.f fVar = lh.b0.f27903a;
                return lh.b0.a(f3.C.d());
            case 24:
                ah.a.f(112081466556416L, strArr);
                return Boolean.valueOf(((View) obj).getVisibility() == 0);
            case 25:
                CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = ah.b3.f659a;
                return Boolean.valueOf(ah.b3.a());
            case 26:
                ah.a.f(100686918320128L, strArr);
                return new vg.x(2, null, new l5((og.a0.a) obj, 10), 6);
            case 27:
                ah.a.f(99703370809344L, strArr);
                return new vg.x(null, null, new ah.m2((og.a0.a) obj, 8), 7);
            case 28:
                uc.d dVarU = uc.j.u(new uc.f(5, 120, 1), 5);
                int iC = dc.a0.c(dc.m.O(dVarU));
                if (iC < 16) {
                    iC = 16;
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                Iterator it = dVarU.iterator();
                while (((uc.e) it).f34761c) {
                    int iNextInt = ((uc.e) it).nextInt();
                    String strValueOf = String.valueOf(iNextInt);
                    ag.x<SimpleDateFormat> xVar = vh.n.f35940a;
                    linkedHashMap.put(strValueOf, vh.n.a((long) (Integer.valueOf(iNextInt).doubleValue() * 1000)));
                }
                return linkedHashMap;
            default:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return new cc.o(471, studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_select_channel_title), null);
        }
    }
}
