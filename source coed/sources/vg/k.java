package vg;

import ah.d5;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes4.dex */
public final class k extends og.m {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f35670b = 10;

    public static final class a<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            String lowerCase = ((jh.j) t10).f25967c.f22868a;
            int length = lowerCase.length();
            String[] strArr = xa.k.f36809a;
            if (length != 0) {
                Locale locale = Locale.getDefault();
                ah.a.f(69200513073152L, strArr);
                lowerCase = lowerCase.toLowerCase(locale);
                ah.a.f(69269232549888L, strArr);
            }
            String lowerCase2 = ((jh.j) t11).f25967c.f22868a;
            if (lowerCase2.length() != 0) {
                Locale locale2 = Locale.getDefault();
                ah.a.f(69342246993920L, strArr);
                lowerCase2 = lowerCase2.toLowerCase(locale2);
                ah.a.f(69410966470656L, strArr);
            }
            return com.google.android.gms.common.api.internal.n.b(lowerCase, lowerCase2);
        }
    }

    public static String N(String str, String str2, boolean z10) {
        String[] strArr = xa.k.f36809a;
        StringBuilder sbF = a0.g.f("http", ah.a.f(z10 ? 40295383171072L : 40303973105664L, strArr), "://", str != null ? str.concat(".") : ah.a.f(40308268072960L, strArr), "goodgame.ru");
        sbF.append(str2);
        return sbF.toString();
    }

    public static String O(int i10, String str, String str2) {
        if ((i10 & 2) != 0) {
            str = null;
        }
        if ((i10 & 4) != 0) {
            str2 = ah.a.f(40312563040256L, xa.k.f36809a);
        }
        return N(str, str2, true);
    }

    public static String P(String str) {
        String strE = ag.h0.E(str);
        if (strE == null) {
            return null;
        }
        String[] strArr = xa.k.f36809a;
        if (xc.l.w(strE, ah.a.f(42228118454272L, strArr), false)) {
            return "http:".concat(strE);
        }
        return xc.l.w(strE, ah.a.f(42241003356160L, strArr), false) ? "http://goodgame.ru".concat(strE) : strE;
    }

    /*  JADX ERROR: Type inference failed
        jadx.core.utils.exceptions.JadxOverflowException: Type inference error: updates count limit reached with updateSeq = 17411. Try increasing type updates limit count.
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:79)
        */
    @Override // og.m
    public final java.util.List<ng.e> F() {
        /*
            Method dump skipped, instruction units count: 1741
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: vg.k.F():java.util.List");
    }

    /* JADX WARN: Code duplicated, block: B:18:0x00cf  */
    @Override // og.m
    public final List<jh.j> G(jh.j jVar, d5.a aVar) throws JSONException {
        Integer num;
        JSONArray jSONArray;
        int i10;
        Integer num2;
        Object obj;
        String[] strArr = xa.k.f36809a;
        ah.a.f(42283953029120L, strArr);
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        boolean z10 = true;
        uc.f fVar = new uc.f(1, 4, 1);
        ArrayList arrayList = new ArrayList(dc.m.O(fVar));
        Iterator it = fVar.iterator();
        while (true) {
            num = null;
            if (!((uc.e) it).f34761c) {
                break;
            }
            arrayList.add(O(2, null, "/ajax/clips/?tab=clips.new&page=" + ((uc.e) it).nextInt()));
        }
        ArrayList arrayListM0 = dc.s.m0(arrayList, O(2, null, ah.a.f(42301132898304L, strArr)));
        int size = arrayListM0.size();
        boolean z11 = false;
        int i11 = 0;
        while (i11 < size) {
            Object obj2 = arrayListM0.get(i11);
            i11++;
            bg.f fVar2 = bg.f.f4679a;
            String strE = ag.h0.E(bg.f.a((String) obj2, Collections.singletonMap(ah.a.f(42438571851776L, strArr), ah.a.f(42468636622848L, strArr)), num, 60));
            if (strE == null || xc.l.w(strE, ah.a.f(42541651066880L, strArr), z11) != z10) {
                break;
            }
            JSONArray jSONArrayOptJSONArray = new JSONObject(strE).optJSONArray(ah.a.f(42550241001472L, strArr));
            if (jSONArrayOptJSONArray != null) {
                int length = jSONArrayOptJSONArray.length();
                int i12 = 0;
                while (i12 < length) {
                    JSONObject jSONObject = jSONArrayOptJSONArray.getJSONObject(i12);
                    String strE2 = ag.h0.E(jSONObject.optString(ah.a.f(42571715837952L, strArr)));
                    if (strE2 == null) {
                        num2 = num;
                        jSONArray = jSONArrayOptJSONArray;
                        i10 = length;
                    } else {
                        String strE3 = ag.h0.E(jSONObject.optString(ah.a.f(42597485641728L, strArr)));
                        String strE4 = ag.h0.E(jSONObject.optString(ah.a.f(42618960478208L, strArr)));
                        if (strE4 == null) {
                            num2 = num;
                            jSONArray = jSONArrayOptJSONArray;
                            i10 = length;
                        } else {
                            jSONArray = jSONArrayOptJSONArray;
                            String strE5 = ag.h0.E(jSONObject.optString(ah.a.f(42657615183872L, strArr)));
                            String strE6 = ag.h0.E(jSONObject.optString(ah.a.f(42687679954944L, strArr)));
                            if (strE6 == null) {
                                strE6 = ag.h0.E(jSONObject.optString(ah.a.f(42730629627904L, strArr)));
                            }
                            int i13 = length;
                            String strOptString = jSONObject.optString(ah.a.f(42764989366272L, strArr));
                            if (strOptString == null) {
                                i10 = i13;
                                num2 = null;
                            } else {
                                i10 = i13;
                                int iOptInt = jSONObject.optInt(ah.a.f(42782169235456L, strArr), 0);
                                Object obj3 = linkedHashMap.get(strE4);
                                if (obj3 == null) {
                                    num2 = null;
                                    jh.j jVar2 = new jh.j(null, ng.j.f29081f);
                                    jVar2.k(strE4);
                                    if (strE5 != null) {
                                        jVar2.f25967c.f22882p = P(strE5);
                                    }
                                    linkedHashMap.put(strE4, jVar2);
                                    obj = jVar2;
                                } else {
                                    num2 = null;
                                    obj = obj3;
                                }
                                jh.j jVar3 = (jh.j) obj;
                                jh.j jVar4 = new jh.j(jVar3, ng.j.f29082g);
                                jVar4.k(strE2);
                                if (strE3 != null) {
                                    jVar4.f25967c.f22870c = Collections.singletonList(strE3);
                                }
                                fg.c cVar = jVar4.f25967c;
                                cVar.f22882p = strE6;
                                jVar4.j = strOptString;
                                if (iOptInt > 0) {
                                    cVar.f22884r = iOptInt;
                                    Calendar calendar = Calendar.getInstance();
                                    calendar.setTimeInMillis(((long) iOptInt) * 1000);
                                    jVar4.f25967c.f22873f = calendar.get(1);
                                }
                                jVar3.f25968d.add(jVar4);
                            }
                        }
                    }
                    i12++;
                    jSONArrayOptJSONArray = jSONArray;
                    i11 = i11;
                    num = num2;
                    length = i10;
                    z10 = true;
                    z11 = false;
                }
            }
        }
        return dc.s.r0(linkedHashMap.values(), new a());
    }

    @Override // og.m
    public final int J() {
        return 9;
    }

    @Override // og.m
    public final int e() {
        return this.f35670b;
    }

    @Override // og.m
    public final String f(ng.e eVar) {
        ah.a.f(42249593290752L, xa.k.f36809a);
        return eVar.f29049g;
    }

    @Override // og.m
    public final String p(ng.e eVar) {
        return ah.a.f(39956080754688L, xa.k.f36809a);
    }

    @Override // og.m
    public final boolean t() {
        return true;
    }
}
