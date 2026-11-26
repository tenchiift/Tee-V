package vg;

import ah.d5;
import java.io.BufferedReader;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public final class q extends og.m {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final cc.n f35702b = new cc.n(new ah.m0(19));

    public static ng.e Q(jh.j jVar, String str, ng.c cVar) {
        int i10;
        int iG;
        ng.e eVar = new ng.e();
        String str2 = null;
        eVar.w(null, jVar.f25967c.f22868a);
        fg.c cVar2 = jVar.f25967c;
        eVar.f29045c = cVar2.f22868a;
        String strConcat = cVar2.f22882p;
        if (strConcat != null) {
            int iH = xc.n.H(strConcat, "://", 0, false, 6);
            if (iH >= 0 && (iG = xc.n.G(strConcat, '/', (i10 = iH + 3), 4)) >= 0) {
                int iH2 = xc.n.H(strConcat.substring(iG), strConcat.substring(i10, iG), 1, false, 4);
                if (iH2 >= 0) {
                    strConcat = strConcat.substring(0, i10).concat(strConcat.substring(iG + iH2));
                }
            }
            str2 = strConcat;
        }
        eVar.f29047e = str2;
        eVar.f29049g = str;
        eVar.f29048f = cVar;
        return eVar;
    }

    @Override // og.m
    public final List<ng.e> F() {
        String[] strArr;
        int i10;
        String str;
        String strP = P();
        int length = strP.length();
        dc.u uVar = dc.u.f21755a;
        if (length == 0) {
            return uVar;
        }
        String str2 = null;
        d5.a aVar = new d5.a(null, 15);
        try {
            ArrayList arrayListE = R().e(strP, aVar);
            ArrayList arrayList = new ArrayList();
            int size = arrayListE.size();
            boolean z10 = false;
            int i11 = 0;
            while (true) {
                strArr = xa.k.f36809a;
                if (i11 >= size) {
                    break;
                }
                Object obj = arrayListE.get(i11);
                i11++;
                jh.j jVar = (jh.j) obj;
                String lowerCase = jVar.f25967c.f22868a;
                if (lowerCase.length() != 0) {
                    Locale locale = Locale.getDefault();
                    ah.a.f(82381767704576L, strArr);
                    lowerCase = lowerCase.toLowerCase(locale);
                    ah.a.f(82450487181312L, strArr);
                }
                if (jVar.f25975l != null && !xc.n.y(lowerCase, ah.a.f(82523501625344L, strArr), false) && !xc.n.y(lowerCase, ah.a.f(82557861363712L, strArr), false) && !xc.n.y(lowerCase, ah.a.f(82583631167488L, strArr), false)) {
                    arrayList.add(obj);
                }
            }
            ArrayList<ng.e> arrayList2 = new ArrayList<>();
            int size2 = arrayList.size();
            int i12 = 0;
            while (i12 < size2) {
                i12++;
                String str3 = ((jh.j) arrayList.get(i12)).f25975l;
                try {
                    if (xc.n.y(str3, ah.a.f(82617990905856L, strArr), z10)) {
                        try {
                            N(str3, arrayList2);
                        } catch (Exception e10) {
                            e = e10;
                            str = str2;
                            i10 = size2;
                            ag.g0.b(e, str);
                            size2 = i10;
                            str2 = str;
                            z10 = false;
                        }
                    } else {
                        ArrayList arrayListE2 = R().e(str3, aVar);
                        int size3 = arrayListE2.size();
                        int i13 = 0;
                        while (i13 < size3) {
                            i13++;
                            jh.j jVar2 = (jh.j) arrayListE2.get(i13);
                            String str4 = jVar2.f25975l;
                            if (str4 != null) {
                                try {
                                    String lowerCase2 = jVar2.f25967c.f22868a;
                                    if (lowerCase2.length() != 0) {
                                        Locale locale2 = Locale.getDefault();
                                        ah.a.f(82639465742336L, strArr);
                                        lowerCase2 = lowerCase2.toLowerCase(locale2);
                                        ah.a.f(82708185219072L, strArr);
                                    }
                                    z10 = false;
                                    if (!xc.n.y(lowerCase2, ah.a.f(82781199663104L, strArr), false)) {
                                        i10 = size2;
                                        try {
                                            try {
                                                if (!xc.n.y(lowerCase2, ah.a.f(82815559401472L, strArr), false)) {
                                                    try {
                                                        if (xc.n.y(str4, ah.a.f(82841329205248L, strArr), false)) {
                                                            N(str4, arrayList2);
                                                        } else {
                                                            O(str4, jVar2.f25967c.f22868a, arrayList2, aVar);
                                                        }
                                                    } catch (Exception e11) {
                                                        ag.g0.b(e11, null);
                                                    }
                                                }
                                                size2 = i10;
                                                z10 = false;
                                            } catch (Exception e12) {
                                                e = e12;
                                                str = null;
                                                ag.g0.b(e, str);
                                                size2 = i10;
                                                str2 = str;
                                                z10 = false;
                                            }
                                        } catch (Exception e13) {
                                            e = e13;
                                            str = null;
                                            ag.g0.b(e, str);
                                            size2 = i10;
                                            str2 = str;
                                            z10 = false;
                                        }
                                    }
                                } catch (Exception e14) {
                                    e = e14;
                                    i10 = size2;
                                }
                            }
                        }
                        str2 = null;
                    }
                } catch (Exception e15) {
                    e = e15;
                    i10 = size2;
                }
            }
            return arrayList2;
        } catch (Exception e16) {
            ag.g0.b(e16, null);
            return uVar;
        }
    }

    @Override // og.m
    public final List<jh.j> G(jh.j jVar, d5.a aVar) {
        Object obj;
        String lowerCase;
        String[] strArr = xa.k.f36809a;
        ah.a.f(82983063126016L, strArr);
        dc.u uVar = dc.u.f21755a;
        if (jVar == null) {
            String strP = P();
            if (strP.length() != 0) {
                try {
                    ArrayList arrayListE = R().e(strP, aVar);
                    int size = arrayListE.size();
                    int i10 = 0;
                    do {
                        if (i10 >= size) {
                            obj = null;
                            break;
                        }
                        obj = arrayListE.get(i10);
                        i10++;
                        lowerCase = ((jh.j) obj).f25967c.f22868a;
                        if (lowerCase.length() != 0) {
                            Locale locale = Locale.getDefault();
                            ah.a.f(83000242995200L, strArr);
                            lowerCase = lowerCase.toLowerCase(locale);
                            ah.a.f(83068962471936L, strArr);
                        }
                    } while (!xc.n.y(lowerCase, ah.a.f(83141976915968L, strArr), false));
                    jh.j jVar2 = (jh.j) obj;
                    if (jVar2 != null && jVar2.f25975l != null) {
                        return R().d(aVar, null, jVar2);
                    }
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                    return uVar;
                }
            }
        } else if (jVar.f25975l != null) {
            return R().d(aVar, aVar.f751d, jVar);
        }
        return uVar;
    }

    public final void N(String str, final ArrayList<ng.e> arrayList) {
        bg.f fVar = bg.f.f4679a;
        BufferedReader bufferedReaderO = bg.f.o(str, (Map) this.f35702b.getValue(), null, 12);
        if (bufferedReaderO == null) {
            return;
        }
        final HashMap map = new HashMap();
        new fh.g(bufferedReaderO, new gh.f(null, new pc.p() { // from class: vg.p
            @Override // pc.p
            public final Object invoke(Object obj, Object obj2) {
                ng.c cVar;
                Map map2 = (Map) obj;
                String str2 = (String) obj2;
                String[] strArr = xa.k.f36809a;
                ah.a.f(83227876261888L, strArr);
                ah.a.f(83249351098368L, strArr);
                String str3 = (String) map2.get(fh.g.b.f22925e);
                if (str3 == null) {
                    return cc.r.f5602a;
                }
                String str4 = (String) map2.get(fh.g.b.f22927g);
                if (str4 != null) {
                    HashMap map3 = map;
                    Object cVar2 = map3.get(str4);
                    if (cVar2 == null) {
                        cVar2 = new ng.c(og.i.Generic, str4, str4);
                        map3.put(str4, cVar2);
                    }
                    cVar = (ng.c) cVar2;
                } else {
                    cVar = null;
                }
                ng.e eVar = new ng.e();
                eVar.w(null, str3);
                eVar.f29045c = str3;
                eVar.f29047e = (String) map2.get(fh.g.b.f22932m);
                eVar.f29049g = str2;
                eVar.f29048f = cVar;
                arrayList.add(eVar);
                return cc.r.f5602a;
            }
        }, 11));
    }

    public final void O(String str, String str2, ArrayList<ng.e> arrayList, d5.a aVar) {
        ArrayList arrayListE = R().e(str, aVar);
        ng.c cVar = new ng.c(og.i.Generic, str2, str2);
        int size = arrayListE.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayListE.get(i10);
            i10++;
            jh.j jVar = (jh.j) obj;
            String str3 = jVar.f25975l;
            if (str3 == null || !xc.n.y(str3, ah.a.f(82862804041728L, xa.k.f36809a), false)) {
                String str4 = jVar.j;
                if (str4 != null) {
                    arrayList.add(Q(jVar, str4, cVar));
                }
            } else {
                arrayList.add(Q(jVar, str3, cVar));
            }
        }
    }

    public final String P() {
        String strT;
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        String str = aVar.f29893h;
        String[] strArr = xa.k.f36809a;
        if (str == null || (strT = xc.l.t(str, ah.a.f(82197084110848L, strArr), ah.a.f(82205674045440L, strArr), false)) == null) {
            return ah.a.f(82209969012736L, strArr);
        }
        ag.c0 c0VarA = ag.c0.a.a(4, ah.a.f(82214263980032L, strArr), null);
        c0VarA.a(ah.a.f(82317343195136L, strArr), ah.a.f(82270098554880L, strArr));
        c0VarA.a(strT, ah.a.f(82347407966208L, strArr));
        return c0VarA.f570a.toString();
    }

    public final jh.f0 R() {
        return new jh.f0((Map) this.f35702b.getValue());
    }

    @Override // og.m
    public final String f(ng.e eVar) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(82905753714688L, strArr);
        String str = eVar.f29049g;
        if (str != null) {
            if (!xc.n.y(str, ah.a.f(82940113453056L, strArr), false)) {
                return str;
            }
            try {
                jh.j jVar = (jh.j) dc.s.c0(R().e(str, new d5.a(null, 15)));
                if (jVar != null) {
                    return jVar.j;
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
                return null;
            }
        }
        return null;
    }
}
