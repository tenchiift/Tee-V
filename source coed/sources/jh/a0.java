package jh;

import ag.h0;
import ah.a3;
import ah.d5;
import ah.r4;
import android.content.SharedPreferences;
import android.util.JsonReader;
import android.util.JsonToken;
import java.io.BufferedReader;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import kg.g3;
import org.json.JSONObject;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class a0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final og.a0.a f25828a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d5.a f25829b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final cc.n f25830c = new cc.n(new a3(7));

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final j f25831d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f25832e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final j f25833f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final HashMap<String, List<String>> f25834g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HashMap<String, j> f25835h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HashMap<String, j> f25836i;
    public final HashMap<String, j> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Set<String> f25837k;

    public static final class a {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f25839b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f25840c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public b f25841d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public String f25842e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public String f25843f;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public String f25845h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public String f25846i;
        public String j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public HashMap f25847k;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f25838a = 1;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public String f25844g = "";
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f25848a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f25849b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f25850c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Object f25851d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public Object f25852e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public Object f25853f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public String f25854g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public Integer f25855h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public Object f25856i;
        public Integer j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public Integer f25857k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public Boolean f25858l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public Integer f25859m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public String f25860n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public String f25861o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public String f25862p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public String f25863q;
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f25864a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f25865b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f25866c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public String f25867d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public b f25868e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public String f25869f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public String f25870g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public String f25871h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public Object f25872i;
        public boolean j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public String f25873k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public String f25874l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public String f25875m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public HashMap f25876n;

        public final String toString() {
            return androidx.mediarouter.media.x.d("{name=", this.f25864a, ";cat=", this.f25865b, "}");
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public b f25878b;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f25877a = 1;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Object f25879c = dc.u.f21755a;
    }

    public static final /* synthetic */ class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f25880a;

        static {
            int[] iArr = new int[JsonToken.values().length];
            try {
                iArr[JsonToken.BEGIN_OBJECT.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[JsonToken.STRING.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            f25880a = iArr;
        }
    }

    public a0(og.a0.a aVar, d5.a aVar2) {
        this.f25828a = aVar;
        this.f25829b = aVar2;
        ng.j jVar = ng.j.f29081f;
        j jVar2 = new j(null, jVar);
        this.f25831d = jVar2;
        j jVar3 = new j(null, jVar);
        this.f25832e = jVar3;
        j jVar4 = new j(null, jVar);
        this.f25833f = jVar4;
        this.f25834g = new HashMap<>();
        this.f25835h = new HashMap<>();
        this.f25836i = new HashMap<>();
        this.j = new HashMap<>();
        this.f25837k = dc.w.f21757a;
        jVar2.k(b0.d());
        jVar2.f25971g = 559;
        jVar2.b("_bt", "root_vod");
        jVar3.k(b0.c());
        jVar3.f25971g = 817;
        jVar3.b("_bt", "root_series");
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        jVar4.k(studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_tv_show));
        jVar4.f25971g = 2103;
    }

    public static String a(String str, JsonReader jsonReader) throws IOException {
        if (!xc.n.z(str, ':')) {
            return str;
        }
        List listW = xc.n.W(str, new char[]{':'}, 6);
        String str2 = (String) listW.get(0);
        String str3 = (String) listW.get(1);
        String strE = vh.z.f36032b;
        if (strE == null) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            SharedPreferences sharedPreferencesA = s1.a.a(studio.scillarium.ottnavigator.b.a.a());
            String language = studio.scillarium.ottnavigator.a.f33449b.get("ui-lang");
            if (language == null) {
                language = Locale.getDefault().getLanguage();
            }
            strE = h0.E(sharedPreferencesA.getString(g3.f26711m1.f26789a, language));
            if (strE == null) {
                strE = language;
            }
            vh.z.f36032b = strE;
        }
        if (kotlin.jvm.internal.l.a(str3, strE)) {
            return str2;
        }
        cc.n nVar = ag.g0.f588c;
        jsonReader.skipValue();
        return null;
    }

    public static void c(j jVar, String str, String str2, String str3, Map map) {
        if (str == null && str2 == null && map == null) {
            return;
        }
        if (str != null) {
            jVar.b("d-t", str);
        }
        if (str2 != null) {
            jVar.b(xc.n.y(str2, "://", false) ? "d-u" : "d-k", str2);
        }
        if (str3 != null) {
            jVar.b("d-d", str3);
        }
        if (map == null || map.isEmpty()) {
            return;
        }
        jVar.b("http-h", new JSONObject(map).toString());
    }

    public static String e(String str, og.a0.a aVar) {
        if (aVar == null) {
            if (str != null) {
                return str;
            }
        } else if (str != null) {
            String strT = xc.l.t(str, "\\/", "/", false);
            if (!xc.n.y(strT, "$", false)) {
                return strT;
            }
            String str2 = aVar.f29893h;
            if (str2 == null) {
                str2 = "";
            }
            String strT2 = xc.l.t(strT, "${token}", str2, false);
            String str3 = aVar.f29891f;
            if (str3 == null) {
                str3 = "";
            }
            String strT3 = xc.l.t(strT2, "${login}", str3, false);
            String str4 = aVar.f29892g;
            return xc.l.t(strT3, "${password}", str4 != null ? str4 : "", false);
        }
        return "";
    }

    /* JADX WARN: Code duplicated, block: B:121:0x0151 A[PHI: r2
      0x0151: PHI (r2v94 java.lang.Integer) = (r2v50 java.lang.Integer), (r2v52 java.lang.Integer), (r2v96 java.lang.Integer) binds: [B:125:0x015c, B:130:0x0165, B:120:0x014f] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:137:0x0173 A[PHI: r2
      0x0173: PHI (r2v91 java.lang.Integer) = (r2v58 java.lang.Integer), (r2v60 java.lang.Integer), (r2v93 java.lang.Integer) binds: [B:141:0x017e, B:146:0x0187, B:136:0x0171] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:153:0x0195 A[PHI: r2
      0x0195: PHI (r2v88 java.lang.Integer) = (r2v66 java.lang.Integer), (r2v68 java.lang.Integer), (r2v90 java.lang.Integer) binds: [B:157:0x01a0, B:162:0x01a9, B:152:0x0193] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:184:0x01de A[PHI: r1
      0x01de: PHI (r1v44 java.lang.Integer) = (r1v16 java.lang.Integer), (r1v18 java.lang.Integer), (r1v45 java.lang.Integer) binds: [B:188:0x01e9, B:193:0x01f2, B:183:0x01dc] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:237:0x0251 A[PHI: r11
      0x0251: PHI (r11v4 java.lang.String) = (r11v2 java.lang.String), (r11v5 java.lang.String) binds: [B:241:0x0259, B:235:0x024e] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v100, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r2v101, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r2v102, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r2v105 */
    /* JADX WARN: Type inference failed for: r2v106, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r2v108 */
    /* JADX WARN: Type inference failed for: r2v109 */
    /* JADX WARN: Type inference failed for: r2v11, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r2v110 */
    /* JADX WARN: Type inference failed for: r2v111 */
    /* JADX WARN: Type inference failed for: r2v112 */
    /* JADX WARN: Type inference failed for: r2v113 */
    /* JADX WARN: Type inference failed for: r2v12, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r2v20 */
    /* JADX WARN: Type inference failed for: r2v21 */
    /* JADX WARN: Type inference failed for: r2v22 */
    /* JADX WARN: Type inference failed for: r2v23, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r2v25, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r2v27 */
    /* JADX WARN: Type inference failed for: r2v28 */
    /* JADX WARN: Type inference failed for: r2v29 */
    /* JADX WARN: Type inference failed for: r2v30, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r2v32, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r2v34 */
    /* JADX WARN: Type inference failed for: r2v35 */
    /* JADX WARN: Type inference failed for: r2v36 */
    /* JADX WARN: Type inference failed for: r2v37, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r2v39, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r2v6 */
    /* JADX WARN: Type inference failed for: r2v7 */
    /* JADX WARN: Type inference failed for: r2v8 */
    /* JADX WARN: Type inference failed for: r2v9, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r9v0, types: [jh.a0] */
    public final void b(j jVar, b bVar, b bVar2, b bVar3) {
        String str;
        String str2;
        ?? r10;
        Object obj;
        String str3;
        ?? r11;
        Object obj2;
        ?? r12;
        Object obj3;
        ?? r13;
        Object obj4;
        String str4;
        Integer num;
        int iIntValue;
        Integer num2;
        int iIntValue2;
        Integer num3;
        int iIntValue3;
        Boolean bool;
        int iIntValue4;
        String str5;
        String str6;
        String str7;
        String str8;
        Double dL;
        String str9 = null;
        if (bVar == null || (str = bVar.f25849b) == null) {
            str = bVar2 != null ? bVar2.f25849b : null;
            if (str == null) {
                str = bVar3 != null ? bVar3.f25849b : null;
            }
        }
        jVar.f25973i = str;
        fg.c cVar = jVar.f25967c;
        if (bVar == null || (str2 = bVar.f25848a) == null) {
            str2 = bVar2 != null ? bVar2.f25848a : null;
            if (str2 == null) {
                str2 = bVar3 != null ? bVar3.f25848a : null;
            }
        }
        cVar.f22882p = str2;
        if (bVar == null || (r10 = bVar.f25856i) == 0) {
            if (bVar2 != null) {
                obj = bVar2.f25856i;
            } else {
                r10 = 0;
            }
            if (r10 == 0) {
                r10 = bVar3 != null ? bVar3.f25856i : 0;
            }
        }
        r10 = obj;
        Collection collection = (Collection) r10;
        ?? r14 = r10;
        if (collection != null && !collection.isEmpty()) {
            r14 = r10;
            ArrayList arrayList = new ArrayList(r10.size());
            for (String lowerCase : r10) {
                if (lowerCase.length() != 0) {
                    lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                }
                if (xc.n.z(lowerCase, ' ')) {
                    Iterator it = ((List) this.f25830c.getValue()).iterator();
                    while (true) {
                        if (it.hasNext()) {
                            String str10 = (String) it.next();
                            if (xc.n.y(lowerCase, str10, false)) {
                                arrayList.addAll(xc.n.X(lowerCase, new String[]{str10}, 0, 6));
                                break;
                            }
                        }
                    }
                }
                arrayList.add(lowerCase);
            }
            r14 = arrayList;
        }
        r14 = r10;
        cVar.f22870c = d(r14);
        fg.c cVar2 = jVar.f25967c;
        if (bVar == null || (str3 = bVar.f25850c) == null) {
            str3 = bVar2 != null ? bVar2.f25850c : null;
            if (str3 == null) {
                str3 = bVar3 != null ? bVar3.f25850c : null;
            }
        }
        cVar2.f22869b = str3;
        if (bVar == null || (r11 = bVar.f25851d) == 0) {
            if (bVar2 != null) {
                obj2 = bVar2.f25851d;
            } else {
                r11 = 0;
            }
            if (r11 == 0) {
                r11 = bVar3 != null ? bVar3.f25851d : 0;
            }
        }
        r11 = obj2;
        cVar2.f22871d = d(r11);
        fg.c cVar3 = jVar.f25967c;
        if (bVar == null || (r12 = bVar.f25852e) == 0) {
            if (bVar2 != null) {
                obj3 = bVar2.f25852e;
            } else {
                r12 = 0;
            }
            if (r12 == 0) {
                r12 = bVar3 != null ? bVar3.f25852e : 0;
            }
        }
        r12 = obj3;
        cVar3.f22872e = d(r12);
        fg.c cVar4 = jVar.f25967c;
        if (bVar == null || (r13 = bVar.f25853f) == 0) {
            if (bVar2 != null) {
                obj4 = bVar2.f25853f;
            } else {
                r13 = 0;
            }
            if (r13 == 0) {
                r13 = bVar3 != null ? bVar3.f25853f : 0;
            }
        }
        r13 = obj4;
        cVar4.f22880n = d(r13);
        fg.c cVar5 = jVar.f25967c;
        if (bVar == null || (str4 = bVar.f25854g) == null) {
            str4 = bVar2 != null ? bVar2.f25854g : null;
            if (str4 == null) {
                str4 = bVar3 != null ? bVar3.f25854g : null;
            }
        }
        cVar5.f22883q = (str4 == null || (dL = xc.k.l(str4)) == null) ? 0.0d : dL.doubleValue();
        fg.c cVar6 = jVar.f25967c;
        if (bVar == null || (num = bVar.f25855h) == null) {
            num = bVar2 != null ? bVar2.f25855h : null;
            if (num == null) {
                num = bVar3 != null ? bVar3.f25855h : null;
                if (num != null) {
                    iIntValue = num.intValue();
                } else {
                    iIntValue = 0;
                }
            } else {
                iIntValue = num.intValue();
            }
        } else {
            iIntValue = num.intValue();
        }
        cVar6.f22873f = iIntValue;
        fg.c cVar7 = jVar.f25967c;
        if (bVar == null || (num2 = bVar.j) == null) {
            num2 = bVar2 != null ? bVar2.j : null;
            if (num2 == null) {
                num2 = bVar3 != null ? bVar3.j : null;
                if (num2 != null) {
                    iIntValue2 = num2.intValue();
                } else {
                    iIntValue2 = 0;
                }
            } else {
                iIntValue2 = num2.intValue();
            }
        } else {
            iIntValue2 = num2.intValue();
        }
        cVar7.f22884r = iIntValue2;
        fg.c cVar8 = jVar.f25967c;
        if (bVar == null || (num3 = bVar.f25857k) == null) {
            num3 = bVar2 != null ? bVar2.f25857k : null;
            if (num3 == null) {
                num3 = bVar3 != null ? bVar3.f25857k : null;
                if (num3 != null) {
                    iIntValue3 = num3.intValue();
                } else {
                    iIntValue3 = 0;
                }
            } else {
                iIntValue3 = num3.intValue();
            }
        } else {
            iIntValue3 = num3.intValue();
        }
        cVar8.f22875h = ((long) iIntValue3) * 1000;
        fg.c cVar9 = jVar.f25967c;
        if (bVar == null || (bool = bVar.f25858l) == null) {
            bool = bVar2 != null ? bVar2.f25858l : null;
            if (bool == null) {
                bool = bVar3 != null ? bVar3.f25858l : null;
            }
        }
        cVar9.f22881o = kotlin.jvm.internal.l.a(bool, Boolean.TRUE) ? 18 : 0;
        if (bVar == null || (num = bVar.f25859m) == null) {
            Integer num4 = bVar2 != null ? bVar2.f25859m : null;
            if (num4 == null) {
                num4 = bVar3 != null ? bVar3.f25859m : null;
                iIntValue4 = num4 != null ? num4.intValue() : 0;
            }
        }
        if (iIntValue4 > 0) {
            jVar.f25972h = ((long) iIntValue4) * 1000;
        }
        if (bVar == null || (str5 = bVar.f25861o) == null) {
            str5 = bVar2 != null ? bVar2.f25861o : null;
            if (str5 == null) {
                str5 = bVar3 != null ? bVar3.f25861o : null;
            }
        }
        if (str5 != null) {
            jVar.b("trl", str5);
        }
        if (bVar == null || (str6 = bVar.f25860n) == null) {
            str6 = bVar2 != null ? bVar2.f25860n : null;
            if (str6 == null) {
                str6 = bVar3 != null ? bVar3.f25860n : null;
            }
        }
        if (str6 != null) {
            jVar.b("bdi", str6);
        }
        fg.c cVar10 = jVar.f25967c;
        if (bVar == null || (str7 = bVar.f25862p) == null) {
            str7 = bVar2 != null ? bVar2.f25862p : null;
            if (str7 == null) {
                str7 = bVar3 != null ? bVar3.f25862p : null;
            }
        }
        cVar10.f22885s = str7;
        if (bVar == null || (str8 = bVar.f25863q) == null) {
            str8 = bVar2 != null ? bVar2.f25863q : null;
            if (str8 != null) {
                str9 = str8;
            } else if (bVar3 != null) {
                str9 = bVar3.f25863q;
            }
        } else {
            str9 = str8;
        }
        cVar10.f22886t = str9;
    }

    public final List<String> d(List<String> list) {
        List<String> list2 = list;
        if (list2 == null || list2.isEmpty()) {
            return null;
        }
        String strH0 = dc.s.h0(list, com.huawei.openalliance.ad.constant.w.aG, null, null, null, 62);
        HashMap<String, List<String>> map = this.f25834g;
        List<String> list3 = map.get(strH0);
        if (list3 == null) {
            map.put(strH0, list);
        } else {
            list = list3;
        }
        return list;
    }

    public final ArrayList f(ag.c0 c0Var, BufferedReader bufferedReader) {
        int i10 = 3;
        try {
            ch.j jVar = new ch.j(this, 2);
            if (bufferedReader != null) {
                jVar.invoke(bufferedReader);
            } else if (c0Var != null) {
                bg.f fVar = bg.f.f4679a;
                bg.f.p(c0Var.f570a.toString(), null, false, null, null, null, new r4(jVar, i10), 62);
            }
        } catch (IOException unused) {
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
        List listAsList = Arrays.asList(this.f25831d, this.f25832e, this.f25833f);
        ArrayList arrayList = new ArrayList();
        for (Object obj : listAsList) {
            if (!((j) obj).f25968d.isEmpty()) {
                arrayList.add(obj);
            }
        }
        return arrayList;
    }
}
