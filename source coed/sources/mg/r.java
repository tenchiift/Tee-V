package mg;

import ag.g0;
import ag.w;
import ah.a4;
import ah.b3;
import ah.d1;
import ah.d5;
import ah.e2;
import ah.p2;
import ah.q2;
import ah.s1;
import android.content.Context;
import android.content.SharedPreferences;
import android.util.Base64;
import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.security.GeneralSecurityException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArrayList;
import kg.g3;
import og.a0;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import vh.j1;
import vh.m1;
import vh.z;

/* JADX INFO: loaded from: classes4.dex */
public final class r {
    public static String a(Map map) throws JSONException {
        boolean zIsEmpty = map.isEmpty();
        String[] strArr = xa.k.f36809a;
        if (zIsEmpty) {
            return ah.a.f(141733920768L, strArr);
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(map.size() / 2);
        LinkedHashMap linkedHashMap2 = new LinkedHashMap();
        for (Map.Entry entry : map.entrySet()) {
            String str = (String) entry.getKey();
            JSONObject jSONObject = new JSONObject((String) entry.getValue());
            jSONObject.remove(ah.a.f(154618822656L, strArr));
            if (jSONObject.has(ah.a.f(313532612608L, strArr))) {
                int iOptInt = jSONObject.optInt(ah.a.f(330712481792L, strArr), 0);
                if (iOptInt < 10) {
                    jSONObject.remove(ah.a.f(347892350976L, strArr));
                } else if (iOptInt < 100) {
                    jSONObject.put(ah.a.f(365072220160L, strArr), (iOptInt / 10) * 10);
                } else if (iOptInt < 1000) {
                    jSONObject.put(ah.a.f(382252089344L, strArr), (iOptInt / 50) * 50);
                } else {
                    jSONObject.put(ah.a.f(399431958528L, strArr), (iOptInt / 250) * 250);
                }
            }
            String string = jSONObject.toString();
            ah.a.f(167503724544L, strArr);
            Object arrayList = linkedHashMap.get(string);
            if (arrayList == null) {
                arrayList = new ArrayList();
                linkedHashMap.put(string, arrayList);
            }
            ((List) arrayList).add(str);
            if (!linkedHashMap2.containsKey(string)) {
                linkedHashMap2.put(string, jSONObject);
            }
        }
        JSONArray jSONArray = new JSONArray();
        for (Map.Entry entry2 : linkedHashMap.entrySet()) {
            String str2 = (String) entry2.getKey();
            List list = (List) entry2.getValue();
            JSONArray jSONArray2 = new JSONArray();
            Iterator it = list.iterator();
            while (it.hasNext()) {
                jSONArray2.put((String) it.next());
            }
            jSONArray2.put(linkedHashMap2.get(str2));
            jSONArray.put(jSONArray2);
        }
        String string2 = jSONArray.toString();
        ah.a.f(227633266688L, strArr);
        return string2;
    }

    public final int b(String str, final o oVar, String str2) {
        InputStream inputStreamW;
        String[] strArr = xa.k.f36809a;
        ah.a.f(30064771072L, strArr);
        ah.a.f(51539607552L, strArr);
        if (str.length() != 0) {
            CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
            ArrayList arrayList = new ArrayList();
            for (dg.a aVar : copyOnWriteArrayList) {
                if (!aVar.f21828f) {
                    arrayList.add(aVar);
                }
            }
            final ArrayList arrayList2 = new ArrayList(dc.m.O(arrayList));
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                arrayList2.add(String.valueOf(((dg.a) obj).f21823a));
            }
            e2.f761a.getClass();
            if (!e2.f763c && !e2.f770k) {
                String strH0 = xc.n.h0(str, '>');
                final int iP0 = xc.o.p0(strH0) - '0';
                String strO0 = xc.o.o0(1, strH0);
                boolean z10 = xc.n.z(strO0, 'p');
                boolean z11 = xc.n.z(strO0, 'w');
                boolean z12 = xc.n.z(strO0, 'e');
                if (z11 != studio.scillarium.ottnavigator.a.f33453f) {
                    cc.n nVar = g0.f588c;
                    return 1;
                }
                try {
                    byte[] bArrDecode = Base64.decode(xc.n.c0('>', str, str), 11);
                    if (z10) {
                        String str3 = oVar.f28432e;
                        if (str3 == null) {
                            return 2;
                        }
                        try {
                            bArrDecode = vh.m.a(str3, bArrDecode);
                        } catch (GeneralSecurityException unused) {
                            cc.n nVar2 = g0.f588c;
                            xa.k.a(81604378624L);
                            return 3;
                        }
                    }
                    if (bArrDecode != null && (inputStreamW = w.w(new BufferedInputStream(new ByteArrayInputStream(bArrDecode)))) != null) {
                        byte[] bArrN = androidx.lifecycle.s.n(inputStreamW);
                        pc.l lVar = new pc.l() { // from class: mg.p
                            /* JADX WARN: Code duplicated, block: B:51:0x0105  */
                            /* JADX WARN: Multi-variable type inference failed */
                            /* JADX WARN: Type inference failed for: r7v24, types: [java.util.Map] */
                            /* JADX WARN: Type inference failed for: r7v30 */
                            /* JADX WARN: Type inference failed for: r7v31 */
                            /* JADX WARN: Type inference failed for: r7v35 */
                            /* JADX WARN: Type inference failed for: r7v5, types: [java.util.LinkedHashMap, java.util.Map] */
                            /* JADX WARN: Type inference failed for: r7v6 */
                            @Override // pc.l
                            public final Object invoke(Object obj2) throws IOException {
                                LinkedHashMap linkedHashMap;
                                String str4;
                                ?? linkedHashMap2;
                                ?? r10;
                                o oVar2 = oVar;
                                ArrayList arrayList3 = arrayList2;
                                int i11 = iP0;
                                r rVar = this;
                                ag.m mVar = (ag.m) obj2;
                                ah.a.f(532575944704L, xa.k.f36809a);
                                oe.m mVar2 = mVar.f608a;
                                if (mVar2.d() == oe.b.f29812f) {
                                    mVar2.D();
                                    linkedHashMap = null;
                                } else {
                                    int iA = mVar2.A();
                                    linkedHashMap = new LinkedHashMap(iA);
                                    for (int i12 = 0; i12 < iA; i12++) {
                                        String strC = mVar.c();
                                        if (strC == null) {
                                            strC = "";
                                        }
                                        String strC2 = mVar.c();
                                        if (strC2 == null) {
                                            strC2 = "";
                                        }
                                        linkedHashMap.put(strC, strC2);
                                    }
                                }
                                if (linkedHashMap == null) {
                                    str4 = null;
                                } else {
                                    if (!oVar2.f28429b) {
                                        linkedHashMap = null;
                                    }
                                    if (linkedHashMap != null) {
                                        cc.n nVar3 = new cc.n(new ah.l(10));
                                        g3.f26686i.getClass();
                                        g3[] g3VarArr = (g3[]) g3.j.getValue();
                                        ArrayList arrayList4 = new ArrayList();
                                        for (g3 g3Var : g3VarArr) {
                                            if (g3Var.f26793e && linkedHashMap.containsKey(g3Var.f26789a) && !kotlin.jvm.internal.l.a(linkedHashMap.get(g3Var.f26789a), g3Var.x())) {
                                                arrayList4.add(g3Var);
                                            }
                                        }
                                        int size2 = arrayList4.size();
                                        int i13 = 0;
                                        while (i13 < size2) {
                                            int i14 = i13 + 1;
                                            g3 g3Var2 = (g3) arrayList4.get(i13);
                                            try {
                                                String str5 = (String) linkedHashMap.get(g3Var2.f26789a);
                                                if (str5 != null) {
                                                    if (g3Var2.f26796h) {
                                                        ((SharedPreferences.Editor) nVar3.getValue()).putBoolean(g3Var2.f26789a, Boolean.parseBoolean(str5));
                                                    } else {
                                                        ((SharedPreferences.Editor) nVar3.getValue()).putString(g3Var2.f26789a, str5);
                                                    }
                                                    if (g3Var2 == g3.f26711m1 && !xc.n.J(str5)) {
                                                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                                                        z.a(studio.scillarium.ottnavigator.b.a.a(), str5, true);
                                                    }
                                                }
                                            } catch (Exception e10) {
                                                g0.b(e10, null);
                                            }
                                            i13 = i14;
                                        }
                                        str4 = null;
                                        ((SharedPreferences.Editor) nVar3.getValue()).commit();
                                        g3.f26686i.getClass();
                                        g3.a.d();
                                    } else {
                                        str4 = null;
                                    }
                                }
                                oe.m mVar3 = mVar.f608a;
                                if (mVar3.d() == oe.b.f29812f) {
                                    mVar3.D();
                                    linkedHashMap2 = str4;
                                } else {
                                    int iA2 = mVar3.A();
                                    linkedHashMap2 = new LinkedHashMap(iA2);
                                    for (int i15 = 0; i15 < iA2; i15++) {
                                        String strC3 = mVar.c();
                                        if (strC3 == null) {
                                            strC3 = "";
                                        }
                                        String strC4 = mVar.c();
                                        if (strC4 == null) {
                                            strC4 = "";
                                        }
                                        linkedHashMap2.put(strC3, strC4);
                                    }
                                }
                                if (linkedHashMap2 != 0) {
                                    if (!oVar2.f28429b) {
                                        r10 = linkedHashMap2;
                                        r10 = str4;
                                    }
                                    if (r10 != 0) {
                                        for (Map.Entry entry : r10.entrySet()) {
                                            e2.f761a.getClass();
                                            p2 p2Var = e2.f764d;
                                            String str6 = (String) entry.getKey();
                                            String str7 = (String) entry.getValue();
                                            p2Var.getClass();
                                            cg.k.l(str6, str7);
                                        }
                                    }
                                }
                                String strC5 = mVar.c();
                                if (strC5 != null) {
                                    if (!oVar2.f28428a || xc.n.J(strC5)) {
                                        strC5 = str4;
                                    }
                                    if (strC5 != null) {
                                        if (oVar2.f28431d) {
                                            a0 a0Var = a0.f29882a;
                                            ArrayList arrayListC = a0.c(strC5);
                                            if (!arrayListC.isEmpty()) {
                                                Iterable<a0.a> iterable = (Iterable) a0.f29883b;
                                                ArrayList arrayList5 = new ArrayList(dc.m.O(iterable));
                                                for (a0.a aVar2 : iterable) {
                                                    arrayList5.add(aVar2.f29888c + "/" + aVar2.f29890e);
                                                }
                                                Set setA0 = dc.s.A0(arrayList5);
                                                int size3 = arrayListC.size();
                                                int i16 = 0;
                                                while (i16 < size3) {
                                                    Object obj3 = arrayListC.get(i16);
                                                    i16++;
                                                    a0.a aVar3 = (a0.a) obj3;
                                                    if (!setA0.contains(aVar3.f29888c + "/" + aVar3.f29890e)) {
                                                        a0 a0Var2 = a0.f29882a;
                                                        a0.m(aVar3);
                                                        g3.f26686i.getClass();
                                                        a0Var2.o(aVar3, g3.a.f());
                                                    }
                                                }
                                            }
                                        } else {
                                            a0 a0Var3 = a0.f29882a;
                                            g3.f26686i.getClass();
                                            SharedPreferences sharedPreferencesF = g3.a.f();
                                            a0.k(sharedPreferencesF, strC5);
                                            a0Var3.i(sharedPreferencesF);
                                        }
                                    }
                                }
                                String strC6 = mVar.c();
                                if (strC6 != null) {
                                    if (!oVar2.f28430c) {
                                        strC6 = str4;
                                    }
                                    if (strC6 != null) {
                                        e2.f761a.getClass();
                                        d5 d5Var = e2.f768h;
                                        d5Var.getClass();
                                        if (strC6.length() != 0) {
                                            d5Var.f744e.clear();
                                            JSONObject jSONObject = new JSONObject(strC6);
                                            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("hidden");
                                            if (jSONArrayOptJSONArray != null) {
                                                int length = jSONArrayOptJSONArray.length();
                                                for (int i17 = 0; i17 < length; i17++) {
                                                    d5Var.f744e.add(jSONArrayOptJSONArray.getString(i17));
                                                }
                                            }
                                            JSONArray jSONArrayOptJSONArray2 = jSONObject.optJSONArray("fav");
                                            if (jSONArrayOptJSONArray2 != null) {
                                                ArrayList arrayList6 = new ArrayList();
                                                int length2 = jSONArrayOptJSONArray2.length();
                                                for (int i18 = 0; i18 < length2; i18++) {
                                                    arrayList6.add(jSONArrayOptJSONArray2.getString(i18));
                                                }
                                                Set<String> setA1 = dc.s.A0(arrayList6);
                                                d5Var.f746g = setA1;
                                                ah.a.h(setA1);
                                            }
                                        }
                                    }
                                }
                                String strC7 = mVar.c();
                                if (strC7 != null) {
                                    if (!oVar2.f28430c) {
                                        strC7 = str4;
                                    }
                                    if (strC7 != null) {
                                        Context context = cg.k.f5863a;
                                        q qVar = new q(i11, rVar);
                                        JSONObject jSONObject2 = new JSONObject(strC7);
                                        int i19 = 0;
                                        wc.f.a aVar4 = new wc.f.a(wc.q.B(new dc.r(cg.l.f5888z), new cg.i(i19)));
                                        while (aVar4.hasNext()) {
                                            cg.l lVar2 = (cg.l) aVar4.next();
                                            cg.j jVar = new cg.j(jSONObject2, lVar2, qVar, i19);
                                            jVar.invoke("<none>");
                                            if (lVar2.f5892d) {
                                                int size4 = arrayList3.size();
                                                int i20 = 0;
                                                while (i20 < size4) {
                                                    Object obj4 = arrayList3.get(i20);
                                                    i20++;
                                                    jVar.invoke(obj4);
                                                }
                                            }
                                            i19 = 0;
                                        }
                                        ag.z<String, cg.z> zVar = cg.z.f5923m;
                                        for (cg.z zVar2 : cg.z.a.a(new s1(3))) {
                                            cg.a aVar5 = new cg.a(0, jSONObject2, zVar2);
                                            aVar5.invoke("<none>");
                                            if (zVar2.j) {
                                                int size5 = arrayList3.size();
                                                int i21 = 0;
                                                while (i21 < size5) {
                                                    Object obj5 = arrayList3.get(i21);
                                                    i21++;
                                                    aVar5.invoke(obj5);
                                                }
                                            }
                                        }
                                        cg.k.f5864b.evictAll();
                                        cg.k.f5865c.a();
                                        return cc.r.f5602a;
                                    }
                                }
                                return str4;
                            }
                        };
                        oe.m mVarB = oe.g.b(new ByteArrayInputStream(bArrN));
                        try {
                            lVar.invoke(new ag.m(mVarB));
                            mVarB.close();
                            new a4().b();
                            CopyOnWriteArrayList<dg.a> copyOnWriteArrayList2 = b3.f659a;
                            b3.c();
                            if (oVar.f28429b) {
                                g3.f26686i.getClass();
                                g3.a.d();
                                e2.f764d.getClass();
                                p2.k(true);
                                boolean z13 = m1.f35931a;
                                m1.f35934d.evictAll();
                                Arrays.fill(j1.f35910n, (Object) null);
                            }
                            if (oVar.f28430c) {
                                e2.f769i.l();
                            }
                            if (oVar.f28428a) {
                                int i11 = jg.a.f25653b | 32;
                                if (i11 != jg.a.f25653b) {
                                    jg.a.f25653b = i11;
                                    CopyOnWriteArrayList<d1.a> copyOnWriteArrayList3 = d1.f732a;
                                    d1.b(new bg.d(2));
                                }
                                p2 p2Var = e2.f764d;
                                String strF = ah.a.f(111669149696L, strArr);
                                p2Var.getClass();
                                cg.k.l(strF, null);
                                cg.k.l(ah.a.f(128849018880L, strArr), null);
                            }
                            b3.i(b3.f660b, new q2(0));
                            if (z12 && str2 != null) {
                                new ch.o();
                                ah.a.f(144306606178304L, strArr);
                                ch.o.b(new zf.a((String) null, ah.a.f(144328081014784L, strArr), Collections.singletonMap(ah.a.f(144388210556928L, strArr), str2), false), null, 6);
                            }
                            return 0;
                        } catch (Throwable th2) {
                            try {
                                throw th2;
                            } catch (Throwable th3) {
                                jd.a.c(mVarB, th2);
                                throw th3;
                            }
                        }
                    }
                } catch (IllegalArgumentException unused2) {
                    cc.n nVar3 = g0.f588c;
                }
            }
        }
        return 1;
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0048  */
    /* JADX WARN: Code duplicated, block: B:22:0x0067 A[LOOP:2: B:21:0x0065->B:22:0x0067, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:40:0x00bd  */
    /* JADX WARN: Code duplicated, block: B:49:0x0133  */
    /* JADX WARN: Code duplicated, block: B:52:0x013c  */
    /* JADX WARN: Code duplicated, block: B:55:0x0145  */
    /* JADX WARN: Code duplicated, block: B:74:0x0053 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:76:0x0042 A[SYNTHETIC] */
    /* JADX WARN: Code restructure failed: missing block: B:45:0x011b, code lost:
    
        if (r1 == null) goto L63;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final java.lang.String c(mg.n r10) {
        /*
            Method dump skipped, instruction units count: 345
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: mg.r.c(mg.n):java.lang.String");
    }
}
