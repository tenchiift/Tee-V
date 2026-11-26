package kg;

import android.app.Activity;
import com.applovin.impl.v8;
import com.huawei.openalliance.ad.ppskit.am;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class s1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26908a;

    public /* synthetic */ s1(int i10) {
        this.f26908a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean zL;
        boolean zU = false;
        switch (this.f26908a) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                Map mapG = dc.b0.g(new cc.j(am.Q, studio.scillarium.ottnavigator.b.a.a().getString(R.string.no)), new cc.j("500", "0.5s"), new cc.j("1000", "1s"), new cc.j("1500", "1.5s"));
                uc.f fVar = new uc.f(2, 10, 1);
                ArrayList arrayList = new ArrayList(dc.m.O(fVar));
                Iterator it = fVar.iterator();
                while (((uc.e) it).f34761c) {
                    int iNextInt = ((uc.e) it).nextInt();
                    androidx.appcompat.view.menu.r.i(String.valueOf(iNextInt * 1000), v8.c(iNextInt, "s"), arrayList);
                }
                return dc.b0.k(mapG, arrayList);
            case 1:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_live_quick_channel_switch_delay);
            case 2:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                Map mapG2 = dc.b0.g(new cc.j(am.aK, studio.scillarium.ottnavigator.b.a.a().getString(R.string.switch_instantly)), new cc.j("500", "0.5 ".concat(studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds))));
                uc.f fVar2 = new uc.f(1, 30, 1);
                ArrayList arrayList2 = new ArrayList(dc.m.O(fVar2));
                Iterator it2 = fVar2.iterator();
                while (((uc.e) it2).f34761c) {
                    int iNextInt2 = ((uc.e) it2).nextInt();
                    String strValueOf = String.valueOf(iNextInt2 * 1000);
                    studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                    androidx.appcompat.view.menu.r.i(strValueOf, androidx.appcompat.widget.z.e(iNextInt2, " ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds)), arrayList2);
                }
                return dc.b0.k(mapG2, arrayList2);
            case 3:
                List<cc.o<String, cc.j<Integer, Integer>, pc.a<String>>> list = sh.a2.f32686a;
                int iC = dc.a0.c(dc.m.O(list));
                if (iC < 16) {
                    iC = 16;
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                Iterator<T> it3 = list.iterator();
                while (it3.hasNext()) {
                    cc.o oVar = (cc.o) it3.next();
                    linkedHashMap.put(oVar.f5598a, ((pc.a) oVar.f5600c).invoke());
                }
                return linkedHashMap;
            case 4:
                Activity activity = ((k) obj).f26826a;
                PlayerActivity playerActivity = activity instanceof PlayerActivity ? (PlayerActivity) activity : null;
                if (playerActivity != null) {
                    PlayerLayerOverlayView playerLayerOverlayView = playerActivity.f33406t;
                    PlayerLayerOverlayView playerLayerOverlayView2 = playerLayerOverlayView != null ? playerLayerOverlayView : null;
                    if (playerLayerOverlayView2 != null) {
                        playerLayerOverlayView2.setShowArchiveMarker(g3.Z0.l(true));
                    }
                }
                return cc.r.f5602a;
            case 5:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_premium);
            case 6:
                return ah.b3.f660b.f21824b;
            case 7:
                k kVar = (k) obj;
                ah.a.f(147540716552192L, xa.k.f36809a);
                if (!kVar.f26833h && !kVar.f26832g) {
                    zU = true;
                }
                return Boolean.valueOf(zU);
            case 8:
                return v0.c((k) obj);
            case 9:
                return "F4";
            case 10:
                return "☰ Menu";
            case 11:
                return v0.c((k) obj);
            case 12:
                return "F11";
            case 13:
                return new gg.a(46);
            case 14:
                return new gg.a(47);
            case 15:
                return v0.c((k) obj);
            case 16:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.lock_immediately);
            case 17:
                ah.a.f(205385336094720L, xa.k.f36809a);
                yg.c.f37210d.getClass();
                return Integer.valueOf(yg.c.a.a().f37218c);
            case 18:
                String[] strArr = xa.k.f36809a;
                ah.a.f(205303731716096L, strArr);
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_sys_settings);
                ah.a.f(205320911585280L, strArr);
                return string;
            case 19:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_center);
            case 20:
                return new gg.a(51);
            case 21:
                return v0.c((k) obj);
            case 22:
                return new gg.a(93);
            case 23:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.text_narrow)), new cc.j("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.text_normal)), new cc.j("1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.text_bold)), new cc.j("2", studio.scillarium.ottnavigator.b.a.a().getString(R.string.font_size_hg)));
            case 24:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                Map mapSingletonMap = Collections.singletonMap("", studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default));
                cc.n nVar = d3.f26534e;
                Map mapC = d3.a.c();
                ArrayList arrayList3 = new ArrayList(mapC.size());
                for (Map.Entry entry : mapC.entrySet()) {
                    arrayList3.add(new cc.j(entry.getKey(), entry.getKey()));
                }
                return dc.b0.i(mapSingletonMap, dc.b0.n(arrayList3));
            case 25:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return com.applovin.impl.mediation.ads.d.c(R.string.media_tracks_sub, " (CC)");
            case 26:
                ((ah.d1.a) obj).getClass();
                return cc.r.f5602a;
            case 27:
                return new gg.a(2);
            case 28:
                ah.a.f(111879603093504L, xa.k.f36809a);
                if (v0.a.f26941d) {
                    ah.e2.f761a.getClass();
                    ah.e2.f766f.getClass();
                    if (studio.scillarium.ottnavigator.a.f33450c.d() == null) {
                        zU = true;
                    }
                }
                return Boolean.valueOf(zU);
            default:
                if (studio.scillarium.ottnavigator.c.b.j.f33500c && (jg.a.f25653b & 128) == 128 && g3.H1.l(true) && g3.I1.l(true)) {
                    Boolean bool = ah.p0.f956a;
                    if (bool != null) {
                        zL = bool.booleanValue();
                    } else {
                        zL = g3.f26666e0.l(true);
                        ah.p0.f956a = Boolean.valueOf(zL);
                    }
                    if (!zL && a.j) {
                        ah.e2.f761a.getClass();
                        zU = ah.e2.f768h.u();
                    }
                }
                return Boolean.valueOf(zU);
        }
    }
}
