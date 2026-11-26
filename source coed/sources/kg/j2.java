package kg;

import android.app.Activity;
import com.applovin.impl.v8;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.LauncherButtons;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class j2 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26825a;

    public /* synthetic */ j2(int i10) {
        this.f26825a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f26825a;
        String[] strArr = xa.k.f36809a;
        boolean z10 = false;
        z = false;
        z = false;
        boolean z11 = false;
        z = false;
        z = false;
        z = false;
        boolean z12 = false;
        z10 = false;
        switch (i10) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_font_style), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.font_size_hg), ")");
            case 1:
                Activity activity = ((k) obj).f26826a;
                ah.a.f(26431228739584L, strArr);
                wh.n0 n0Var = v0.f26937d;
                if (n0Var != null) {
                    n0Var.invoke(activity);
                } else {
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    studio.scillarium.ottnavigator.b.a.b().b();
                    HashMap<String, String> map = studio.scillarium.ottnavigator.a.f33449b;
                }
                return cc.r.f5602a;
            case 2:
                ah.a.f(148137717006336L, strArr);
                String strF = ah.a.f(148150601908224L, strArr);
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.no);
                ah.a.f(148163486810112L, strArr);
                Map mapSingletonMap = Collections.singletonMap(strF, string);
                List listAsList = Arrays.asList(10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 150, 200);
                int iC = dc.a0.c(dc.m.O(listAsList));
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC >= 16 ? iC : 16);
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    int iIntValue = ((Number) it.next()).intValue();
                    linkedHashMap.put(String.valueOf(iIntValue), iIntValue + " Mb");
                }
                return dc.b0.i(mapSingletonMap, linkedHashMap);
            case 3:
                return "⏯ Play/Pause";
            case 4:
                return new gg.a(47);
            case 5:
                if (g3.B1.l(true)) {
                    og.a0 a0Var = og.a0.f29882a;
                    if (og.a0.f()) {
                        z10 = true;
                    }
                }
                return Boolean.valueOf(z10);
            case 6:
                return new gg.a(47);
            case 7:
                return new gg.a(47);
            case 8:
                return "↓ Down";
            case 9:
                return "🔉 VOL+";
            case 10:
                return new gg.a(40);
            case 11:
                List listAsList2 = Arrays.asList(5, 10, 20, 30, 40, 50, 100, 200, 500);
                int iC2 = dc.a0.c(dc.m.O(listAsList2));
                LinkedHashMap linkedHashMap2 = new LinkedHashMap(iC2 >= 16 ? iC2 : 16);
                Iterator it2 = listAsList2.iterator();
                while (it2.hasNext()) {
                    int iIntValue2 = ((Number) it2.next()).intValue();
                    linkedHashMap2.put(String.valueOf(iIntValue2), String.valueOf(iIntValue2));
                }
                return linkedHashMap2;
            case 12:
                ah.a.f(204693846360064L, strArr);
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.wait_for_network_live);
                ah.a.f(204711026229248L, strArr);
                return string2;
            case 13:
                return v0.c((k) obj);
            case 14:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_bottom);
            case 15:
                return v0.c((k) obj);
            case 16:
                return new gg.a(34);
            case 17:
                return new gg.a(71);
            case 18:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_palette_style);
            case 19:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                Map mapSingletonMap2 = Collections.singletonMap("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.no));
                List listAsList3 = Arrays.asList(-2, -5, -10);
                ArrayList arrayList = new ArrayList(dc.m.O(listAsList3));
                Iterator it3 = listAsList3.iterator();
                while (it3.hasNext()) {
                    int iIntValue3 = ((Number) it3.next()).intValue();
                    androidx.appcompat.view.menu.r.i(String.valueOf(iIntValue3), v8.c(Math.abs(iIntValue3), "%"), arrayList);
                }
                Map mapK = dc.b0.k(mapSingletonMap2, arrayList);
                uc.f fVar = new uc.f(1, 25, 1);
                ArrayList arrayList2 = new ArrayList(dc.m.O(fVar));
                Iterator it4 = fVar.iterator();
                while (((uc.e) it4).f34761c) {
                    int iNextInt = ((uc.e) it4).nextInt();
                    androidx.appcompat.view.menu.r.i(String.valueOf(iNextInt), String.valueOf(iNextInt), arrayList2);
                }
                return dc.b0.k(mapK, arrayList2);
            case 20:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_deactivate);
                if (string3.length() <= 0) {
                    return string3;
                }
                StringBuilder sb2 = new StringBuilder();
                char cCharAt = string3.charAt(0);
                return a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string3, 1);
            case 21:
                if (studio.scillarium.ottnavigator.c.b.f33487e.f33500c && g3.A1.l(true)) {
                    og.a0 a0Var2 = og.a0.f29882a;
                    if (og.a0.e()) {
                        List<og.a0.a> list = og.a0.f29884c;
                        if (!(list instanceof Collection) || !list.isEmpty()) {
                            Iterator<T> it5 = list.iterator();
                            while (it5.hasNext()) {
                                if (!((og.a0.a) it5.next()).c()) {
                                    z12 = true;
                                }
                            }
                        }
                    } else {
                        z12 = true;
                    }
                }
                return Boolean.valueOf(z12);
            case 22:
                LauncherButtons.LauncherView launcherView = (LauncherButtons.LauncherView) obj;
                if (v0.a.f26948l && launcherView != null) {
                    String strC = fh.n.f23014b.c();
                    fh.n.a aVarA = strC != null ? fh.n.a(ag.k.j(strC)) : null;
                    if (aVarA != null) {
                        CharSequence charSequence = aVarA.f23016b;
                        if (!kotlin.jvm.internal.l.a(launcherView.getTag(), charSequence)) {
                            launcherView.setTag(charSequence);
                            launcherView.getTitle().setText(charSequence);
                            launcherView.getIcon().b(aVarA.f23017c);
                        }
                        z11 = true;
                    }
                }
                return Boolean.valueOf(z11);
            case 23:
                ((Integer) obj).getClass();
                return Boolean.TRUE;
            case 24:
                ah.a.f(100828652240896L, strArr);
                return new vg.x(null, null, new og.r((og.a0.a) obj, false ? 1 : 0), 7);
            case 25:
                ah.a.f(101206609362944L, strArr);
                return new vg.r(false);
            case 26:
                return new vg.w0();
            case 27:
                List listX0 = dc.s.x0(uc.j.u(new uc.f(30, 900, 1), 30));
                int iC3 = dc.a0.c(dc.m.O(listX0));
                LinkedHashMap linkedHashMap3 = new LinkedHashMap(iC3 >= 16 ? iC3 : 16);
                Iterator it6 = listX0.iterator();
                while (it6.hasNext()) {
                    int iIntValue4 = ((Number) it6.next()).intValue();
                    String strValueOf = String.valueOf(iIntValue4);
                    ag.x<SimpleDateFormat> xVar = vh.n.f35940a;
                    linkedHashMap3.put(strValueOf, vh.n.a((long) (Integer.valueOf(iIntValue4).doubleValue() * 1000)));
                }
                return linkedHashMap3;
            case 28:
                return Boolean.valueOf(((int) g3.f26674f3.t(true)) >= 0);
            default:
                return Boolean.valueOf(!g3.f26685h4.l(true));
        }
    }
}
