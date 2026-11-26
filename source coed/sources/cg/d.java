package cg;

import ag.c0;
import ag.g0;
import ag.h0;
import ah.d5;
import ah.e2;
import ah.r0;
import android.app.Activity;
import android.content.Context;
import android.os.Handler;
import android.util.JsonReader;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import jh.a0;
import kg.g3;
import kg.v0;
import kg.z0;
import oh.h3;
import oh.i3;
import oh.j3;
import org.msgpack.core.buffer.OutputStreamBufferOutput;
import sh.b2;
import studio.scillarium.ottnavigator.R;
import vh.b0;
import vh.m1;
import vh.y0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5850a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5851b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f5852c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f5853d;

    public /* synthetic */ d(JsonReader jsonReader, String str, a0 a0Var) {
        this.f5850a = 2;
        this.f5852c = jsonReader;
        this.f5851b = str;
        this.f5853d = a0Var;
    }

    public /* synthetic */ d(Object obj, Object obj2, Object obj3, int i10) {
        this.f5850a = i10;
        this.f5851b = obj;
        this.f5852c = obj2;
        this.f5853d = obj3;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0109  */
    /* JADX WARN: Code duplicated, block: B:137:0x0469  */
    /* JADX WARN: Code duplicated, block: B:140:0x0473  */
    /* JADX WARN: Code duplicated, block: B:143:0x0482  */
    /* JADX WARN: Code duplicated, block: B:145:0x0492  */
    /* JADX WARN: Code duplicated, block: B:148:0x04cf  */
    /* JADX WARN: Code duplicated, block: B:151:0x04de  */
    /* JADX WARN: Code duplicated, block: B:152:0x04df A[Catch: Exception -> 0x04f5, TryCatch #7 {Exception -> 0x04f5, blocks: (B:149:0x04d6, B:153:0x04e7, B:155:0x04ed, B:158:0x04f7, B:162:0x0507, B:152:0x04df), top: B:209:0x04d6 }] */
    /* JADX WARN: Code duplicated, block: B:155:0x04ed A[Catch: Exception -> 0x04f5, TryCatch #7 {Exception -> 0x04f5, blocks: (B:149:0x04d6, B:153:0x04e7, B:155:0x04ed, B:158:0x04f7, B:162:0x0507, B:152:0x04df), top: B:209:0x04d6 }] */
    /* JADX WARN: Code duplicated, block: B:170:0x054b A[Catch: all -> 0x05a4, TryCatch #3 {all -> 0x05a4, blocks: (B:168:0x0542, B:170:0x054b, B:175:0x0583, B:171:0x054f, B:172:0x055e, B:174:0x0564), top: B:201:0x0542, outer: #1 }] */
    /* JADX WARN: Code duplicated, block: B:171:0x054f A[Catch: all -> 0x05a4, TryCatch #3 {all -> 0x05a4, blocks: (B:168:0x0542, B:170:0x054b, B:175:0x0583, B:171:0x054f, B:172:0x055e, B:174:0x0564), top: B:201:0x0542, outer: #1 }] */
    /* JADX WARN: Code duplicated, block: B:174:0x0564 A[Catch: all -> 0x05a4, LOOP:2: B:172:0x055e->B:174:0x0564, LOOP_END, TryCatch #3 {all -> 0x05a4, blocks: (B:168:0x0542, B:170:0x054b, B:175:0x0583, B:171:0x054f, B:172:0x055e, B:174:0x0564), top: B:201:0x0542, outer: #1 }] */
    /* JADX WARN: Code duplicated, block: B:189:0x05b1  */
    /* JADX WARN: Code duplicated, block: B:215:0x048a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:220:0x0507 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:224:0x04c9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:43:0x01e0  */
    @Override // pc.a
    public final Object invoke() {
        HashMap map;
        HashMap map2;
        LinkedHashMap linkedHashMap;
        String str;
        int iCurrentTimeMillis;
        int iMax;
        String lowerCase;
        Object obj;
        Object obj2;
        int iIntValue;
        HashMap map3;
        oe.i iVar;
        Iterator it;
        String lowerCase2;
        String strW;
        og.v vVarP;
        og.a0.a aVar;
        int i10 = this.f5850a;
        int i11 = 3;
        Object obj3 = this.f5853d;
        Object obj4 = this.f5852c;
        boolean z10 = false;
        Object obj5 = this.f5851b;
        switch (i10) {
            case 0:
                String str2 = (String) obj5;
                byte[] bArr = (byte[]) obj4;
                Long l10 = (Long) obj3;
                eg.d dVarA = k.a();
                if (dVarA != null) {
                    dVarA.j(str2, bArr, l10);
                }
                k.m(str2, bArr);
                return cc.r.f5602a;
            case 1:
                og.a0.a aVar2 = (og.a0.a) obj5;
                List<ng.e> list = (List) obj4;
                gh.l lVar = (gh.l) obj3;
                int i12 = aVar2.f29886a;
                Context context = k.f5863a;
                byte[] bArrC = k.c("fs/knch/" + i12);
                try {
                    try {
                        if (bArrC != null) {
                            try {
                                map2 = new HashMap();
                                ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(bArrC);
                                try {
                                    oe.m mVarB = oe.g.b(byteArrayInputStream);
                                    try {
                                        mVarB.v();
                                        if (mVarB.d() == oe.b.f29812f) {
                                            mVarB.D();
                                            linkedHashMap = null;
                                        } else {
                                            int iA = mVarB.A();
                                            linkedHashMap = new LinkedHashMap(iA);
                                            int i13 = 0;
                                            while (i13 < iA) {
                                                oe.b bVarD = mVarB.d();
                                                int i14 = bVarD == null ? -1 : ag.m.a.f610a[bVarD.ordinal()];
                                                if (i14 != 1) {
                                                    int i15 = i14;
                                                    if (i15 == 2 || i15 == i11 || i15 == 4) {
                                                        byte[] bArr2 = new byte[mVarB.s()];
                                                        mVarB.p(bArr2);
                                                        str = new String(bArr2, xc.a.f36811b);
                                                    } else {
                                                        str = mVarB.G();
                                                    }
                                                } else {
                                                    mVarB.D();
                                                    str = null;
                                                }
                                                if (str == null) {
                                                    str = "";
                                                }
                                                linkedHashMap.put(str, Integer.valueOf(mVarB.x()));
                                                i13++;
                                                i11 = 3;
                                            }
                                        }
                                        if (linkedHashMap != null) {
                                            map2.putAll(linkedHashMap);
                                            cc.r rVar = cc.r.f5602a;
                                        }
                                        mVarB.close();
                                        byteArrayInputStream.close();
                                        break;
                                    } catch (Throwable th2) {
                                        try {
                                            throw th2;
                                        } catch (Throwable th3) {
                                            jd.a.c(mVarB, th2);
                                            throw th3;
                                        }
                                    }
                                } catch (Throwable th4) {
                                    try {
                                        throw th4;
                                    } catch (Throwable th5) {
                                        jd.a.c(byteArrayInputStream, th4);
                                        throw th5;
                                    }
                                }
                            } catch (Exception e10) {
                                g0.b(e10, null);
                                map = new HashMap();
                                map2 = map;
                            }
                            if (map2.isEmpty()) {
                                it = list.iterator();
                                while (it.hasNext()) {
                                    lowerCase2 = ((ng.e) it.next()).f29045c;
                                    if (lowerCase2.length() == 0) {
                                        lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
                                    }
                                    map2.put(lowerCase2, 0);
                                }
                            } else {
                                cc.n nVar = g0.f588c;
                                iCurrentTimeMillis = (int) ((System.currentTimeMillis() + g0.f586a) / ((long) 1000));
                                iMax = (int) (Math.max(lVar.f23575d, (System.currentTimeMillis() + g0.f586a) - h0.r(7)) / 1000);
                                g3.f26686i.getClass();
                                boolean zK = g3.a.k();
                                for (ng.e eVar : list) {
                                    try {
                                        lowerCase = eVar.f29045c;
                                        if (lowerCase.length() == 0) {
                                            lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                                        }
                                        obj = map2.get(lowerCase);
                                        obj2 = obj;
                                        if (obj == null) {
                                            Integer numValueOf = Integer.valueOf(iCurrentTimeMillis);
                                            map2.put(lowerCase, numValueOf);
                                            obj2 = numValueOf;
                                        }
                                        iIntValue = ((Number) obj2).intValue();
                                        if (eVar.r() || zK) {
                                            if (iIntValue > iMax) {
                                                eVar.f29055n = true;
                                                z10 = true;
                                            }
                                        }
                                    } catch (Exception e11) {
                                        cc.n nVar2 = g0.f588c;
                                        g0.b(e11, eVar + "/" + aVar2.f29888c);
                                    }
                                }
                            }
                            int i16 = aVar2.f29886a;
                            map3 = new HashMap(map2);
                            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                            oe.g.b bVar = oe.g.f29834b;
                            iVar = new oe.i(new OutputStreamBufferOutput(byteArrayOutputStream, bVar.f29838c), bVar);
                            iVar.k((byte) 1);
                            if (map3.isEmpty()) {
                                iVar.q();
                            } else {
                                iVar.p(map3.size());
                                for (Map.Entry entry : map3.entrySet()) {
                                    String str3 = (String) entry.getKey();
                                    Object value = entry.getValue();
                                    iVar.u(str3);
                                    iVar.m(((Integer) value).intValue());
                                    cc.r rVar2 = cc.r.f5602a;
                                }
                            }
                            cc.r rVar3 = cc.r.f5602a;
                            iVar.close();
                            byte[] byteArray = byteArrayOutputStream.toByteArray();
                            Context context2 = k.f5863a;
                            k.j("fs/knch/" + i16, byteArray, null);
                            if (z10) {
                                e2.f761a.getClass();
                                e2.f765e.v(true);
                            }
                            return cc.r.f5602a;
                        }
                        map = new HashMap();
                        iVar.k((byte) 1);
                        if (map3.isEmpty()) {
                            iVar.q();
                        } else {
                            iVar.p(map3.size());
                            while (r4.hasNext()) {
                                String str4 = (String) entry.getKey();
                                Object value2 = entry.getValue();
                                iVar.u(str4);
                                iVar.m(((Integer) value2).intValue());
                                cc.r rVar4 = cc.r.f5602a;
                            }
                        }
                        cc.r rVar5 = cc.r.f5602a;
                        iVar.close();
                        byte[] byteArray2 = byteArrayOutputStream.toByteArray();
                        Context context3 = k.f5863a;
                        k.j("fs/knch/" + i16, byteArray2, null);
                        if (z10) {
                            e2.f761a.getClass();
                            e2.f765e.v(true);
                        }
                        return cc.r.f5602a;
                    } catch (Throwable th6) {
                        try {
                            throw th6;
                        } catch (Throwable th7) {
                            jd.a.c(iVar, th6);
                            throw th7;
                        }
                    }
                    ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
                    oe.g.b bVar2 = oe.g.f29834b;
                    iVar = new oe.i(new OutputStreamBufferOutput(byteArrayOutputStream2, bVar2.f29838c), bVar2);
                } catch (Exception e12) {
                    g0.b(e12, null);
                }
                map2 = map;
                if (map2.isEmpty()) {
                    it = list.iterator();
                    while (it.hasNext()) {
                        lowerCase2 = ((ng.e) it.next()).f29045c;
                        if (lowerCase2.length() == 0) {
                            lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
                        }
                        map2.put(lowerCase2, 0);
                    }
                } else {
                    cc.n nVar3 = g0.f588c;
                    iCurrentTimeMillis = (int) ((System.currentTimeMillis() + g0.f586a) / ((long) 1000));
                    iMax = (int) (Math.max(lVar.f23575d, (System.currentTimeMillis() + g0.f586a) - h0.r(7)) / 1000);
                    g3.f26686i.getClass();
                    boolean zK2 = g3.a.k();
                    while (r10.hasNext()) {
                        lowerCase = eVar.f29045c;
                        if (lowerCase.length() == 0) {
                            lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                        }
                        obj = map2.get(lowerCase);
                        obj2 = obj;
                        if (obj == null) {
                            Integer numValueOf2 = Integer.valueOf(iCurrentTimeMillis);
                            map2.put(lowerCase, numValueOf2);
                            obj2 = numValueOf2;
                        }
                        iIntValue = ((Number) obj2).intValue();
                        if (eVar.r()) {
                        }
                        if (iIntValue > iMax) {
                            eVar.f29055n = true;
                            z10 = true;
                        }
                    }
                }
                int i17 = aVar2.f29886a;
                map3 = new HashMap(map2);
                break;
            case 2:
                cc.n nVar4 = ag.k.f605a;
                return xc.n.l0(ag.k.b((JsonReader) obj4, (String) obj5, ((a0) obj3).f25837k)).toString();
            case 3:
                v0.f((kg.k) obj5, (z0) obj4, (z0) obj3, null, 8);
                return cc.r.f5602a;
            case 4:
                String str5 = (String) obj5;
                jh.j jVar = (jh.j) obj4;
                i5.h hVar = (i5.h) obj3;
                if (str5 == null) {
                    e2.f761a.getClass();
                    e2.f768h.getClass();
                    strW = d5.w(jVar);
                } else {
                    strW = str5;
                }
                if (str5 == null) {
                    return cc.r.f5602a;
                }
                cc.n nVar5 = g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                og.j.d dVar = new og.j.d(hVar, jVar, strW);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(dVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(dVar, jLongValue);
                }
                return cc.r.f5602a;
            case 5:
                oh.u.b((ng.c) obj5, (Activity) obj4, (pc.a) obj3, null);
                return cc.r.f5602a;
            case 6:
                pc.a aVar3 = (pc.a) obj3;
                e2.f761a.getClass();
                e2.f765e.s((ng.e) obj5);
                r0.e(2, (ng.e) obj4);
                if (aVar3 != null) {
                    aVar3.invoke();
                }
                return cc.r.f5602a;
            default:
                b2 b2Var = (b2) obj5;
                Activity activity = (Activity) obj4;
                h3 h3Var = (h3) obj3;
                c0 c0VarA = c0.a.a(6, (String) ch.p.f5966a.getValue(), null);
                String[] strArr = xa.k.f36809a;
                c0.c(c0VarA, ah.a.f(145900039045120L, strArr));
                c0.c(c0VarA, ah.a.f(145934398783488L, strArr));
                String strF = ah.a.f(145985938391040L, strArr);
                cc.n nVar6 = b0.f35783a;
                String strF2 = vh.k.f();
                ah.a.f(146016003162112L, strArr);
                for (Map.Entry entry2 : Collections.singletonMap(strF, b0.a(strF2)).entrySet()) {
                    c0VarA.a((String) entry2.getValue(), (String) entry2.getKey());
                }
                String string = c0VarA.f570a.toString();
                cc.n nVar7 = g0.f588c;
                cc.j jVar2 = new cc.j(ah.a.f(145835614535680L, strArr), bg.f.e(bg.f.f4679a, 3));
                String strF3 = ah.a.f(145882859175936L, strArr);
                int iC = vh.k.c();
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String strA = bg.f.a(string, dc.b0.g(jVar2, new cc.j(strF3, iC + "/" + studio.scillarium.ottnavigator.b.a.a().j() + "/" + (((int) ((System.currentTimeMillis() + g0.f586a) / ((long) 1000))) - 1691248626) + (studio.scillarium.ottnavigator.b.a.a().l() ? 1 : 0))), null, 60);
                if (strA == null) {
                    aVar = null;
                } else {
                    cc.n nVar8 = ag.k.f605a;
                    Map mapJ = ag.k.j(strA);
                    if (!mapJ.containsKey(ah.a.f(146076132704256L, strArr))) {
                        mapJ = null;
                    }
                    if (mapJ != null) {
                        Map mapJ2 = ag.k.j((String) mapJ.get(ah.a.f(146097607540736L, strArr)));
                        String str6 = (String) mapJ2.get(ah.a.f(146119082377216L, strArr));
                        if (str6 == null) {
                            vVarP = null;
                        } else {
                            int iHashCode = str6.hashCode();
                            if (iHashCode != -1897372532) {
                                if (iHashCode != 3819) {
                                    if (iHashCode != 107855) {
                                        if (iHashCode == 1879474642 && str6.equals(ah.a.f(146174916952064L, strArr))) {
                                            og.a0 a0Var = og.a0.f29882a;
                                            vVarP = og.a0.p(lg.a.a(26));
                                        } else {
                                            vVarP = null;
                                        }
                                    } else if (str6.equals(ah.a.f(146226456559616L, strArr))) {
                                        og.a0 a0Var2 = og.a0.f29882a;
                                        vVarP = og.a0.p(ah.a.f(146299471003648L, strArr));
                                    } else {
                                        vVarP = null;
                                    }
                                } else if (str6.equals(ah.a.f(146213571657728L, strArr))) {
                                    og.a0 a0Var3 = og.a0.f29882a;
                                    vVarP = og.a0.p(ah.a.f(146243636428800L, strArr));
                                } else {
                                    vVarP = null;
                                }
                            } else if (str6.equals(ah.a.f(146140557213696L, strArr))) {
                                og.a0 a0Var4 = og.a0.f29882a;
                                vVarP = og.a0.p(ah.a.f(146260816297984L, strArr));
                            } else {
                                vVarP = null;
                            }
                        }
                        if (vVarP == null) {
                            boolean z11 = m1.f35931a;
                            String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred);
                            ah.a.f(146355305578496L, strArr);
                            m1.B(null, string2, null);
                            aVar = null;
                        } else {
                            og.a0.a aVar4 = new og.a0.a(vVarP.f30092a, vVarP.b(), vVarP);
                            aVar4.f29890e = (String) mapJ2.get(ah.a.f(146419730087936L, strArr));
                            aVar4.f29891f = (String) mapJ2.get(ah.a.f(146436909957120L, strArr));
                            aVar4.f29892g = (String) mapJ2.get(ah.a.f(146462679760896L, strArr));
                            aVar4.f29893h = (String) mapJ2.get(ah.a.f(146484154597376L, strArr));
                            aVar4.f29889d = y0.d(aVar4, null, (String) mapJ2.get(ah.a.f(146501334466560L, strArr)), 10);
                            if (kotlin.jvm.internal.l.a(mapJ2.get(ah.a.f(146522809303040L, strArr)), ah.a.f(146552874074112L, strArr))) {
                                aVar4.f29897m.i(ah.a.f(146561464008704L, strArr), ah.a.f(146582938845184L, strArr));
                            }
                            aVar4.f29895k = true;
                            aVar = aVar4;
                        }
                    } else {
                        aVar = null;
                    }
                }
                if (aVar != null) {
                    Integer num2 = -1;
                    long jLongValue2 = num2.longValue();
                    i3 i3Var = new i3(b2Var);
                    if (jLongValue2 <= 0) {
                        ((Handler) g0.f588c.getValue()).post(i3Var);
                    } else {
                        ((Handler) g0.f588c.getValue()).postDelayed(i3Var, jLongValue2);
                    }
                    Integer num3 = 1;
                    long jDoubleValue = (long) (num3.doubleValue() * 1000);
                    j3 j3Var = new j3(aVar, activity, h3Var);
                    if (jDoubleValue <= 0) {
                        ((Handler) g0.f588c.getValue()).post(j3Var);
                    } else {
                        ((Handler) g0.f588c.getValue()).postDelayed(j3Var, jDoubleValue);
                    }
                }
                return cc.r.f5602a;
        }
    }
}
