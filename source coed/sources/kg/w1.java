package kg;

import ah.x3;
import android.app.Activity;
import android.widget.TextView;
import com.applovin.impl.v8;
import java.util.Calendar;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import org.json.JSONObject;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class w1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26967a;

    public /* synthetic */ w1(int i10) {
        this.f26967a = i10;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0095  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.l
    public final Object invoke(Object obj) {
        String string;
        String strValueOf;
        String strValueOf2;
        String strValueOf3;
        Integer numValueOf;
        int i10 = this.f26967a;
        eVar = null;
        og.h.e eVar = null;
        String[] strArr = xa.k.f36809a;
        boolean z10 = true;
        switch (i10) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks);
            case 1:
                g3.a.b(g3.f26686i, dc.b0.g(new cc.j(g3.f26679g3, "Fit"), new cc.j(g3.f26684h3, 110)));
                pc.a<cc.r> aVar = ((k) obj).j;
                if (aVar != null) {
                    aVar.invoke();
                }
                return cc.r.f5602a;
            case 2:
                Activity activity = ((k) obj).f26826a;
                if (activity instanceof PlayerActivity) {
                    PlayerLayerOverlayView playerLayerOverlayView = ((PlayerActivity) activity).f33406t;
                    TextView current_time_overlay = (playerLayerOverlayView != null ? playerLayerOverlayView : null).getCurrent_time_overlay();
                    g3 g3Var = g3.f26736q3;
                    g3Var.getClass();
                    g3.f26686i.getClass();
                    cc.j jVar = (cc.j) ((Map) g3.f26726p.getValue()).get(g3Var.y(true));
                    rh.m.b(current_time_overlay, jVar != null ? ((Number) jVar.f5588a).intValue() : 0);
                }
                return cc.r.f5602a;
            case 3:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_show_clock_in_player_always);
            case 4:
                return new gg.a(16);
            case 5:
                return Boolean.valueOf(ah.b3.f661c);
            case 6:
                ah.a.f(147635205832704L, strArr);
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_delete);
                ah.a.f(147652385701888L, strArr);
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.if_ch_name_starts_or_ends);
                ah.a.f(147721105178624L, strArr);
                return v8.d(string2, " (", string3, ")");
            case 7:
                return v0.c((k) obj);
            case 8:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.long_press);
            case 9:
                return new gg.a(47);
            case 10:
                return "F7";
            case 11:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return a0.a.b("→ Right (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_archive), ")");
            case 12:
                return v0.c((k) obj);
            case 13:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_play_action_btn_blue);
            case 14:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_set_restricted_code);
            case 15:
                cc.n nVar = x3.f1092a;
                return Boolean.valueOf(x3.b() && g3.f26695j3.l(true));
            case 16:
                ah.a.f(204006651592704L, strArr);
                String strF = ah.a.f(204019536494592L, strArr);
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_detected);
                ah.a.f(204028126429184L, strArr);
                if (string4.length() > 0) {
                    StringBuilder sb2 = new StringBuilder();
                    char cCharAt = string4.charAt(0);
                    if (Character.isLowerCase(cCharAt)) {
                        Locale locale = Locale.getDefault();
                        ah.a.f(204092550938624L, strArr);
                        strValueOf3 = a4.c.q(cCharAt, locale);
                    } else {
                        strValueOf3 = String.valueOf(cCharAt);
                    }
                    sb2.append((Object) strValueOf3);
                    String strSubstring = string4.substring(1);
                    ah.a.f(204161270415360L, strArr);
                    sb2.append(strSubstring);
                    string4 = sb2.toString();
                }
                yg.c.f37210d.getClass();
                String string5 = yg.c.a.a().f37216a;
                if (string5.length() > 0) {
                    StringBuilder sb3 = new StringBuilder();
                    char cCharAt2 = string5.charAt(0);
                    if (Character.isLowerCase(cCharAt2)) {
                        Locale locale2 = Locale.getDefault();
                        ah.a.f(204225694924800L, strArr);
                        strValueOf2 = a4.c.q(cCharAt2, locale2);
                    } else {
                        strValueOf2 = String.valueOf(cCharAt2);
                    }
                    sb3.append((Object) strValueOf2);
                    String strSubstring2 = string5.substring(1);
                    ah.a.f(204294414401536L, strArr);
                    sb3.append(strSubstring2);
                    string5 = sb3.toString();
                }
                Map mapSingletonMap = Collections.singletonMap(strF, string4 + " (" + string5 + ")");
                List listR0 = dc.s.r0(yg.c.j, new v2.a());
                int iC = dc.a0.c(dc.m.O(listR0));
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC >= 16 ? iC : 16);
                Iterator it = listR0.iterator();
                while (it.hasNext()) {
                    String str = ((yg.c) it.next()).f37216a;
                    if (str.length() > 0) {
                        StringBuilder sb4 = new StringBuilder();
                        char cCharAt3 = str.charAt(0);
                        if (Character.isLowerCase(cCharAt3)) {
                            Locale locale3 = Locale.getDefault();
                            ah.a.f(204358838910976L, strArr);
                            strValueOf = a4.c.q(cCharAt3, locale3);
                        } else {
                            strValueOf = String.valueOf(cCharAt3);
                        }
                        sb4.append((Object) strValueOf);
                        String strSubstring3 = str.substring(1);
                        ah.a.f(204427558387712L, strArr);
                        sb4.append(strSubstring3);
                        string = sb4.toString();
                    } else {
                        string = str;
                    }
                    linkedHashMap.put(str, string);
                }
                return dc.b0.i(mapSingletonMap, linkedHashMap);
            case 17:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_pip_position_bl);
            case 18:
                return new gg.a(49);
            case 19:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_center);
            case 20:
                return new gg.a(49);
            case 21:
                pc.a<cc.r> aVar2 = ((k) obj).j;
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                return cc.r.f5602a;
            case 22:
                k kVar = (k) obj;
                Activity activity2 = kVar.f26826a;
                BaseTopLevelActivity baseTopLevelActivity = activity2 instanceof BaseTopLevelActivity ? (BaseTopLevelActivity) activity2 : null;
                if (baseTopLevelActivity != null) {
                    baseTopLevelActivity.i();
                }
                boolean z11 = vh.m1.f35931a;
                Activity activity3 = kVar.f26826a;
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                a3.c.e(R.string.feature_requires_restart, activity3, null);
                return cc.r.f5602a;
            case 23:
                return new gg.a(95);
            case 24:
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended);
            case 25:
                studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_font_style);
            case 26:
                studio.scillarium.ottnavigator.b bVar14 = studio.scillarium.ottnavigator.b.f33462g;
                String string6 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_from_gallery);
                if (string6.length() <= 0) {
                    return string6;
                }
                StringBuilder sb5 = new StringBuilder();
                char cCharAt4 = string6.charAt(0);
                return a0.g.e(sb5, Character.isLowerCase(cCharAt4) ? a4.c.q(cCharAt4, Locale.getDefault()) : String.valueOf(cCharAt4), string6, 1);
            case 27:
                ah.a.f(106107167047680L, strArr);
                JSONObject jSONObjectC = ag.h0.C((String) obj);
                String strE = ag.h0.E(jSONObjectC != null ? jSONObjectC.optString(ah.a.f(106128641884160L, strArr)) : null);
                int iOptInt = jSONObjectC != null ? jSONObjectC.optInt(ah.a.f(106145821753344L, strArr)) : 0;
                if (strE != null && iOptInt > 0) {
                    if (jSONObjectC != null) {
                        int iOptInt2 = jSONObjectC.optInt(ah.a.f(106171591557120L, strArr));
                        numValueOf = Integer.valueOf(iOptInt2);
                        if (iOptInt2 <= 0) {
                            numValueOf = null;
                        }
                    } else {
                        numValueOf = null;
                    }
                    if (numValueOf == null && 22060000 <= iOptInt && iOptInt < 99000001) {
                        String strValueOf4 = String.valueOf(iOptInt);
                        Calendar calendar = Calendar.getInstance();
                        calendar.set(1, Integer.parseInt(xc.n.b0(strValueOf4, new uc.f(0, 1, 1))) + 2000);
                        calendar.set(2, Integer.parseInt(xc.n.b0(strValueOf4, new uc.f(2, 3, 1))) - 1);
                        calendar.set(5, Integer.parseInt(xc.n.b0(strValueOf4, new uc.f(4, 5, 1))));
                        calendar.set(11, 20);
                        calendar.set(12, 0);
                        calendar.set(13, 0);
                        numValueOf = Integer.valueOf((int) (calendar.getTimeInMillis() / 1000));
                    }
                    ah.n1 n1Var = og.h.f29942d;
                    studio.scillarium.ottnavigator.b bVar15 = studio.scillarium.ottnavigator.b.f33462g;
                    studio.scillarium.ottnavigator.b.a.a().getClass();
                    ag.a0 a0Var = numValueOf != null ? new ag.a0((long) (numValueOf.doubleValue() * 1000)) : null;
                    cc.n nVar2 = ag.g0.f588c;
                    if (androidx.appcompat.app.q.b(365, 1774905323798L) >= System.currentTimeMillis() + ag.g0.f586a && (a0Var == null || androidx.appcompat.app.q.b(182, a0Var.f565a) >= System.currentTimeMillis() + ag.g0.f586a)) {
                        z10 = false;
                    }
                    eVar = new og.h.e(strE, iOptInt, numValueOf != null ? numValueOf.intValue() : 0, z10);
                }
                return eVar;
            case 28:
                ah.a.f(100330436034560L, strArr);
                return new vg.e1(ah.a.f(100343320936448L, strArr), 62);
            default:
                ah.a.f(101593156419584L, strArr);
                return new vg.e1(ah.a.f(101606041321472L, strArr), 62);
        }
    }
}
