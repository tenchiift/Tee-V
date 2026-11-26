package vg;

import ah.e2;
import android.content.SharedPreferences;
import java.io.IOException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import kg.g3;

/* JADX INFO: loaded from: classes4.dex */
public final class u0 extends og.m {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public LinkedHashMap f35719b;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f35720a = ah.a.f(90602335109120L, xa.k.f36809a);

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ArrayList<c> f35721b = new ArrayList<>();
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f35722a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f35723b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f35724c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f35725d;

        public b() {
            String[] strArr = xa.k.f36809a;
            this.f35722a = ah.a.f(87793426497536L, strArr);
            this.f35723b = ah.a.f(87797721464832L, strArr);
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f35726a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f35727b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f35728c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public String f35729d;

        public c() {
            String[] strArr = xa.k.f36809a;
            this.f35726a = ah.a.f(88639535054848L, strArr);
            this.f35729d = ah.a.f(88643830022144L, strArr);
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f35730a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f35731b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f35732c;

        public d() {
            String[] strArr = xa.k.f36809a;
            this.f35730a = ah.a.f(43958990274560L, strArr);
            this.f35731b = ah.a.f(43963285241856L, strArr);
            this.f35732c = ah.a.f(43967580209152L, strArr);
        }
    }

    public static final /* synthetic */ class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f35733a = new int[ng.d.values().length];
    }

    public static ag.c0 S() {
        String[] strArr = xa.k.f36809a;
        ag.c0 c0VarA = ag.c0.a.a(6, ah.a.f(78855599554560L, strArr), null);
        ag.c0.c(c0VarA, ah.a.f(78907139162112L, strArr));
        ag.c0.c(c0VarA, ah.a.f(78924319031296L, strArr));
        return c0VarA;
    }

    @Override // og.m
    public final String C(ng.e eVar) {
        return ah.a.f(79843442032640L, xa.k.f36809a);
    }

    @Override // og.m
    public final List<ng.e> F() {
        String strE;
        try {
            Map<String, ng.c> mapR = R();
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList(10);
            ArrayList arrayListQ = Q();
            int size = arrayListQ.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayListQ.get(i10);
                i10++;
                b bVar = (b) obj;
                ng.e eVar = new ng.e();
                eVar.w(bVar.f35722a, bVar.f35723b);
                String str = bVar.f35723b;
                eVar.f29045c = str;
                if (xc.l.q(str, ah.a.f(78958678769664L, xa.k.f36809a), false)) {
                    androidx.lifecycle.s.q(eVar.f29045c, arrayList2);
                    eVar.x((String) arrayList2.get(0));
                }
                ng.c cVar = (ng.c) ((LinkedHashMap) mapR).get(String.valueOf(bVar.f35724c));
                if (cVar != null) {
                    eVar.f29048f = cVar;
                    String str2 = "http://tvclub.us/logo/200_115_0/" + bVar.f35722a + ".png";
                    if (str2 != null && !xc.n.J(str2) && xc.n.y(str2, "://", false) && xc.l.w(str2, "http", false) && (strE = ag.h0.E(str2)) != null) {
                        eVar.f29047e = strE;
                    }
                    eVar.f29052k = bVar.f35725d > 0;
                    arrayList.add(eVar);
                }
            }
            return arrayList;
        } catch (IOException e10) {
            og.b0.b(e10);
            return dc.u.f21755a;
        }
    }

    @Override // og.m
    public final void H(List list, final hh.o oVar, final hh.n nVar) throws InterruptedException {
        int i10;
        String[] strArr = xa.k.f36809a;
        ah.a.f(79010218377216L, strArr);
        ah.a.f(79048873082880L, strArr);
        ah.a.f(79074642886656L, strArr);
        ArrayList arrayListT = dc.s.T(list, 20);
        int size = arrayListT.size();
        int i11 = 0;
        while (i11 < size) {
            int i12 = i11 + 1;
            List list2 = (List) arrayListT.get(i11);
            og.a0.a aVar = this.f30064a;
            if (aVar == null) {
                aVar = null;
            }
            if (!aVar.f29895k) {
                return;
            }
            List list3 = list2;
            int iC = dc.a0.c(dc.m.O(list3));
            if (iC < 16) {
                iC = 16;
            }
            final LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
            for (Object obj : list3) {
                linkedHashMap.put(((ng.e) obj).f29043a, obj);
            }
            final String strH0 = dc.s.h0(linkedHashMap.keySet(), ah.a.f(79001628442624L, strArr), null, null, null, 62);
            if (g3.B1.l(true)) {
                int iMin = ((int) 336.0d) / 24;
                int iT = (int) g3.K0.t(true);
                if (iT > 0) {
                    iMin = Math.min(iMin, iT);
                }
                i10 = iMin * (-1);
            } else {
                i10 = 0;
            }
            og.a0.a aVar2 = this.f30064a;
            int iMin2 = hh.o.a(aVar2 != null ? aVar2 : null) ? Math.min(-1, Math.abs(i10)) : Math.min(-7, Math.abs(i10));
            e2 e2Var = e2.f761a;
            dc.r rVar = new dc.r(new uc.f(iMin2, 2, 1));
            pc.l lVar = new pc.l() { // from class: vg.t0
                @Override // pc.l
                public final Object invoke(Object obj2) throws Throwable {
                    ArrayList arrayList;
                    u0 u0Var = this.f35714a;
                    String str = strH0;
                    hh.o oVar2 = oVar;
                    LinkedHashMap linkedHashMap2 = linkedHashMap;
                    hh.n nVar2 = nVar;
                    Integer num = (Integer) obj2;
                    num.getClass();
                    String[] strArr2 = xa.k.f36809a;
                    try {
                        ArrayList arrayList2 = new ArrayList();
                        ArrayList arrayListP = u0Var.P((int) ((oVar2.f24101b + ag.h0.r(num)) / ((long) 1000)), str);
                        int size2 = arrayListP.size();
                        int i13 = 0;
                        while (i13 < size2) {
                            Object obj3 = arrayListP.get(i13);
                            i13++;
                            u0.a aVar3 = (u0.a) obj3;
                            String str2 = aVar3.f35720a;
                            ArrayList<u0.c> arrayList3 = aVar3.f35721b;
                            ng.e eVar = (ng.e) linkedHashMap2.get(str2);
                            if (eVar == null || arrayList3.isEmpty()) {
                                arrayList = arrayListP;
                            } else {
                                arrayList2.clear();
                                ah.a.f(79856326934528L, strArr2);
                                for (u0.c cVar : arrayList3) {
                                    ah.a.f(79916456476672L, strArr2);
                                    u0.c cVar2 = cVar;
                                    fg.c cVar3 = new fg.c(((long) cVar2.f35727b) * 1000, ((long) cVar2.f35728c) * 1000, eVar.f29043a);
                                    cVar3.f22868a = cVar2.f35726a;
                                    cVar3.f22869b = ag.h0.E(cVar2.f35729d);
                                    arrayList2.add(cVar3);
                                    arrayListP = arrayListP;
                                }
                                arrayList = arrayListP;
                                nVar2.a(arrayList2, eVar);
                            }
                            arrayListP = arrayList;
                        }
                    } catch (Exception e10) {
                        og.b0.b(e10);
                    }
                    return cc.r.f5602a;
                }
            };
            e2Var.getClass();
            e2.b(rVar, lVar, 3);
            i11 = i12;
        }
    }

    public final String N() {
        og.a0.a aVar = this.f30064a;
        String str = (aVar != null ? aVar : null).f29891f;
        if (aVar == null) {
            aVar = null;
        }
        String str2 = aVar.f29892g;
        return a4.b.j(str + (str2 != null ? a4.b.j(str2) : null));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final String O(ng.e eVar, Long l10) {
        String string;
        kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
        String[] strArr = xa.k.f36809a;
        try {
            if (l10 == null) {
                ag.c0 c0VarS = S();
                ag.c0.c(c0VarS, ah.a.f(79224966742016L, strArr));
                c0VarS.a(N(), ah.a.f(79246441578496L, strArr));
                c0VarS.a(eVar.f29043a, ah.a.f(79272211382272L, strArr));
                c0VarS.a(ah.a.f(79332340924416L, strArr), ah.a.f(79289391251456L, strArr));
                string = c0VarS.f570a.toString();
            } else {
                ag.c0 c0VarS2 = S();
                ag.c0.c(c0VarS2, ah.a.f(79353815760896L, strArr));
                c0VarS2.a(N(), ah.a.f(79370995630080L, strArr));
                c0VarS2.a(eVar.f29043a, ah.a.f(79396765433856L, strArr));
                c0VarS2.a(l10, ah.a.f(79413945303040L, strArr));
                c0VarS2.a(ah.a.f(79478369812480L, strArr), ah.a.f(79435420139520L, strArr));
                string = c0VarS2.f570a.toString();
            }
            bg.f.p(string, null, false, null, null, null, new gh.i(a0Var, 1), 62);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
        return (String) a0Var.f27018a;
    }

    public final ArrayList P(int i10, String str) {
        ArrayList arrayList = new ArrayList();
        try {
            ag.c0 c0VarS = S();
            String[] strArr = xa.k.f36809a;
            ag.c0.c(c0VarS, ah.a.f(79667348373504L, strArr));
            c0VarS.a(N(), ah.a.f(79684528242688L, strArr));
            c0VarS.a(str, ah.a.f(79710298046464L, strArr));
            c0VarS.a(Integer.valueOf(i10), ah.a.f(79748952752128L, strArr));
            c0VarS.a(ah.a.f(79791902425088L, strArr), ah.a.f(79770427588608L, strArr));
            c0VarS.a(ah.a.f(79830557130752L, strArr), ah.a.f(79800492359680L, strArr));
            bg.f.p(c0VarS.f570a.toString(), null, false, null, null, null, new hh.s(1, arrayList), 62);
            return arrayList;
        } catch (Exception e10) {
            ag.g0.b(e10, null);
            return arrayList;
        }
    }

    public final ArrayList Q() {
        ArrayList arrayList = new ArrayList();
        try {
            ag.c0 c0VarS = S();
            String[] strArr = xa.k.f36809a;
            ag.c0.c(c0VarS, ah.a.f(79499844648960L, strArr));
            c0VarS.a(N(), ah.a.f(79538499354624L, strArr));
            c0VarS.a(ah.a.f(79581449027584L, strArr), ah.a.f(79564269158400L, strArr));
            c0VarS.a(ah.a.f(79624398700544L, strArr), ah.a.f(79598628896768L, strArr));
            c0VarS.a(ah.a.f(79654463471616L, strArr), ah.a.f(79637283602432L, strArr));
            bg.f.p(c0VarS.f570a.toString(), null, false, null, null, null, new hh.e0(arrayList, 6), 62);
            return arrayList;
        } catch (Exception e10) {
            ag.g0.b(e10, null);
            return arrayList;
        }
    }

    public final Map<String, ng.c> R() {
        ng.c cVar;
        String[] strArr = xa.k.f36809a;
        LinkedHashMap linkedHashMap = this.f35719b;
        if (linkedHashMap != null) {
            return linkedHashMap;
        }
        ArrayList arrayList = new ArrayList();
        try {
            ag.c0 c0VarS = S();
            ag.c0.c(c0VarS, ah.a.f(79169132167168L, strArr));
            c0VarS.a(N(), ah.a.f(79199196938240L, strArr));
            bg.f.p(c0VarS.f570a.toString(), null, false, null, null, null, new jh.e(arrayList, 7), 62);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
        int iC = dc.a0.c(dc.m.O(arrayList));
        if (iC < 16) {
            iC = 16;
        }
        LinkedHashMap linkedHashMap2 = new LinkedHashMap(iC);
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            d dVar = (d) obj;
            String str = dVar.f35730a;
            ng.d dVarB = ng.d.a.b(ng.d.f29025f, dVar.f35731b);
            if (dVarB == null) {
                dVarB = ng.d.a.a(dVar.f35732c, null);
            }
            if ((dVarB == null ? -1 : e.f35733a[dVarB.ordinal()]) == -1) {
                og.i iVar = og.i.Generic;
                String str2 = dVar.f35730a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b bVarA = studio.scillarium.ottnavigator.b.a.a();
                String language = vh.z.f36032b;
                if (language == null) {
                    if (bVarA == null) {
                        bVarA = studio.scillarium.ottnavigator.b.a.a();
                    }
                    SharedPreferences sharedPreferencesA = s1.a.a(bVarA);
                    language = studio.scillarium.ottnavigator.a.f33449b.get("ui-lang");
                    if (language == null) {
                        language = Locale.getDefault().getLanguage();
                    }
                    String strE = ag.h0.E(sharedPreferencesA.getString(g3.f26711m1.f26789a, language));
                    if (strE != null) {
                        language = strE;
                    }
                    vh.z.f36032b = language;
                }
                cVar = new ng.c(iVar, str2, kotlin.jvm.internal.l.a(language, ah.a.f(78945793867776L, strArr)) ? dVar.f35732c : dVar.f35731b);
            } else {
                cVar = new ng.c(dVarB.f29038a, dVar.f35730a, vh.z.c() ? dVarB.f29039b : dVarB.f29040c);
            }
            linkedHashMap2.put(str, cVar);
        }
        this.f35719b = linkedHashMap2;
        return linkedHashMap2;
    }

    @Override // og.m
    public final double d() {
        return 336.0d;
    }

    @Override // og.m
    public final String f(ng.e eVar) {
        ah.a.f(78967268704256L, xa.k.f36809a);
        return O(eVar, null);
    }

    @Override // og.m
    public final String m(ng.e eVar, ng.h hVar, int i10) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(79113297592320L, strArr);
        ah.a.f(79147657330688L, strArr);
        return O(eVar, Long.valueOf(((long) hVar.f29066c) + ((long) i10)));
    }

    @Override // og.m
    public final boolean r() {
        return true;
    }

    @Override // og.m
    public final boolean s() {
        return true;
    }

    @Override // og.m
    public final boolean t() {
        og.a0.a aVar = this.f30064a;
        if ((aVar != null ? aVar : null).f29891f == null) {
            return false;
        }
        if (aVar == null) {
            aVar = null;
        }
        return aVar.f29892g != null;
    }
}
