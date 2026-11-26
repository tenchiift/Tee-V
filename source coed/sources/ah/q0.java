package ah;

import android.app.UiModeManager;
import android.os.Build;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f973a;

    public /* synthetic */ q0(int i10) {
        this.f973a = i10;
    }

    /* JADX WARN: Code duplicated, block: B:189:0x04e5  */
    /* JADX WARN: Code duplicated, block: B:69:0x025d  */
    /* JADX WARN: Code duplicated, block: B:97:0x0309  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v1 */
    /* JADX WARN: Type inference failed for: r11v0 */
    /* JADX WARN: Type inference failed for: r5v0, types: [dc.u] */
    /* JADX WARN: Type inference failed for: r5v1, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r5v4, types: [java.util.ArrayList] */
    @Override // pc.a
    public final Object invoke() {
        ?? arrayList;
        Object obj;
        boolean z10;
        String strC;
        boolean z11;
        r rVarP;
        boolean z12;
        int i10 = this.f973a;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                cc.n nVar = ag.g0.f588c;
                e2.f761a.getClass();
                e2.f764d.getClass();
                int[] iArrF = p2.f();
                String strY = kg.g3.R0.y(true);
                String strE = ag.h0.E(kg.g3.T0.y(true));
                if (strE != null) {
                    List<String> listW = xc.n.W(strE, new char[]{',', ';'}, 6);
                    arrayList = new ArrayList();
                    for (String lowerCase : listW) {
                        if (lowerCase.length() != 0) {
                            lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                        }
                        String strE2 = ag.h0.E(lowerCase);
                        if (strE2 != null) {
                            arrayList.add(strE2);
                        }
                    }
                } else {
                    arrayList = dc.u.f21755a;
                }
                HashMap map = new HashMap();
                e2.f761a.getClass();
                List listL = i0.l(e2.f765e, null, false, 51);
                ArrayList arrayList2 = new ArrayList();
                for (Object obj2 : listL) {
                    ng.e eVar = (ng.e) obj2;
                    if (iArrF.length == 0 || dc.k.s(eVar.f29054m, iArrF)) {
                        ng.c cVar = eVar.f29048f;
                        if (((cVar == null || (rVarP = cVar.p()) == null) ? false : kotlin.jvm.internal.l.a(rVarP.f989c, Boolean.TRUE)) || kotlin.jvm.internal.l.a(eVar.q().f910s, Boolean.TRUE)) {
                            z11 = false;
                        } else {
                            z11 = true;
                        }
                    } else {
                        z11 = false;
                    }
                    if (z11) {
                        arrayList2.add(obj2);
                    }
                }
                for (ng.e eVar2 : vh.c0.f(arrayList2, null)) {
                    if (kotlin.jvm.internal.l.a(strY, "tvg")) {
                        strC = eVar2.f29050h;
                        if (strC == null) {
                            strC = eVar2.f29046d;
                        }
                    } else {
                        strC = eVar2.f29045c;
                        if (strC.length() != 0) {
                            strC = strC.toLowerCase(Locale.getDefault());
                        }
                        if (xc.n.z(strC, ' ')) {
                            for (String str : arrayList) {
                                if (xc.l.q(strC, " " + str, false)) {
                                    strC = xc.n.l0(xc.n.k0(strC, str)).toString();
                                }
                            }
                            for (String str2 : (List) gh.l.f23570l.getValue()) {
                                if (xc.l.q(strC, " " + str2, false)) {
                                    strC = xc.n.l0(xc.n.k0(strC, str2)).toString();
                                }
                            }
                        }
                        if (kotlin.jvm.internal.l.a(strY, "name_cat")) {
                            ng.c cVar2 = eVar2.f29048f;
                            strC = a9.b.c(cVar2 != null ? cVar2.f29019c : null, "_", strC);
                        }
                    }
                    if (strC != null) {
                        Object obj3 = map.get(strC);
                        Object obj4 = obj3;
                        if (obj3 == null) {
                            ArrayList arrayList3 = new ArrayList();
                            map.put(strC, arrayList3);
                            obj4 = arrayList3;
                        }
                        ((ArrayList) obj4).add(eVar2);
                    }
                }
                HashMap map2 = new HashMap();
                HashMap map3 = new HashMap();
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                for (Map.Entry entry : map.entrySet()) {
                    if (((ArrayList) entry.getValue()).size() > 1) {
                        linkedHashMap.put(entry.getKey(), entry.getValue());
                    }
                }
                for (Map.Entry entry2 : linkedHashMap.entrySet()) {
                    String str3 = (String) entry2.getKey();
                    ArrayList arrayList4 = (ArrayList) entry2.getValue();
                    if (!((Collection) arrayList).isEmpty()) {
                        LinkedHashSet linkedHashSet = new LinkedHashSet();
                        for (String str4 : (Iterable) arrayList) {
                            ArrayList arrayList5 = new ArrayList();
                            int size = arrayList4.size();
                            int i11 = 0;
                            while (i11 < size) {
                                Object obj5 = arrayList4.get(i11);
                                i11++;
                                ng.e eVar3 = (ng.e) obj5;
                                String lowerCase2 = eVar3.f29045c;
                                if (!(lowerCase2.length() == 0)) {
                                    lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
                                }
                                if (xc.l.q(lowerCase2, str4, false)) {
                                    z10 = true;
                                } else {
                                    String lowerCase3 = eVar3.f29045c;
                                    if (!(lowerCase3.length() == 0)) {
                                        lowerCase3 = lowerCase3.toLowerCase(Locale.getDefault());
                                    }
                                    if (xc.l.w(lowerCase3, str4, false)) {
                                        z10 = true;
                                    } else {
                                        z10 = false;
                                    }
                                }
                                if (z10) {
                                    arrayList5.add(obj5);
                                }
                            }
                            int size2 = arrayList5.size();
                            int i12 = 0;
                            while (i12 < size2) {
                                Object obj6 = arrayList5.get(i12);
                                i12++;
                                linkedHashSet.add((ng.e) obj6);
                            }
                        }
                        linkedHashSet.addAll(arrayList4);
                        arrayList4 = new ArrayList(linkedHashSet);
                    }
                    int size3 = arrayList4.size();
                    int i13 = 0;
                    do {
                        if (i13 >= size3) {
                            obj = null;
                            break;
                        }
                        obj = arrayList4.get(i13);
                        i13++;
                    } while (!kotlin.jvm.internal.l.a(((ng.e) obj).q().f907p, Boolean.TRUE));
                    ng.e eVar4 = (ng.e) obj;
                    if (eVar4 != null) {
                        arrayList4.remove(eVar4);
                        arrayList4.add(0, eVar4);
                    }
                    ng.e eVar5 = (ng.e) dc.s.b0(arrayList4);
                    r0.a aVar = new r0.a();
                    aVar.f996a = eVar5;
                    aVar.f997b = arrayList4;
                    map3.put(str3, aVar);
                    int size4 = arrayList4.size();
                    int i14 = 0;
                    while (i14 < size4) {
                        Object obj7 = arrayList4.get(i14);
                        i14++;
                        map2.put((ng.e) obj7, str3);
                    }
                    cc.n nVar2 = ag.g0.f588c;
                }
                r0.f995a = new r0.b(map2, map3);
                for (ng.e eVar6 : map2.keySet()) {
                    e2.f761a.getClass();
                    e2.f769i.getClass();
                    eVar6.j = v1.o(eVar6);
                }
                cc.n nVar3 = ag.g0.f588c;
                return cc.r.f5602a;
            case 1:
                return new hh.y();
            case 2:
                return new bh.d();
            case 3:
                if (hg.b.f24014c && Build.VERSION.SDK_INT >= 23) {
                    String[] strArr2 = Build.SUPPORTED_ABIS;
                    String[] strArr3 = xa.h.f36806a;
                    a.f(2503965933568L, strArr3);
                    if (kotlin.jvm.internal.l.a(strArr2.length != 0 ? strArr2[0] : null, a.f(2568390443008L, strArr3))) {
                        z12 = false;
                    } else {
                        z12 = true;
                    }
                } else {
                    z12 = false;
                }
                return Boolean.valueOf(z12);
            case 4:
                return new fh.j();
            case 5:
                return new gg.a(15);
            case 6:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_search);
            case 7:
                return new cc.j(a.f(193260643418112L, strArr), Integer.valueOf(R.style.Palette_BlueGrayTransparent));
            case 8:
                return a.f(153003914952704L, strArr);
            case 9:
                return a.f(152759101816832L, strArr);
            case 10:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_video_effect_grain);
                a.f(159712653869056L, strArr);
                return string;
            case 11:
                return studio.scillarium.ottnavigator.c.b.f33487e.f33498a.invoke();
            case 12:
                return Boolean.valueOf(kg.v0.a.f26948l);
            case 13:
                return a.f(106197361360896L, strArr);
            case 14:
                return Arrays.asList(new og.l.h(a.f(38195144163328L, strArr), a.f(38229503901696L, strArr), new og.l.d()), new og.l.h(a.f(38341173051392L, strArr), a.f(38358352920576L, strArr), new og.l.f()), new og.l.h(a.f(38431367364608L, strArr), a.f(38461432135680L, strArr), new og.l.d()), new og.l.h(a.f(38577396252672L, strArr), a.f(38598871089152L, strArr), new og.l.g()), new og.l.h(a.f(38697655336960L, strArr), a.f(38719130173440L, strArr), new og.l.e()), new og.l.h(a.f(38800734552064L, strArr), a.f(38822209388544L, strArr), new og.l.c()), new og.l.h(a.f(38929583570944L, strArr), a.f(38963943309312L, strArr), new og.l.a()), new og.l.h(a.f(38968238276608L, strArr), a.f(38989713113088L, strArr), new og.l.b()));
            case 15:
                ag.c0 c0VarA = ag.c0.a.a(6, a.f(100098507800576L, strArr), null);
                ag.c0.c(c0VarA, a.f(100188702113792L, strArr));
                return c0VarA.f570a.build();
            case 16:
                return vg.m0.d.a();
            case 17:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_last_channel);
            case 18:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_another_media_source);
            case 19:
                return new ag.y();
            case 20:
                return a.f(45341969743872L, strArr);
            case 21:
                cc.n nVar4 = vh.p.f35950a;
                Object systemService = vh.p.b().getSystemService("uimode");
                UiModeManager uiModeManager = systemService instanceof UiModeManager ? (UiModeManager) systemService : null;
                return Boolean.valueOf(uiModeManager != null && uiModeManager.getCurrentModeType() == 4);
            case 22:
                return vh.b0.b();
            case 23:
                return a.f(16247861280768L, strArr);
            case 24:
                return new String[]{a.f(16578573762560L, strArr), a.f(16612933500928L, strArr), a.f(16642998272000L, strArr)};
            default:
                return cc.r.f5602a;
        }
    }
}
