package ah;

import android.app.Activity;
import android.util.JsonReader;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.Reader;
import java.net.HttpCookie;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import studio.scillarium.ottnavigator.MainActivity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class e4 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f776a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f777b;

    public /* synthetic */ e4(Object obj, int i10) {
        this.f776a = i10;
        this.f777b = obj;
    }

    /* JADX WARN: Code duplicated, block: B:67:0x0139  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r13v34, types: [T, java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v15, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r5v16, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r5v17, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r5v7 */
    /* JADX WARN: Type inference failed for: r5v8, types: [java.util.List<java.lang.String>] */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        boolean z10;
        ?? SingletonList;
        long jS;
        int i10 = 1;
        switch (this.f776a) {
            case 0:
                return Boolean.valueOf(((d5) this.f777b).f746g.contains(((jh.j) obj).f25967c.f22868a));
            case 1:
                studio.scillarium.ottnavigator.c cVar = (studio.scillarium.ottnavigator.c) this.f777b;
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                cVar.W();
                studio.scillarium.ottnavigator.c.k0(cVar, false, false, 7);
                boolean z11 = MainActivity.f33393p;
                return cc.r.f5602a;
            case 2:
                vg.x xVar = (vg.x) this.f777b;
                Map map = (Map) obj;
                fh.a.c cVar2 = fh.a.f22888b;
                String str = (String) map.get(fh.g.c.CATCHUP);
                cVar2.getClass();
                fh.a aVarA = fh.a.c.a(str);
                if (aVarA == null && (aVarA = fh.a.c.a((String) map.get(fh.g.c.CATCHUP_TYPE))) == null) {
                    aVarA = xVar.f35755i;
                }
                xVar.f35755i = aVarA;
                og.a0.a aVar = xVar.f30064a;
                if (aVar == null) {
                    aVar = null;
                }
                if (aVar.f29897m.d("a:t") != null) {
                    z10 = true;
                } else {
                    og.a0.a aVar2 = xVar.f30064a;
                    if (aVar2 == null) {
                        aVar2 = null;
                    }
                    if (ag.h0.A(0, aVar2.f29897m.d("a:d")) > 0 || xVar.f35755i != null || map.containsKey(fh.g.c.CATCHUP_DAYS) || map.containsKey(fh.g.c.CATCHUP_TIME) || xVar.f35752f) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                }
                xVar.f35752f = z10;
                xVar.U((String) map.get(fh.g.c.CATCHUP_DAYS), (String) map.get(fh.g.c.CATCHUP_TIME));
                String str2 = (String) map.get(fh.g.c.URL_TVG);
                if (str2 == null || xc.n.J(str2) || xc.l.q(str2, ".zip", false)) {
                    SingletonList = 0;
                } else if (xc.n.z(str2, ',')) {
                    List listW = xc.n.W(str2, new char[]{','}, 6);
                    SingletonList = new ArrayList();
                    Iterator it = listW.iterator();
                    while (it.hasNext()) {
                        String strE = ag.h0.E((String) it.next());
                        if (strE != null) {
                            SingletonList.add(strE);
                        }
                    }
                } else if (xc.n.z(str2, ';')) {
                    List listW2 = xc.n.W(str2, new char[]{';'}, 6);
                    SingletonList = new ArrayList();
                    Iterator it2 = listW2.iterator();
                    while (it2.hasNext()) {
                        String strE2 = ag.h0.E((String) it2.next());
                        if (strE2 != null) {
                            SingletonList.add(strE2);
                        }
                    }
                } else {
                    SingletonList = Collections.singletonList(str2);
                }
                xVar.f35754h = SingletonList;
                xVar.f35756k = ag.h0.E((String) map.get(fh.g.c.URL_LOGO));
                xVar.j = (String) map.get(fh.g.c.CATCHUP_SOURCE);
                String str3 = (String) map.get(fh.g.c.MAX_CONN);
                xVar.f35757l = str3 != null ? xc.k.n(10, str3) : null;
                String str4 = (String) map.get(fh.g.c.BILLED_TILL);
                if (str4 != null) {
                    xVar.f35758m = Integer.valueOf(ag.h0.A(0, str4));
                }
                String str5 = (String) map.get(fh.g.c.BILLED_MSG);
                if (str5 != null) {
                    xVar.f35759n = str5;
                }
                String str6 = (String) map.get(fh.g.c.REFRESH);
                if (str6 != null) {
                    int iA = ag.h0.A(0, str6);
                    Integer numValueOf = Integer.valueOf(iA);
                    if (iA <= 0) {
                        numValueOf = null;
                    }
                    if (numValueOf != null) {
                        int iIntValue = numValueOf.intValue();
                        if (iIntValue >= 300) {
                            jS = ((long) (Integer.valueOf(iIntValue).doubleValue() * 1000)) / 60000;
                        } else {
                            if (iIntValue <= 24) {
                                jS = ag.h0.s(Integer.valueOf(iIntValue)) / 60000;
                            }
                            xVar.f35763r = Math.max(10, iIntValue);
                        }
                        iIntValue = (int) jS;
                        xVar.f35763r = Math.max(10, iIntValue);
                    }
                }
                xVar.f35765t = -1L;
                String str7 = (String) map.get(fh.g.c.REFRESH_AT);
                if (str7 != null) {
                    long time = 0;
                    try {
                        Date date = ((SimpleDateFormat) vh.n.f35941b.f621b.get()).parse(str7);
                        if (date != null) {
                            time = date.getTime();
                        }
                    } catch (Exception unused) {
                        cc.n nVar = ag.g0.f588c;
                    }
                    Long lValueOf = Long.valueOf(time);
                    cc.n nVar2 = ag.g0.f588c;
                    Long l10 = time > System.currentTimeMillis() + ag.g0.f586a ? lValueOf : null;
                    if (l10 != null) {
                        xVar.f35765t = l10.longValue();
                    }
                    break;
                }
                String strE3 = ag.h0.E((String) map.get(fh.g.c.VOD_LIBRARY));
                if (strE3 != null) {
                    xVar.f35760o = true;
                    xVar.f35761p = strE3;
                }
                return cc.r.f5602a;
            case 3:
                vg.g0 g0Var = (vg.g0) this.f777b;
                HttpCookie httpCookie = (HttpCookie) obj;
                String[] strArr = xa.k.f36809a;
                a.f(66795331387392L, strArr);
                ag.z<String, HttpCookie> zVar = g0Var.f35647l;
                String name = httpCookie.getName();
                a.f(66808216289280L, strArr);
                zVar.i(name, httpCookie);
                return cc.r.f5602a;
            case 4:
                vg.c1 c1Var = (vg.c1) this.f777b;
                ng.e eVar = (ng.e) obj;
                a.f(68577742815232L, xa.k.f36809a);
                String strA = c1Var.a(Collections.singletonList(eVar));
                if (strA != null) {
                    cc.n nVar3 = ag.g0.f588c;
                    xa.k.a(68539088109568L);
                    BufferedReader bufferedReaderO = bg.f.o(strA, null, null, 14);
                    if (bufferedReaderO != null) {
                        try {
                            cc.n nVar4 = ag.k.f605a;
                            JsonReader jsonReaderE = ag.k.e(bufferedReaderO);
                            try {
                                ag.k.d(jsonReaderE, new kg.m1(jsonReaderE, c1Var, eVar, i10));
                                cc.r rVar = cc.r.f5602a;
                                jsonReaderE.close();
                                bufferedReaderO.close();
                            } catch (Throwable th2) {
                                try {
                                    throw th2;
                                } catch (Throwable th3) {
                                    jd.a.c(jsonReaderE, th2);
                                    throw th3;
                                }
                            }
                        } catch (Throwable th4) {
                            try {
                                throw th4;
                            } catch (Throwable th5) {
                                jd.a.c(bufferedReaderO, th4);
                                throw th5;
                            }
                        }
                    }
                }
                return cc.r.f5602a;
            case 5:
                mg.c cVar3 = (mg.c) this.f777b;
                wh.t0 t0Var = wh.a.f36431a;
                wh.a.d(wh.t0.c.a((String) obj));
                cVar3.invoke(Boolean.valueOf(wh.a.f36431a != null));
                return cc.r.f5602a;
            case 6:
                pc.l lVar = (pc.l) this.f777b;
                wh.t0 t0Var2 = wh.a.f36431a;
                wh.a.d(wh.t0.c.a((String) obj));
                lVar.invoke(Boolean.valueOf(wh.a.f36431a != null));
                return cc.r.f5602a;
            default:
                ((kotlin.jvm.internal.a0) this.f777b).f27018a = nc.f.c((Reader) obj);
                return cc.r.f5602a;
        }
    }
}
