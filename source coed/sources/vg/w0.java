package vg;

import ah.d5;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.atomic.AtomicInteger;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes4.dex */
public final class w0 extends og.m {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f35745b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f35746c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final v0 f35747d = new pc.r() { // from class: vg.v0
        @Override // pc.r
        public final Object a(Object obj, Object obj2, Object obj3, Object obj4) {
            ((Integer) obj).getClass();
            String str = (String) obj3;
            ((Integer) obj4).getClass();
            String[] strArr = xa.k.f36809a;
            ah.a.f(87157771337728L, strArr);
            ah.a.f(87209310945280L, strArr);
            w0 w0Var = this.f35739a;
            String str2 = w0Var.f35746c;
            return str2 == null ? dc.u.f21755a : w0.O(w0Var, null, xc.l.t(str2, ah.a.f(87217900879872L, strArr), str, true), 3);
        }
    };

    static {
        xa.k.a(87269440487424L);
    }

    public static List O(w0 w0Var, jh.j jVar, String str, int i10) throws JSONException {
        String str2;
        Map mapI;
        if ((i10 & 1) != 0) {
            jVar = null;
        }
        if ((i10 & 4) != 0) {
            str = null;
        }
        String[] strArr = xa.k.f36809a;
        if (str == null) {
            if (jVar != null && (str2 = jVar.f25975l) != null) {
                cc.n nVar = ag.k.f605a;
                Object obj = ag.k.i(str2).get(ah.a.f(86668145065984L, strArr));
                mapI = ag.k.i(obj != null ? obj.toString() : null);
            }
            return dc.u.f21755a;
        }
        cc.n nVar2 = ag.k.f605a;
        mapI = ag.k.i(str);
        if (mapI.isEmpty()) {
            mapI = null;
        }
        if (mapI != null) {
            ArrayList arrayList = new ArrayList();
            JSONObject jSONObjectN = w0Var.N(dc.b0.i(mapI, dc.b0.g(new cc.j(ah.a.f(86685324935168L, strArr), 0), new cc.j(ah.a.f(86715389706240L, strArr), 200))));
            if (jSONObjectN != null) {
                JSONArray jSONArrayOptJSONArray = jSONObjectN.optJSONArray(ah.a.f(86741159510016L, strArr));
                if (jSONArrayOptJSONArray != null) {
                    if (jSONArrayOptJSONArray.length() <= 0) {
                        jSONArrayOptJSONArray = null;
                    }
                    if (jSONArrayOptJSONArray != null) {
                        Iterator it = uc.j.w(0, jSONArrayOptJSONArray.length()).iterator();
                        while (((uc.e) it).f34761c) {
                            JSONObject jSONObject = jSONArrayOptJSONArray.getJSONObject(((uc.e) it).nextInt());
                            String string = jSONObject.getString(ah.a.f(86766929313792L, strArr));
                            boolean zA = kotlin.jvm.internal.l.a(string, ah.a.f(86788404150272L, strArr));
                            boolean zA2 = kotlin.jvm.internal.l.a(string, ah.a.f(86818468921344L, strArr));
                            if (zA || zA2) {
                                jh.j jVar2 = new jh.j(jVar, zA ? ng.j.f29082g : ng.j.f29079d);
                                String string2 = jSONObject.getString(ah.a.f(86870008528896L, strArr));
                                ah.a.f(86895778332672L, strArr);
                                jVar2.k(string2);
                                jVar2.f25967c.f22882p = ag.h0.E(jSONObject.optString(ah.a.f(86960202842112L, strArr)));
                                jVar2.j = ag.h0.E(jSONObject.optString(ah.a.f(86977382711296L, strArr)));
                                jVar2.f25967c.f22873f = jSONObject.optInt(ah.a.f(86994562580480L, strArr));
                                if (zA2) {
                                    JSONObject jSONObject2 = new JSONObject();
                                    String strF = ah.a.f(87016037416960L, strArr);
                                    cc.n nVar3 = ag.k.f605a;
                                    JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject(ah.a.f(87033217286144L, strArr));
                                    jSONObject2.put(strF, ag.k.i(jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.toString() : null));
                                    jVar2.f25975l = jSONObject2.toString();
                                }
                                jVar2.f25967c.f22869b = ag.h0.E(jSONObject.optString(ah.a.f(87067577024512L, strArr)));
                                jVar2.f25967c.f22881o = jSONObject.optInt(ah.a.f(87119116632064L, strArr));
                                arrayList.add(jVar2);
                            }
                        }
                    }
                }
                return arrayList;
            }
        }
        return dc.u.f21755a;
    }

    @Override // og.m
    public final List<ng.e> F() {
        return dc.u.f21755a;
    }

    @Override // og.m
    public final List<jh.j> G(jh.j jVar, d5.a aVar) throws JSONException {
        ArrayList arrayList;
        ArrayList arrayList2;
        JSONObject jSONObjectOptJSONObject;
        String[] strArr = xa.k.f36809a;
        ah.a.f(85903640887296L, strArr);
        dc.u uVar = dc.u.f21755a;
        if (jVar == null) {
            JSONObject jSONObjectN = N(dc.v.f21756a);
            if (jSONObjectN != null) {
                if (jSONObjectN.has(ah.a.f(86071144611840L, strArr)) && kotlin.jvm.internal.l.a(jSONObjectN.opt(ah.a.f(86092619448320L, strArr)), ah.a.f(86114094284800L, strArr))) {
                    ConcurrentLinkedQueue concurrentLinkedQueue = aVar.f748a;
                    Object objOpt = jSONObjectN.opt(ah.a.f(86139864088576L, strArr));
                    if (objOpt == null) {
                        objOpt = ah.a.f(86191403696128L, strArr);
                    }
                    concurrentLinkedQueue.add("error " + objOpt);
                    return uVar;
                }
                ArrayList arrayList3 = new ArrayList();
                String strE = ag.h0.E(jSONObjectN.optString(ah.a.f(86225763434496L, strArr)));
                if (strE != null) {
                    this.f35745b = strE;
                }
                JSONArray jSONArrayOptJSONArray = jSONObjectN.optJSONArray(ah.a.f(86242943303680L, strArr));
                if (jSONArrayOptJSONArray != null) {
                    Iterator it = uc.j.w(0, jSONArrayOptJSONArray.length()).iterator();
                    while (((uc.e) it).f34761c) {
                        JSONObject jSONObject = jSONArrayOptJSONArray.getJSONObject(((uc.e) it).nextInt());
                        String strE2 = ag.h0.E(jSONObject.optString(ah.a.f(86268713107456L, strArr)));
                        if (strE2 != null && (jSONObjectOptJSONObject = jSONObject.optJSONObject(ah.a.f(86294482911232L, strArr))) != null) {
                            jSONObjectOptJSONObject.remove(ah.a.f(86328842649600L, strArr));
                            jSONObjectOptJSONObject.remove(ah.a.f(86358907420672L, strArr));
                            jh.j jVar2 = new jh.j(null, ng.j.f29079d);
                            jVar2.k(strE2);
                            JSONObject jSONObject2 = new JSONObject();
                            String strF = ah.a.f(86384677224448L, strArr);
                            cc.n nVar = ag.k.f605a;
                            jSONObject2.put(strF, ag.k.i(jSONObjectOptJSONObject.toString()));
                            jVar2.f25975l = jSONObject2.toString();
                            arrayList3.add(jVar2);
                        }
                    }
                }
                JSONObject jSONObjectOptJSONObject2 = jSONObjectN.optJSONObject(ah.a.f(86401857093632L, strArr));
                if (jSONObjectOptJSONObject2 == null) {
                    return arrayList3;
                }
                JSONArray jSONArrayOptJSONArray2 = jSONObjectOptJSONObject2.optJSONArray(ah.a.f(86440511799296L, strArr));
                if (jSONArrayOptJSONArray2 != null) {
                    LinkedHashMap linkedHashMap = new LinkedHashMap();
                    Iterator it2 = uc.j.w(0, jSONArrayOptJSONArray2.length()).iterator();
                    while (((uc.e) it2).f34761c) {
                        int iNextInt = ((uc.e) it2).nextInt();
                        LinkedHashMap linkedHashMap2 = new LinkedHashMap();
                        JSONObject jSONObject3 = jSONArrayOptJSONArray2.getJSONObject(iNextInt);
                        String strE3 = ag.h0.E(jSONObject3.optString(ah.a.f(86474871537664L, strArr)));
                        if (strE3 == null) {
                            arrayList2 = arrayList3;
                        } else {
                            JSONArray jSONArrayOptJSONArray3 = jSONObject3.optJSONArray(ah.a.f(86500641341440L, strArr));
                            if (jSONArrayOptJSONArray3 != null) {
                                Iterator it3 = uc.j.w(0, jSONArrayOptJSONArray3.length()).iterator();
                                while (((uc.e) it3).f34761c) {
                                    JSONObject jSONObject4 = jSONArrayOptJSONArray3.getJSONObject(((uc.e) it3).nextInt());
                                    String strE4 = ag.h0.E(jSONObject4.optString(ah.a.f(86526411145216L, strArr)));
                                    ArrayList arrayList4 = arrayList3;
                                    JSONObject jSONObjectOptJSONObject3 = jSONObject4.optJSONObject(ah.a.f(86552180948992L, strArr));
                                    String strE5 = ag.h0.E(jSONObjectOptJSONObject3 != null ? jSONObjectOptJSONObject3.toString() : null);
                                    if (strE4 != null && strE5 != null) {
                                        linkedHashMap2.put(strE4, strE5);
                                    }
                                    arrayList3 = arrayList4;
                                }
                            }
                            arrayList2 = arrayList3;
                            if (!linkedHashMap2.isEmpty()) {
                                linkedHashMap.put(strE3, linkedHashMap2);
                            }
                        }
                        arrayList3 = arrayList2;
                    }
                    ArrayList arrayList5 = arrayList3;
                    for (Map.Entry entry : linkedHashMap.entrySet()) {
                        String str = (String) entry.getKey();
                        Map map = (Map) entry.getValue();
                        jh.j jVar3 = new jh.j(null, ng.j.f29081f);
                        jVar3.k(str);
                        ArrayList arrayList6 = arrayList5;
                        arrayList6.add(jVar3);
                        for (Map.Entry entry2 : map.entrySet()) {
                            jh.j jVar4 = new jh.j(jVar3, ng.j.f29079d);
                            jVar4.k((String) entry2.getKey());
                            JSONObject jSONObject5 = new JSONObject();
                            jSONObject5.put(ah.a.f(86586540687360L, strArr), entry2.getValue());
                            jVar4.f25975l = jSONObject5.toString();
                            jVar3.f25968d.add(jVar4);
                        }
                        arrayList5 = arrayList6;
                    }
                    arrayList = arrayList5;
                } else {
                    arrayList = arrayList3;
                }
                JSONObject jSONObjectOptJSONObject4 = jSONObjectOptJSONObject2.optJSONObject(ah.a.f(86603720556544L, strArr));
                if (jSONObjectOptJSONObject4 == null) {
                    return arrayList;
                }
                JSONObject jSONObjectOptJSONObject5 = jSONObjectOptJSONObject4.optJSONObject(ah.a.f(86633785327616L, strArr));
                String strE6 = ag.h0.E(jSONObjectOptJSONObject5 != null ? jSONObjectOptJSONObject5.toString() : null);
                if (strE6 == null) {
                    return arrayList;
                }
                this.f35746c = strE6;
                return arrayList;
            }
        } else if (jVar.f25975l != null) {
            return O(this, jVar, null, 4);
        }
        return uVar;
    }

    public final JSONObject N(Map<String, ? extends Object> map) throws JSONException {
        String strD0;
        String strE = this.f35745b;
        String[] strArr = xa.k.f36809a;
        if (strE == null) {
            og.a0.a aVar = this.f30064a;
            if (aVar == null) {
                aVar = null;
            }
            String str = aVar.f29890e;
            strE = ag.h0.E(str != null ? xc.n.d0(str, ah.a.f(85895050952704L, strArr)) : null);
        }
        if (strE != null) {
            JSONObject jSONObject = new JSONObject();
            String strF = ah.a.f(85920820756480L, strArr);
            og.a0.a aVar2 = this.f30064a;
            if (aVar2 == null) {
                aVar2 = null;
            }
            String str2 = aVar2.f29890e;
            jSONObject.put(strF, ag.h0.E((str2 == null || (strD0 = xc.n.d0(str2, ah.a.f(85860691214336L, strArr))) == null) ? null : xc.n.i0(strD0, ah.a.f(85886461018112L, strArr))));
            jSONObject.put(ah.a.f(85938000625664L, strArr), ah.a.f(85955180494848L, strArr));
            for (Map.Entry<String, ? extends Object> entry : map.entrySet()) {
                String key = entry.getKey();
                Object value = entry.getValue();
                if (value instanceof Integer) {
                    jSONObject.put(key, ((Number) value).intValue());
                } else if (value instanceof Long) {
                    jSONObject.put(key, ((Number) value).longValue());
                } else {
                    jSONObject.put(key, value.toString());
                }
            }
            cc.n nVar = ag.g0.f588c;
            xa.k.a(85993835200512L);
            bg.f fVar = bg.f.f4679a;
            String strE2 = ag.h0.E(bg.f.c(strE, jSONObject.toString(), 122, null));
            xa.k.a(86028194938880L);
            if (strE2 != null && xc.l.w(strE2, ah.a.f(86062554677248L, strArr), false)) {
                return new JSONObject(strE2);
            }
        }
        return null;
    }

    @Override // og.m
    public final String f(ng.e eVar) {
        ah.a.f(85826331475968L, xa.k.f36809a);
        return null;
    }

    @Override // og.m
    public final pc.r<Integer, AtomicInteger, String, Integer, List<jh.j>> k() {
        return this.f35747d;
    }
}
