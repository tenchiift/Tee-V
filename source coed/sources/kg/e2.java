package kg;

import ah.i4;
import android.app.Activity;
import android.view.View;
import com.applovin.impl.v8;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.HudInfoView;
import studio.scillarium.ottnavigator.ui.views.PlayerHud;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class e2 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26551a;

    public /* synthetic */ e2(int i10) {
        this.f26551a = i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v25, types: [java.lang.Object, java.util.Map] */
    @Override // pc.l
    public final Object invoke(Object obj) {
        HudInfoView hudInfo;
        int i10 = this.f26551a;
        int i11 = 5;
        int i12 = 3;
        String[] strArr = xa.k.f36809a;
        boolean z10 = false;
        switch (i10) {
            case 0:
                return 1036;
            case 1:
                Activity activity = ((k) obj).f26826a;
                PlayerActivity playerActivity = activity instanceof PlayerActivity ? (PlayerActivity) activity : null;
                if (playerActivity != null) {
                    PlayerLayerOverlayView playerLayerOverlayView = playerActivity.f33406t;
                    PlayerLayerOverlayView playerLayerOverlayView2 = playerLayerOverlayView != null ? playerLayerOverlayView : null;
                    if (playerLayerOverlayView2 != null && (hudInfo = playerLayerOverlayView2.getHudInfo()) != null) {
                        hudInfo.c();
                    }
                }
                return cc.r.f5602a;
            case 2:
                return 1308;
            case 3:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.use2click_mode_in_preview);
            case 4:
                ah.a.f(146969485901824L, strArr);
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.applies_to_provider_loded);
                ah.a.f(146986665771008L, strArr);
                return string;
            case 5:
                return v0.c((k) obj);
            case 6:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return a0.a.b("← Left (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_archive), ")");
            case 7:
                return "↑ Up";
            case 8:
                return new gg.a(47);
            case 9:
                return v0.c((k) obj);
            case 10:
                return new gg.a(47);
            case 11:
                return v0.c((k) obj);
            case 12:
                return new gg.a(47);
            case 13:
                return new gg.a(40);
            case 14:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.studio_mode_title);
            case 15:
                ah.a.f(204977314201600L, strArr);
                cc.n nVar = vh.p.f35950a;
                return Boolean.valueOf(!vh.p.k());
            case 16:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_top);
            case 17:
                return v0.c((k) obj);
            case 18:
                return new gg.a(49);
            case 19:
                List listAsList = Arrays.asList(0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100);
                int iC = dc.a0.c(dc.m.O(listAsList));
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC >= 16 ? iC : 16);
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    int iIntValue = ((Number) it.next()).intValue();
                    linkedHashMap.put(String.valueOf(iIntValue), iIntValue + "%");
                }
                return linkedHashMap;
            case 20:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                Map mapSingletonMap = Collections.singletonMap("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.do_not_show));
                List listAsList2 = Arrays.asList(25, 50, 75, 100, 125, 150, 175, 200);
                ArrayList arrayList = new ArrayList(dc.m.O(listAsList2));
                Iterator it2 = listAsList2.iterator();
                while (it2.hasNext()) {
                    int iIntValue2 = ((Number) it2.next()).intValue();
                    androidx.appcompat.view.menu.r.i(String.valueOf(iIntValue2), v8.c(iIntValue2, "%"), arrayList);
                }
                return dc.b0.k(mapSingletonMap, arrayList);
            case 21:
                k kVar = (k) obj;
                new sh.j0(g3.f26676g0, new i4(kVar, i11), 7).m(kVar.f26826a);
                return cc.r.f5602a;
            case 22:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                Map mapSingletonMap2 = Collections.singletonMap("", "Auto (" + studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_detected) + ")");
                List<cc.j> listR0 = dc.s.r0(dc.d0.p(b3.f26523a), new ah.l0(i12));
                int iC2 = dc.a0.c(dc.m.O(listR0));
                LinkedHashMap linkedHashMap2 = new LinkedHashMap(iC2 >= 16 ? iC2 : 16);
                for (cc.j jVar : listR0) {
                    A a10 = jVar.f5588a;
                    cc.j jVar2 = (cc.j) jVar.f5589b;
                    linkedHashMap2.put(a10, jVar2.f5588a + " (" + jVar2.f5589b + ")");
                }
                return dc.b0.i(mapSingletonMap2, linkedHashMap2);
            case 23:
                Activity activity2 = ((k) obj).f26826a;
                PlayerActivity playerActivity2 = activity2 instanceof PlayerActivity ? (PlayerActivity) activity2 : null;
                if (playerActivity2 != null) {
                    PlayerHud playerHud = playerActivity2.f33407v;
                    PlayerHud playerHud2 = playerHud != null ? playerHud : null;
                    if (playerHud2 != null) {
                        playerHud2.a();
                    }
                }
                return cc.r.f5602a;
            case 24:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.refresh_periodically);
                if (string2.length() <= 0) {
                    return string2;
                }
                StringBuilder sb2 = new StringBuilder();
                char cCharAt = string2.charAt(0);
                return a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string2, 1);
            case 25:
                k kVar2 = (k) obj;
                ah.a.f(35673998360576L, strArr);
                if (!kotlin.jvm.internal.l.a(f3.f26602b.c(), ah.a.f(35686883262464L, strArr)) && !kVar2.f26829d && !kVar2.f26832g && og.h.f29947i.size() > 1) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 26:
                ah.a.f(99243809308672L, strArr);
                return new vg.u();
            case 27:
                return new oh.p1.a((View) obj);
            case 28:
                return Boolean.TRUE;
            default:
                return new cc.o(729, null, null);
        }
    }
}
