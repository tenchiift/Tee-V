package vg;

import ah.c5;
import ah.d5;
import ah.e2;
import ah.e4;
import ah.h5;
import android.net.Uri;
import android.util.JsonReader;
import android.util.SparseArray;
import com.applovin.sdk.AppLovinEventParameters;
import com.huawei.openalliance.ad.ppskit.constant.fr;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import java.io.BufferedReader;
import java.io.EOFException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.CopyOnWriteArrayList;
import kg.g3;
import kg.z1;
import oh.a4;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import studio.scillarium.ottnavigator.R;
import vh.j1;

/* JADX INFO: loaded from: classes4.dex */
public final class e1 extends og.m {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f35598b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Integer f35599c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f35600d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f35601e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Uri f35602f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public String f35603g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f35604h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public b f35605i;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f35606a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f35607b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f35608c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public String f35609d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public String f35610e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f35611f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f35612g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f35613h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public String f35614i;
        public String j;

        public a() {
            this(0);
        }

        public a(int i10) {
            this.f35606a = "";
            this.f35607b = 0;
            this.f35608c = null;
            this.f35609d = null;
            this.f35610e = null;
            this.f35611f = 0;
            this.f35612g = 0;
            this.f35613h = false;
            this.f35614i = null;
            this.j = null;
        }
    }

    public final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Object f35615a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f35616b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f35617c;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f35619e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public long f35620f;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public String f35622h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public g1 f35623i;
        public og.m.a j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public a1.b f35624k;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Object f35618d = dc.l.F("m3u8", "ts");

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f35621g = 1;
    }

    public e1() {
        this(null, 63);
    }

    public e1(String str, int i10) {
        str = (i10 & 1) != 0 ? null : str;
        boolean z10 = (i10 & 16) != 0;
        this.f35598b = str;
        this.f35599c = null;
        this.f35600d = true;
        this.f35601e = z10;
        this.f35605i = new b();
    }

    public static String N(String str) {
        if (str == null) {
            return null;
        }
        int iB = d7.j0.B(str);
        if (iB == 0) {
            return "mpd";
        }
        if (iB != 2) {
            return null;
        }
        return "hls";
    }

    public static jh.j R(e1 e1Var, ArrayList arrayList) {
        if (arrayList.isEmpty()) {
            return null;
        }
        jh.j jVar = new jh.j(null, ng.j.f29081f);
        jVar.f25980q = 1;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        jVar.k(studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_recently_added));
        Iterator it = dc.s.s0(dc.s.r0(arrayList, new h5(2)), 50).iterator();
        while (it.hasNext()) {
            jh.b0.a(jVar, (jh.j) it.next());
        }
        return jVar;
    }

    public static ArrayList Y(String str) {
        if (str == null || xc.n.J(str) || str.equalsIgnoreCase("n/A")) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        androidx.lifecycle.s.r(str.replace('/', ',').replace(',', '.'), arrayList);
        return arrayList;
    }

    public static int Z(String str) {
        if (str != null && str.length() >= 4 && !str.equals("null")) {
            if (str.length() == 4) {
                return androidx.lifecycle.s.t(0, str);
            }
            if (xc.n.z(str, '(')) {
                str = xc.n.l0(xc.n.h0(str, '(')).toString();
            }
            String strE0 = xc.n.e0('-', str, str);
            if (strE0.length() != 4) {
                strE0 = null;
            }
            if (strE0 != null) {
                return androidx.lifecycle.s.t(0, strE0);
            }
            String strH0 = xc.n.h0(str, '-');
            String str2 = strH0.length() == 4 ? strH0 : null;
            if (str2 != null) {
                return androidx.lifecycle.s.t(0, str2);
            }
            ArrayList arrayList = new ArrayList();
            androidx.lifecycle.s.s(str, arrayList);
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                String str3 = (String) obj;
                if (str3.length() == 4 && androidx.lifecycle.s.l(str3)) {
                    return androidx.lifecycle.s.t(0, str3);
                }
            }
        }
        return 0;
    }

    public static String a0(String str) {
        if (str == null || xc.n.J(str) || str.equalsIgnoreCase("n/A")) {
            return null;
        }
        return xc.n.l0(str).toString();
    }

    @Override // og.m
    public final void B(jh.j jVar, rh.p pVar) {
        Integer num;
        if (this.f35605i.f35619e && (num = jVar.f25974k) != null) {
            int iIntValue = num.intValue();
            cc.n nVar = ag.g0.f588c;
            if (this.f35605i.f35620f + ((long) 200) >= System.currentTimeMillis() + ag.g0.f586a || P() == null) {
                return;
            }
            this.f35605i.f35620f = System.currentTimeMillis() + ag.g0.f586a;
            jVar.f25974k = null;
            try {
                a1.e eVarA = new a1(this).a(String.valueOf(iIntValue));
                if (eVarA != null) {
                    jVar.f25967c.f22870c = Y(eVarA.f35542a);
                    jVar.f25967c.f22869b = a0(eVarA.f35543b);
                    jVar.f25967c.f22871d = Y(eVarA.f35544c);
                    jVar.f25967c.f22872e = Y(eVarA.f35545d);
                    jVar.f25967c.f22873f = Z(eVarA.f35546e);
                    fg.c cVar = jVar.f25967c;
                    if (cVar.f22882p == null) {
                        cVar.f22882p = eVarA.f35547f;
                    }
                    if (cVar.f22885s == null) {
                        cVar.f22885s = eVarA.f35551k;
                    }
                    if (cVar.f22886t == null) {
                        cVar.f22886t = eVarA.f35552l;
                    }
                    ArrayList arrayList = eVarA.f35548g;
                    if (arrayList != null) {
                        if (arrayList.isEmpty()) {
                            arrayList = null;
                        }
                        if (arrayList != null) {
                            jVar.b("bdi", (String) dc.s.b0(arrayList));
                        }
                    }
                    String str = eVarA.f35549h;
                    if (str != null) {
                        jVar.b("trl", str);
                    }
                    Integer num2 = eVarA.f35550i;
                    if (num2 != null) {
                        jVar.f25967c.f22875h = ((long) num2.intValue()) * 1000;
                    }
                    String strN = N(eVarA.j);
                    if (strN != null) {
                        jVar.b("sfl", strN);
                    }
                    pVar.invoke();
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:13:0x001f  */
    /* JADX WARN: Code duplicated, block: B:24:0x004f  */
    /* JADX WARN: Type inference failed for: r5v11, types: [java.lang.Object, java.util.List] */
    /* JADX WARN: Type inference failed for: r5v14, types: [java.lang.Object, java.util.List] */
    /* JADX WARN: Type inference failed for: r5v17, types: [java.lang.Object, java.util.List] */
    @Override // og.m
    public final String C(ng.e eVar) {
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        String strD = aVar.f29897m.d("stt");
        if (strD == null) {
            strD = g3.f26787z3.y(true);
        } else {
            if (strD.equals("auto")) {
                strD = null;
            }
            if (strD == null) {
                strD = g3.f26787z3.y(true);
            }
        }
        String str = "hls";
        if (kotlin.jvm.internal.l.a(strD, "hls")) {
            if (!this.f35605i.f35618d.contains("m3u8")) {
                str = null;
            }
        } else if (kotlin.jvm.internal.l.a(strD, "ts") && this.f35605i.f35618d.contains("ts")) {
            str = "ts";
        } else {
            str = null;
        }
        if (str != null) {
            return str;
        }
        if (this.f35605i.f35618d.contains("ts")) {
            return "ts";
        }
        return null;
    }

    @Override // og.m
    public final List<ng.e> F() {
        boolean z10;
        try {
            if (O()) {
                b bVar = this.f35605i;
                if (bVar.f35615a != null) {
                    z10 = true;
                } else {
                    bVar.f35615a = a1.c(new a1(this), null, 14);
                    Collection collection = (Collection) this.f35605i.f35615a;
                    z10 = !(collection == null || collection.isEmpty());
                }
                if (z10) {
                    this.f35605i.f35616b = false;
                    HashMap map = new HashMap();
                    ArrayList arrayList = new ArrayList();
                    W(new a4(this, new HashMap(), map, arrayList));
                    return arrayList;
                }
            }
            ArrayList arrayList2 = new ArrayList();
            b bVar2 = this.f35605i;
            a1.b bVar3 = bVar2.f35624k;
            if (bVar3 != null && bVar3.f35524b) {
                g1 g1Var = bVar2.f35623i;
                if (g1Var != null) {
                    arrayList2.addAll(g1Var.F());
                    arrayList2.isEmpty();
                    return arrayList2;
                }
                if (this.f35601e) {
                    cc.n nVar = ag.g0.f588c;
                    g1 g1Var2 = new g1(null);
                    og.a0.a aVar = this.f30064a;
                    if (aVar == null) {
                        aVar = null;
                    }
                    g1Var2.f30064a = aVar;
                    arrayList2.addAll(g1Var2.F());
                    if (!arrayList2.isEmpty()) {
                        this.f35605i.f35623i = g1Var2;
                    }
                }
            }
            return arrayList2;
        } catch (Exception e10) {
            ag.g0.b(e10, null);
            return new ArrayList();
        }
    }

    /* JADX WARN: Code duplicated, block: B:181:0x0552  */
    /* JADX WARN: Code duplicated, block: B:27:0x00cb A[PHI: r9
      0x00cb: PHI (r9v11 java.lang.String) = (r9v10 java.lang.String), (r9v25 java.lang.String) binds: [B:18:0x0090, B:20:0x00a1] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:93:0x02d1 A[Catch: Exception -> 0x02ce, TryCatch #1 {Exception -> 0x02ce, blocks: (B:83:0x0254, B:85:0x02bf, B:90:0x02c9, B:94:0x02d7, B:96:0x02dd, B:97:0x02e0, B:99:0x02e4, B:100:0x02ec, B:102:0x02f0, B:103:0x02f4, B:106:0x0300, B:107:0x0303, B:109:0x030b, B:93:0x02d1), top: B:265:0x0254 }] */
    @Override // og.m
    public final List<jh.j> G(jh.j jVar, d5.a aVar) throws JSONException, InterruptedException {
        dc.u uVar;
        String str;
        String str2;
        String str3;
        ArrayList arrayList;
        ArrayList arrayList2;
        ag.y<jh.j> yVar;
        jh.j jVar2;
        List list;
        Iterator it;
        HashMap map;
        String str4;
        jh.j jVar3;
        String strE;
        int iZ;
        jh.j jVar4;
        ag.y<jh.j> yVar2;
        int iZ2;
        e1 e1Var = this;
        g1 g1Var = e1Var.f35605i.f35623i;
        if (g1Var != null) {
            return g1Var.G(jVar, aVar);
        }
        if (!e1Var.O()) {
            return new ArrayList();
        }
        dc.u uVar2 = dc.u.f21755a;
        if (jVar != null) {
            String str5 = jVar.f25975l;
            if (str5 != null) {
                int i10 = Integer.parseInt(str5);
                Uri uriP = e1Var.P();
                if (uriP == null) {
                    return new ArrayList();
                }
                ArrayList<jh.j> arrayList3 = new ArrayList<>();
                bg.f fVar = bg.f.f4679a;
                JSONObject jSONObject = new JSONObject(bg.f.f4679a.n(uriP.buildUpon().appendPath((String) vh.f1.j.getValue()).appendQueryParameter(AppLovinEventParameters.USER_ACCOUNT_IDENTIFIER, e1Var.U()).appendQueryParameter("password", e1Var.Q()).appendQueryParameter("action", (String) vh.f1.f35860p.getValue()).appendQueryParameter("series_id", String.valueOf(i10)).toString(), new bg.f.b(0, 15)));
                JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("seasons");
                JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("info");
                if (jSONObjectOptJSONObject != null) {
                    JSONArray jSONArrayOptJSONArray2 = jSONObject.optJSONArray("episodes");
                    JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject("episodes");
                    if (jSONArrayOptJSONArray2 != null) {
                        int length = jSONArrayOptJSONArray2.length();
                        int i11 = 0;
                        while (i11 < length) {
                            e1Var.V(jSONArrayOptJSONArray2.getJSONArray(i11), uriP, jSONObjectOptJSONObject, 0, jSONObjectOptJSONObject.optString("cover"), arrayList3, jSONArrayOptJSONArray);
                            i11++;
                            e1Var = this;
                        }
                    } else if (jSONObjectOptJSONObject2 != null) {
                        Iterator<String> itKeys = jSONObjectOptJSONObject2.keys();
                        while (itKeys.hasNext()) {
                            String next = itKeys.next();
                            V(jSONObjectOptJSONObject2.getJSONArray(next), uriP, jSONObjectOptJSONObject, androidx.lifecycle.s.t(0, next), jSONObjectOptJSONObject.optString("cover"), arrayList3, jSONArrayOptJSONArray);
                        }
                    }
                    if (!arrayList3.isEmpty()) {
                        SparseArray sparseArray = new SparseArray();
                        int size = arrayList3.size();
                        int i12 = 0;
                        while (i12 < size) {
                            jh.j jVar5 = arrayList3.get(i12);
                            i12++;
                            jh.j jVar6 = jVar5;
                            ArrayList arrayList4 = (ArrayList) sparseArray.get(jVar6.f25967c.j);
                            if (arrayList4 == null) {
                                arrayList4 = new ArrayList();
                                sparseArray.put(jVar6.f25967c.j, arrayList4);
                            }
                            arrayList4.add(jVar6);
                        }
                        if (sparseArray.size() >= 2) {
                            ArrayList arrayList5 = new ArrayList();
                            int size2 = sparseArray.size();
                            for (int i13 = 0; i13 < size2; i13++) {
                                int iKeyAt = sparseArray.keyAt(i13);
                                ArrayList arrayList6 = (ArrayList) sparseArray.get(iKeyAt);
                                if (iKeyAt == 0) {
                                    arrayList5.addAll(arrayList6);
                                } else {
                                    jh.j jVar7 = new jh.j(null, ng.j.f29081f);
                                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                                    jVar7.k(studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_episode_details_season) + " " + iKeyAt);
                                    jVar7.f25971g = 817;
                                    jVar7.f25968d.addAll(arrayList6);
                                    int size3 = arrayList6.size();
                                    int i14 = 0;
                                    while (i14 < size3) {
                                        Object obj = arrayList6.get(i14);
                                        i14++;
                                        ((jh.j) obj).f25965a = jVar7;
                                    }
                                    arrayList5.add(jVar7);
                                }
                            }
                            return arrayList5;
                        }
                    }
                    return arrayList3;
                }
            }
            return uVar2;
        }
        ArrayList arrayList7 = new ArrayList();
        Uri uriP2 = e1Var.P();
        String str6 = ")";
        if (uriP2 == null) {
            arrayList = new ArrayList();
            uVar = uVar2;
            arrayList2 = arrayList7;
            str = "_bt";
            str3 = ": no categories";
            str2 = ")";
        } else {
            ArrayList arrayList8 = new ArrayList();
            a1 a1Var = new a1(e1Var);
            uVar = uVar2;
            List listC = a1.c(a1Var, aVar, 5);
            if (listC.isEmpty()) {
                str = "_bt";
                str2 = ")";
                ConcurrentLinkedQueue concurrentLinkedQueue = aVar.f748a;
                og.a0.a aVar2 = e1Var.f30064a;
                if (aVar2 == null) {
                    aVar2 = null;
                }
                String str7 = aVar2.f29889d;
                StringBuilder sb2 = new StringBuilder();
                sb2.append(str7);
                str3 = ": no categories";
                sb2.append(str3);
                concurrentLinkedQueue.add(sb2.toString());
                arrayList = arrayList8;
                arrayList2 = arrayList7;
            } else {
                jh.j jVar8 = new jh.j(null, ng.j.f29081f);
                String string = studio.scillarium.ottnavigator.b.f33463h.get("vod-video");
                if (string == null) {
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_movies);
                    if (string.length() > 0) {
                        StringBuilder sb3 = new StringBuilder();
                        char cCharAt = string.charAt(0);
                        string = a0.g.e(sb3, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
                    }
                }
                jVar8.k(string);
                jVar8.f25971g = 559;
                jVar8.b("_bt", "root_vod");
                arrayList8.add(jVar8);
                HashMap map2 = new HashMap();
                Iterator it2 = listC.iterator();
                while (true) {
                    boolean zHasNext = it2.hasNext();
                    yVar = jVar8.f25968d;
                    if (!zHasNext) {
                        break;
                    }
                    a1.c cVar = (a1.c) it2.next();
                    ArrayList arrayList9 = arrayList8;
                    Iterator it3 = it2;
                    jh.j jVar9 = new jh.j(jVar8, ng.j.f29081f);
                    String str8 = cVar.f35527b;
                    if (str8 != null) {
                        jVar9.k(str8);
                        String str9 = cVar.f35526a;
                        if (str9 != null) {
                            map2.put(str9, jVar9);
                            yVar.add(jVar9);
                        }
                    }
                    arrayList8 = arrayList9;
                    it2 = it3;
                }
                ArrayList arrayList10 = arrayList8;
                cc.n nVar = ag.g0.f588c;
                long j = 1000;
                uc.f fVar2 = new uc.f(((int) ((System.currentTimeMillis() + ag.g0.f586a) / j)) - ((int) (ag.h0.r(14) / 1000)), (int) ((System.currentTimeMillis() + ag.g0.f586a) / j), 1);
                ArrayList arrayList11 = new ArrayList();
                Thread.sleep(1000L);
                e1 e1Var2 = a1Var.f35511a;
                ArrayList arrayList12 = new ArrayList();
                try {
                    Uri uriP3 = e1Var2.P();
                    if (uriP3 == null) {
                        jVar2 = jVar8;
                        str = "_bt";
                        list = uVar;
                    } else {
                        str = "_bt";
                        try {
                            jVar2 = jVar8;
                            try {
                                bg.f.p(uriP3.buildUpon().appendPath((String) vh.f1.j.getValue()).appendQueryParameter(AppLovinEventParameters.USER_ACCOUNT_IDENTIFIER, e1Var2.U()).appendQueryParameter("password", e1Var2.Q()).appendQueryParameter("action", (String) vh.f1.f35861q.getValue()).toString(), null, false, null, null, null, new h0(a1Var, aVar, arrayList12, 1), 62);
                                list = arrayList12;
                            } catch (Exception e10) {
                                e = e10;
                                ConcurrentLinkedQueue concurrentLinkedQueue2 = aVar.f748a;
                                og.a0.a aVar3 = e1Var2.f30064a;
                                if (aVar3 == null) {
                                    aVar3 = null;
                                }
                                concurrentLinkedQueue2.add(aVar3.f29889d + ": vod streams: error (" + e.getMessage() + ")");
                                ag.g0.b(e, null);
                                list = arrayList12;
                            }
                        } catch (Exception e11) {
                            e = e11;
                            jVar2 = jVar8;
                        }
                    }
                } catch (Exception e12) {
                    e = e12;
                    jVar2 = jVar8;
                    str = "_bt";
                }
                Iterator it4 = list.iterator();
                while (it4.hasNext()) {
                    a1.f fVar3 = (a1.f) it4.next();
                    try {
                        String str10 = fVar3.f35557e;
                        if (str10 != null && (jVar3 = (jh.j) map2.get(str10)) != null && (strE = ag.h0.E(fVar3.f35553a)) != null) {
                            String strValueOf = String.valueOf(fVar3.f35554b);
                            it = it4;
                            try {
                                map = map2;
                                try {
                                    jh.j jVar10 = new jh.j(jVar3, ng.j.f29082g);
                                    jVar10.f25967c.f22868a = strE;
                                    jVar10.f25978o = Boolean.valueOf(fVar3.f35559g);
                                    jVar10.f25967c.f22882p = fVar3.f35555c;
                                    jVar10.f25974k = Integer.valueOf(fVar3.f35554b);
                                    String str11 = fVar3.f35558f;
                                    if (str11 == null) {
                                        str11 = "mp4";
                                    }
                                    str4 = str6;
                                    try {
                                        jVar10.j = uriP2.buildUpon().appendPath("movie").appendPath(e1Var.U()).appendPath(e1Var.Q()).appendPath(strValueOf + "." + str11).toString();
                                        jVar3.f25968d.add(jVar10);
                                        jVar10.f25967c.f22869b = a0(fVar3.f35561i);
                                        jVar10.f25967c.f22871d = Y(fVar3.j);
                                        jVar10.f25967c.f22872e = Y(fVar3.f35562k);
                                        jVar10.f25967c.f22870c = Y(fVar3.f35563l);
                                        fg.c cVar2 = jVar10.f25967c;
                                        cVar2.f22884r = fVar3.f35556d;
                                        Integer num = fVar3.f35565n;
                                        if (num == null) {
                                            iZ = Z(fVar3.f35564m);
                                        } else {
                                            if (num.intValue() <= 0) {
                                                num = null;
                                            }
                                            if (num != null) {
                                                iZ = num.intValue();
                                            } else {
                                                iZ = Z(fVar3.f35564m);
                                            }
                                        }
                                        cVar2.f22873f = iZ;
                                        String str12 = fVar3.f35566o;
                                        if (str12 != null) {
                                            jVar10.b("trl", str12);
                                        }
                                        Double d10 = fVar3.f35560h;
                                        if (d10 != null) {
                                            jVar10.f25967c.f22883q = d10.doubleValue();
                                        }
                                        String str13 = fVar3.f35568q;
                                        if (str13 != null) {
                                            jVar10.f25967c.f22885s = str13;
                                        }
                                        int i15 = fVar2.f34756a;
                                        int i16 = fVar2.f34757b;
                                        int i17 = jVar10.f25967c.f22884r;
                                        if (i15 <= i17 && i17 <= i16) {
                                            arrayList11.add(jVar10);
                                        }
                                        String strN = N(fVar3.f35567p);
                                        if (strN != null) {
                                            jVar10.b("sfl", strN);
                                            cc.r rVar = cc.r.f5602a;
                                        }
                                    } catch (Exception e13) {
                                        e = e13;
                                        ag.g0.b(e, null);
                                        cc.r rVar2 = cc.r.f5602a;
                                    }
                                } catch (Exception e14) {
                                    e = e14;
                                    str4 = str6;
                                    ag.g0.b(e, null);
                                    cc.r rVar3 = cc.r.f5602a;
                                    it4 = it;
                                    map2 = map;
                                    str6 = str4;
                                }
                            } catch (Exception e15) {
                                e = e15;
                                map = map2;
                                str4 = str6;
                                ag.g0.b(e, null);
                                cc.r rVar4 = cc.r.f5602a;
                                it4 = it;
                                map2 = map;
                                str6 = str4;
                            }
                            it4 = it;
                            map2 = map;
                            str6 = str4;
                        }
                    } catch (Exception e16) {
                        e = e16;
                        it = it4;
                    }
                }
                str2 = str6;
                jh.j jVarR = R(e1Var, arrayList11);
                if (jVarR != null) {
                    yVar.add(jVarR);
                    jVarR.f25965a = jVar2;
                }
                arrayList = arrayList10;
                arrayList2 = arrayList7;
                str3 = ": no categories";
            }
        }
        arrayList2.addAll(arrayList);
        Thread.sleep(1000L);
        ArrayList arrayList13 = new ArrayList();
        List listC2 = a1.c(new a1(e1Var), aVar, 3);
        Thread.sleep(1000L);
        a1 a1Var2 = new a1(e1Var);
        List<a1.d> arrayList14 = new ArrayList();
        try {
            Uri uriP4 = e1Var.P();
            if (uriP4 == null) {
                arrayList14 = uVar;
            } else {
                bg.f.p(uriP4.buildUpon().appendPath((String) vh.f1.j.getValue()).appendQueryParameter(AppLovinEventParameters.USER_ACCOUNT_IDENTIFIER, e1Var.U()).appendQueryParameter("password", e1Var.Q()).appendQueryParameter("action", (String) vh.f1.f35859o.getValue()).toString(), null, false, null, null, null, new ah.q(6, arrayList14, a1Var2), 62);
            }
            jVar4 = null;
        } catch (Exception e17) {
            ConcurrentLinkedQueue concurrentLinkedQueue3 = aVar.f748a;
            og.a0.a aVar4 = e1Var.f30064a;
            if (aVar4 == null) {
                aVar4 = null;
            }
            concurrentLinkedQueue3.add(aVar4.f29889d + ": vod streams: error (" + e17.getMessage() + str2);
            jVar4 = null;
            ag.g0.b(e17, null);
        }
        if (arrayList14.isEmpty()) {
            ConcurrentLinkedQueue concurrentLinkedQueue4 = aVar.f748a;
            og.a0.a aVar5 = e1Var.f30064a;
            concurrentLinkedQueue4.add((aVar5 != null ? aVar5 : null).f29889d + str3);
        } else {
            jh.j jVar11 = new jh.j(jVar4, ng.j.f29081f);
            String string2 = studio.scillarium.ottnavigator.b.f33463h.get("vod-series");
            if (string2 == null) {
                string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_series);
                if (string2.length() > 0) {
                    StringBuilder sb4 = new StringBuilder();
                    char cCharAt2 = string2.charAt(0);
                    string2 = a0.g.e(sb4, Character.isLowerCase(cCharAt2) ? a4.c.q(cCharAt2, Locale.getDefault()) : String.valueOf(cCharAt2), string2, 1);
                }
            }
            jVar11.k(string2);
            jVar11.f25971g = 817;
            jVar11.b(str, "root_series");
            arrayList13.add(jVar11);
            HashMap map3 = new HashMap();
            Iterator it5 = listC2.iterator();
            while (true) {
                boolean zHasNext2 = it5.hasNext();
                yVar2 = jVar11.f25968d;
                if (!zHasNext2) {
                    break;
                }
                a1.c cVar3 = (a1.c) it5.next();
                jh.j jVar12 = new jh.j(jVar11, ng.j.f29081f);
                String strE2 = ag.h0.E(cVar3.f35527b);
                if (strE2 != null) {
                    jVar12.k(strE2);
                    String str14 = cVar3.f35526a;
                    if (str14 != null) {
                        map3.put(str14, jVar12);
                        yVar2.add(jVar12);
                    }
                }
            }
            cc.n nVar2 = ag.g0.f588c;
            long j10 = 1000;
            uc.f fVar4 = new uc.f(((int) ((System.currentTimeMillis() + ag.g0.f586a) / j10)) - ((int) (ag.h0.r(14) / 1000)), (int) ((System.currentTimeMillis() + ag.g0.f586a) / j10), 1);
            ArrayList arrayList15 = new ArrayList();
            for (a1.d dVar : arrayList14) {
                String str15 = dVar.f35537k;
                if (str15 != null) {
                    jh.j jVar13 = (jh.j) map3.get(str15);
                    jh.j jVar14 = new jh.j(jVar13 == null ? jVar11 : jVar13, ng.j.f29079d);
                    jVar14.f25975l = String.valueOf(dVar.f35529b);
                    fg.c cVar4 = jVar14.f25967c;
                    String strE3 = ag.h0.E(dVar.f35528a);
                    if (strE3 != null) {
                        cVar4.f22868a = strE3;
                        fg.c cVar5 = jVar14.f25967c;
                        cVar5.f22882p = dVar.f35530c;
                        cVar5.f22869b = a0(dVar.f35531d);
                        jVar14.f25967c.f22871d = Y(dVar.f35532e);
                        jVar14.f25967c.f22872e = Y(dVar.f35533f);
                        jVar14.f25967c.f22870c = Y(dVar.f35534g);
                        fg.c cVar6 = jVar14.f25967c;
                        Integer num2 = dVar.f35536i;
                        if (num2 == null) {
                            iZ2 = Z(dVar.f35535h);
                        } else {
                            if (num2.intValue() <= 0) {
                                num2 = null;
                            }
                            if (num2 != null) {
                                iZ2 = num2.intValue();
                            } else {
                                iZ2 = Z(dVar.f35535h);
                            }
                        }
                        cVar6.f22873f = iZ2;
                        ArrayList arrayList16 = dVar.f35539m;
                        if (arrayList16 != null) {
                            if (arrayList16.isEmpty()) {
                                arrayList16 = null;
                            }
                            if (arrayList16 != null) {
                                jVar14.b("bdi", (String) dc.s.b0(arrayList16));
                            }
                        }
                        String str16 = dVar.f35540n;
                        if (str16 != null) {
                            jVar14.b("trl", str16);
                        }
                        Double d11 = dVar.f35538l;
                        if (d11 != null) {
                            jVar14.f25967c.f22883q = d11.doubleValue();
                        }
                        String str17 = dVar.f35541o;
                        if (str17 != null) {
                            jVar14.f25967c.f22885s = str17;
                        }
                        String str18 = dVar.j;
                        if (str18 != null) {
                            jVar14.f25967c.f22884r = ag.h0.A(0, str18);
                        }
                        if (jVar13 == null) {
                            jVar13 = jVar11;
                        }
                        jVar13.f25968d.add(jVar14);
                        int i18 = jVar14.f25967c.f22884r;
                        if (fVar4.f34756a <= i18 && i18 <= fVar4.f34757b) {
                            arrayList15.add(jVar14);
                        }
                    }
                }
            }
            jh.j jVarR2 = R(e1Var, arrayList15);
            if (jVarR2 != null) {
                yVar2.add(jVarR2);
                jVarR2.f25965a = jVar11;
            }
        }
        arrayList2.addAll(arrayList13);
        return arrayList2;
    }

    @Override // og.m
    public final void H(List list, hh.o oVar, hh.n nVar) throws InterruptedException {
        if (this.f35605i.f35623i != null) {
            return;
        }
        c1 c1Var = new c1(this, oVar, nVar);
        ah.a.f(68289980006400L, xa.k.f36809a);
        List list2 = list;
        Iterator it = dc.s.T(list2, 100).iterator();
        boolean z10 = false;
        int i10 = 0;
        while (it.hasNext()) {
            int i11 = i10 + 1;
            try {
                c1Var.b((List) it.next());
            } catch (c1.a unused) {
                if (i10 == 0) {
                    CopyOnWriteArrayList<String> copyOnWriteArrayList = c1Var.f35579b.f24108i;
                    og.a0.a aVar = c1Var.f35578a.f30064a;
                    if (aVar == null) {
                        aVar = null;
                    }
                    copyOnWriteArrayList.add(aVar.f29889d + ": batch not supported, load one-by-one (slow)…");
                    cc.n nVar2 = ag.g0.f588c;
                    xa.k.a(68328634712064L);
                    z10 = true;
                }
            }
            i10 = i11;
        }
        if (z10) {
            e2 e2Var = e2.f761a;
            wc.f fVarB = wc.q.B(new dc.r(list2), new z1(29));
            e4 e4Var = new e4(c1Var, 4);
            e2Var.getClass();
            e2.b(fVarB, e4Var, 8);
        }
    }

    @Override // og.m
    public final void I() {
        this.f35605i = new b();
        this.f35602f = null;
    }

    @Override // og.m
    public final int J() {
        return this.f35605i.f35621g;
    }

    @Override // og.m
    public final boolean L() {
        return kotlin.jvm.internal.l.a(C(null), "ts");
    }

    @Override // og.m
    public final boolean M() {
        a1.b bVar = this.f35605i.f35624k;
        return (bVar != null && (bVar.f35523a || dc.s.U(f1.f35636a, bVar.f35525c))) || this.f35605i.f35622h != null;
    }

    /* JADX WARN: Code restructure failed: missing block: B:86:0x00b5, code lost:
    
        r4 = new cc.j(null, r0);
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r5v0, types: [kotlin.jvm.internal.a0] */
    /* JADX WARN: Type inference failed for: r5v1 */
    /* JADX WARN: Type inference failed for: r5v2 */
    /* JADX WARN: Type inference failed for: r5v4, types: [vg.e1$b] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final boolean O() {
        /*
            Method dump skipped, instruction units count: 468
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: vg.e1.O():boolean");
    }

    public final Uri P() {
        Integer num;
        Uri uri = this.f35602f;
        if (uri != null) {
            return uri;
        }
        vh.y0 y0Var = vh.y0.f36030a;
        String str = this.f35598b;
        if (str != null && (num = this.f35599c) != null) {
            return Uri.parse(vh.y0.c(y0Var, str + ":" + num));
        }
        if (str != null) {
            return Uri.parse(vh.y0.c(y0Var, str));
        }
        og.a0.a aVar = this.f30064a;
        if ((aVar != null ? aVar : null).f29890e == null) {
            return null;
        }
        if (aVar == null) {
            aVar = null;
        }
        String str2 = aVar.f29890e;
        if (str2 == null) {
            str2 = "";
        }
        return Uri.parse(vh.y0.c(y0Var, str2));
    }

    public final String Q() {
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        return aVar.f29892g;
    }

    public final String S(int i10, Uri uri, ng.e eVar, ng.h hVar) {
        cc.n nVar = new cc.n(new c5(this, 14));
        Uri.Builder builderAppendQueryParameter = uri.buildUpon().appendPath("streaming").appendPath((String) vh.f1.f35857m.getValue()).appendQueryParameter(AppLovinEventParameters.USER_ACCOUNT_IDENTIFIER, U()).appendQueryParameter("password", Q()).appendQueryParameter("stream", eVar.f29049g).appendQueryParameter("start", j1.a(hVar.u() + ((long) (i10 * 1000)), this.f35603g));
        long jV = hVar.v();
        cc.n nVar2 = ag.g0.f588c;
        return builderAppendQueryParameter.appendQueryParameter(fv.f15045o, String.valueOf((jV >= System.currentTimeMillis() + ag.g0.f586a || !kotlin.jvm.internal.l.a(C(eVar), "ts") || ((Number) nVar.getValue()).intValue() <= 0) ? (int) (((long) (Integer.valueOf(hVar.q()).doubleValue() * 1000)) / 60000) : Math.min((int) (((System.currentTimeMillis() + ag.g0.f586a) - hVar.u()) / 60000), (int) (ag.h0.s(Integer.valueOf(((Number) nVar.getValue()).intValue())) / 60000)))).toString();
    }

    public final String T(int i10, Uri uri, ng.e eVar, ng.h hVar) {
        return uri.buildUpon().appendPath("timeshift").appendPath(U()).appendPath(Q()).appendPath(String.valueOf(hVar.q() / 60)).appendPath(j1.a(hVar.u() + ((long) (i10 * 1000)), this.f35603g)).appendPath(eVar.f29049g + "." + X(eVar)).toString();
    }

    public final String U() {
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        return aVar.f29891f;
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0088 A[PHI: r12
      0x0088: PHI (r12v4 java.lang.String) = (r12v3 java.lang.String), (r12v18 java.lang.String) binds: [B:5:0x0072, B:10:0x0080] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:14:0x009a  */
    /* JADX WARN: Code duplicated, block: B:15:0x009f  */
    /* JADX WARN: Code duplicated, block: B:22:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:23:0x00ce  */
    /* JADX WARN: Code duplicated, block: B:26:0x00de  */
    /* JADX WARN: Code duplicated, block: B:29:0x00e5  */
    /* JADX WARN: Code duplicated, block: B:31:0x00ec  */
    /* JADX WARN: Code duplicated, block: B:34:0x00fd A[LOOP:1: B:30:0x00ea->B:34:0x00fd, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:35:0x0100 A[EDGE_INSN: B:35:0x0100->B:36:0x0101 BREAK  A[LOOP:1: B:30:0x00ea->B:34:0x00fd]] */
    /* JADX WARN: Code duplicated, block: B:38:0x0105  */
    /* JADX WARN: Code duplicated, block: B:39:0x010a  */
    /* JADX WARN: Code duplicated, block: B:42:0x0118  */
    /* JADX WARN: Code duplicated, block: B:43:0x011d  */
    /* JADX WARN: Code duplicated, block: B:46:0x0124 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:47:0x0126  */
    /* JADX WARN: Code duplicated, block: B:48:0x012d  */
    /* JADX WARN: Code duplicated, block: B:51:0x0134 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:52:0x0136  */
    /* JADX WARN: Code duplicated, block: B:53:0x013d  */
    /* JADX WARN: Code duplicated, block: B:56:0x0144  */
    /* JADX WARN: Code duplicated, block: B:59:0x014e  */
    /* JADX WARN: Code duplicated, block: B:60:0x0153  */
    /* JADX WARN: Code duplicated, block: B:63:0x015a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:64:0x015c  */
    /* JADX WARN: Code duplicated, block: B:65:0x0163  */
    /* JADX WARN: Code duplicated, block: B:68:0x016a  */
    /* JADX WARN: Code duplicated, block: B:71:0x019e  */
    /* JADX WARN: Code duplicated, block: B:72:0x01a5  */
    /* JADX WARN: Code duplicated, block: B:75:0x01ac A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:76:0x01ae  */
    /* JADX WARN: Code duplicated, block: B:79:0x01ba  */
    /* JADX WARN: Code duplicated, block: B:82:0x01cd  */
    /* JADX WARN: Code duplicated, block: B:83:0x01d4  */
    /* JADX WARN: Code duplicated, block: B:90:0x0101 A[EDGE_INSN: B:90:0x0101->B:36:0x0101 BREAK  A[LOOP:1: B:30:0x00ea->B:34:0x00fd], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:91:0x0100 A[SYNTHETIC] */
    public final void V(JSONArray jSONArray, Uri uri, JSONObject jSONObject, int i10, String str, ArrayList<jh.j> arrayList, JSONArray jSONArray2) throws JSONException {
        fg.c cVar;
        String strE;
        JSONObject jSONObject2;
        String strOptString;
        String strOptString2;
        String strE2;
        String strOptString3;
        String strE3;
        String strOptString4;
        String strE4;
        long jOptLong;
        String strOptString5;
        String strOptString6;
        String strOptString7;
        int length;
        int i11;
        String strD0;
        int iK;
        String strSubstring;
        String strE5;
        int length2 = jSONArray.length();
        for (int i12 = 0; i12 < length2; i12++) {
            JSONObject jSONObject3 = jSONArray.getJSONObject(i12);
            JSONObject jSONObjectOptJSONObject = jSONObject3.optJSONObject("info");
            jh.j jVar = new jh.j(null, ng.j.f29082g);
            jVar.j = uri.buildUpon().appendPath("series").appendPath(U()).appendPath(Q()).appendPath(jSONObject3.optString("id") + "." + jSONObject3.optString("container_extension", "mkv")).toString();
            fg.c cVar2 = jVar.f25967c;
            String strE6 = ag.h0.E(jSONObject.optString("name"));
            if (strE6 != null) {
                cVar2.f22868a = strE6;
                jVar.f25967c.j = jSONObject3.optInt("season");
                cVar = jVar.f25967c;
                if (cVar.j == 0) {
                    cVar.j = i10;
                }
                cVar.f22877k = jSONObject3.optInt("episode_num", 0);
                strE = ag.h0.E(jSONObject3.optString(com.huawei.openalliance.ad.constant.w.ck));
                if (strE != null && xc.n.y(strE, " - S", false)) {
                    strD0 = xc.n.d0(strE, " - S");
                    iK = xc.n.K(6, strD0, " - ");
                    if (iK == -1) {
                        strSubstring = "";
                    } else {
                        strSubstring = strD0.substring(3 + iK, strD0.length());
                    }
                    strE5 = ag.h0.E(strSubstring);
                    if (strE5 != null) {
                        strE = strE5;
                    }
                }
                jVar.f25967c.f22878l = strE;
                if (jSONArray2 != null) {
                    jSONObject2 = null;
                    break;
                }
                length = jSONArray2.length();
                i11 = 0;
                while (true) {
                    if (i11 < length) {
                        jSONObject2 = null;
                        break;
                    }
                    jSONObject2 = jSONArray2.getJSONObject(i11);
                    if (jSONObject2.optInt("season_number") == jVar.f25967c.j) {
                        break;
                    } else {
                        i11++;
                    }
                }
                if (jSONObjectOptJSONObject != null) {
                    strOptString = jSONObjectOptJSONObject.optString("movie_image");
                } else {
                    strOptString = null;
                }
                jVar.b("bdi", ag.h0.E(strOptString));
                fg.c cVar3 = jVar.f25967c;
                if (jSONObjectOptJSONObject != null) {
                    strOptString2 = jSONObjectOptJSONObject.optString("movie_image");
                } else {
                    strOptString2 = null;
                }
                strE2 = ag.h0.E(strOptString2);
                if (strE2 == null) {
                    if (jSONObject2 != null) {
                        strOptString6 = jSONObject2.optString("cover_big");
                    } else {
                        strOptString6 = null;
                    }
                    strE2 = ag.h0.E(strOptString6);
                    if (strE2 == null) {
                        if (jSONObject2 != null) {
                            strOptString7 = jSONObject2.optString("season.cover");
                        } else {
                            strOptString7 = null;
                        }
                        strE2 = ag.h0.E(strOptString7);
                        if (strE2 == null) {
                            strE2 = str;
                        }
                    }
                }
                cVar3.f22882p = strE2;
                fg.c cVar4 = jVar.f25967c;
                if (jSONObjectOptJSONObject != null) {
                    strOptString3 = jSONObjectOptJSONObject.optString("plot");
                } else {
                    strOptString3 = null;
                }
                strE3 = ag.h0.E(strOptString3);
                if (strE3 == null) {
                    if (jSONObject2 != null) {
                        strOptString5 = jSONObject2.optString("overview");
                    } else {
                        strOptString5 = null;
                    }
                    strE3 = ag.h0.E(strOptString5);
                    if (strE3 == null) {
                        strE3 = jSONObject.optString("plot");
                    }
                }
                cVar4.f22869b = strE3;
                jVar.f25967c.f22871d = Y(jSONObject.optString("cast"));
                jVar.f25967c.f22872e = Y(jSONObject.optString("director"));
                jVar.f25967c.f22870c = Y(jSONObject.optString("genre"));
                fg.c cVar5 = jVar.f25967c;
                if (jSONObjectOptJSONObject != null) {
                    strOptString4 = jSONObjectOptJSONObject.optString("releasedate");
                } else {
                    strOptString4 = null;
                }
                strE4 = ag.h0.E(strOptString4);
                if (strE4 == null) {
                    strE4 = ag.h0.E(jSONObject2 != null ? jSONObject2.optString("air_date") : null);
                    if (strE4 == null) {
                        strE4 = jSONObject.optString("releaseDate");
                    }
                }
                cVar5.f22873f = Z(strE4);
                fg.c cVar6 = jVar.f25967c;
                long j = 1000;
                if (jSONObjectOptJSONObject != null) {
                    jOptLong = jSONObjectOptJSONObject.optLong("duration_secs");
                } else {
                    jOptLong = 0;
                }
                cVar6.f22875h = j * jOptLong;
                arrayList.add(jVar);
            } else {
                strE6 = ag.h0.E(jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optString("name") : null);
                if (strE6 != null) {
                    cVar2.f22868a = strE6;
                    jVar.f25967c.j = jSONObject3.optInt("season");
                    cVar = jVar.f25967c;
                    if (cVar.j == 0) {
                        cVar.j = i10;
                    }
                    cVar.f22877k = jSONObject3.optInt("episode_num", 0);
                    strE = ag.h0.E(jSONObject3.optString(com.huawei.openalliance.ad.constant.w.ck));
                    if (strE != null) {
                        strD0 = xc.n.d0(strE, " - S");
                        iK = xc.n.K(6, strD0, " - ");
                        if (iK == -1) {
                            strSubstring = "";
                        } else {
                            strSubstring = strD0.substring(3 + iK, strD0.length());
                        }
                        strE5 = ag.h0.E(strSubstring);
                        if (strE5 != null) {
                            strE = strE5;
                        }
                    }
                    jVar.f25967c.f22878l = strE;
                    if (jSONArray2 != null) {
                        jSONObject2 = null;
                        break;
                    }
                    length = jSONArray2.length();
                    i11 = 0;
                    while (true) {
                        if (i11 < length) {
                            jSONObject2 = null;
                            break;
                        }
                        jSONObject2 = jSONArray2.getJSONObject(i11);
                        if (jSONObject2.optInt("season_number") == jVar.f25967c.j) {
                            break;
                            break;
                        }
                        i11++;
                    }
                    if (jSONObjectOptJSONObject != null) {
                        strOptString = jSONObjectOptJSONObject.optString("movie_image");
                    } else {
                        strOptString = null;
                    }
                    jVar.b("bdi", ag.h0.E(strOptString));
                    fg.c cVar7 = jVar.f25967c;
                    if (jSONObjectOptJSONObject != null) {
                        strOptString2 = jSONObjectOptJSONObject.optString("movie_image");
                    } else {
                        strOptString2 = null;
                    }
                    strE2 = ag.h0.E(strOptString2);
                    if (strE2 == null) {
                        if (jSONObject2 != null) {
                            strOptString6 = jSONObject2.optString("cover_big");
                        } else {
                            strOptString6 = null;
                        }
                        strE2 = ag.h0.E(strOptString6);
                        if (strE2 == null) {
                            if (jSONObject2 != null) {
                                strOptString7 = jSONObject2.optString("season.cover");
                            } else {
                                strOptString7 = null;
                            }
                            strE2 = ag.h0.E(strOptString7);
                            if (strE2 == null) {
                                strE2 = str;
                            }
                        }
                    }
                    cVar7.f22882p = strE2;
                    fg.c cVar8 = jVar.f25967c;
                    if (jSONObjectOptJSONObject != null) {
                        strOptString3 = jSONObjectOptJSONObject.optString("plot");
                    } else {
                        strOptString3 = null;
                    }
                    strE3 = ag.h0.E(strOptString3);
                    if (strE3 == null) {
                        if (jSONObject2 != null) {
                            strOptString5 = jSONObject2.optString("overview");
                        } else {
                            strOptString5 = null;
                        }
                        strE3 = ag.h0.E(strOptString5);
                        if (strE3 == null) {
                            strE3 = jSONObject.optString("plot");
                        }
                    }
                    cVar8.f22869b = strE3;
                    jVar.f25967c.f22871d = Y(jSONObject.optString("cast"));
                    jVar.f25967c.f22872e = Y(jSONObject.optString("director"));
                    jVar.f25967c.f22870c = Y(jSONObject.optString("genre"));
                    fg.c cVar9 = jVar.f25967c;
                    if (jSONObjectOptJSONObject != null) {
                        strOptString4 = jSONObjectOptJSONObject.optString("releasedate");
                    } else {
                        strOptString4 = null;
                    }
                    strE4 = ag.h0.E(strOptString4);
                    if (strE4 == null) {
                        strE4 = ag.h0.E(jSONObject2 != null ? jSONObject2.optString("air_date") : null);
                        if (strE4 == null) {
                            strE4 = jSONObject.optString("releaseDate");
                        }
                    }
                    cVar9.f22873f = Z(strE4);
                    fg.c cVar10 = jVar.f25967c;
                    long j10 = 1000;
                    if (jSONObjectOptJSONObject != null) {
                        jOptLong = jSONObjectOptJSONObject.optLong("duration_secs");
                    } else {
                        jOptLong = 0;
                    }
                    cVar10.f22875h = j10 * jOptLong;
                    arrayList.add(jVar);
                }
            }
        }
    }

    public final void W(a4 a4Var) throws IOException {
        Uri uriP = P();
        if (uriP == null) {
            return;
        }
        bg.f fVar = bg.f.f4679a;
        String string = uriP.buildUpon().appendPath((String) vh.f1.j.getValue()).appendQueryParameter(AppLovinEventParameters.USER_ACCOUNT_IDENTIFIER, U()).appendQueryParameter("password", Q()).appendQueryParameter("action", (String) vh.f1.f35855k.getValue()).toString();
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        List listSingletonList = Collections.singletonList(new cc.j("User-Agent", ag.h0.E(aVar.f29897m.d(fr.f15004a))));
        ArrayList arrayList = new ArrayList();
        for (Object obj : listSingletonList) {
            if (((cc.j) obj).f5589b != 0) {
                arrayList.add(obj);
            }
        }
        int iC = dc.a0.c(dc.m.O(arrayList));
        if (iC < 16) {
            iC = 16;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj2 = arrayList.get(i10);
            i10++;
            cc.j jVar = (cc.j) obj2;
            linkedHashMap.put(jVar.f5588a, jVar.f5589b);
        }
        BufferedReader bufferedReaderO = bg.f.o(string, linkedHashMap, null, 12);
        if (bufferedReaderO != null) {
            try {
                cc.n nVar = ag.k.f605a;
                JsonReader jsonReaderE = ag.k.e(bufferedReaderO);
                try {
                    try {
                        jsonReaderE.peek();
                        ArrayList arrayList2 = new ArrayList();
                        jsonReaderE.beginArray();
                        while (jsonReaderE.hasNext()) {
                            a aVar2 = new a(0);
                            cc.n nVar2 = ag.k.f605a;
                            ag.k.d(jsonReaderE, new ag.e(6, aVar2, jsonReaderE));
                            a4Var.invoke(aVar2);
                            arrayList2.add(aVar2);
                        }
                        jsonReaderE.endArray();
                    } catch (EOFException unused) {
                        cc.n nVar3 = ag.g0.f588c;
                    }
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

    /* JADX WARN: Type inference failed for: r2v5, types: [java.lang.Object, java.util.List] */
    public final String X(ng.e eVar) {
        String strC = C(eVar);
        if (strC == null && (strC = (String) dc.s.c0(this.f35605i.f35618d)) == null) {
            strC = "ts";
        }
        return strC.equals("hls") ? "m3u8" : strC;
    }

    @Override // og.m
    public final og.m.a a() {
        og.m.a aVar = this.f35605i.j;
        return aVar == null ? super.a() : aVar;
    }

    @Override // og.m
    public final double d() {
        b bVar = this.f35605i;
        g1 g1Var = bVar.f35623i;
        return g1Var != null ? g1Var.d() : bVar.f35617c;
    }

    @Override // og.m
    public final String f(ng.e eVar) {
        String strF;
        g1 g1Var = this.f35605i.f35623i;
        if (g1Var != null && (strF = g1Var.f(eVar)) != null && xc.n.y(strF, "://", false)) {
            return strF;
        }
        Uri uriP = P();
        if (uriP == null) {
            return null;
        }
        return uriP.buildUpon().appendPath("live").appendPath(U()).appendPath(Q()).appendPath(eVar.f29049g + "." + X(eVar)).toString();
    }

    @Override // og.m
    public final List<hh.z> i(hh.o oVar) {
        int i10;
        g1 g1Var = this.f35605i.f35623i;
        if (g1Var != null) {
            return g1Var.i(oVar);
        }
        Uri uriP = P();
        if (uriP == null) {
            return dc.u.f21755a;
        }
        if (g3.B1.l(true)) {
            int iD = ((int) d()) / 24;
            int iT = (int) g3.K0.t(true);
            if (iT > 0) {
                iD = Math.min(iD, iT);
            }
            i10 = iD * (-1);
        } else {
            i10 = 0;
        }
        Uri.Builder builderBuildUpon = uriP.buildUpon();
        cc.n nVar = vh.f1.f35858n;
        Uri.Builder builderAppendQueryParameter = builderBuildUpon.appendPath((String) nVar.getValue()).appendQueryParameter(AppLovinEventParameters.USER_ACCOUNT_IDENTIFIER, U()).appendQueryParameter("password", Q());
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        String string = builderAppendQueryParameter.appendQueryParameter("prev_days", String.valueOf(hh.o.a(aVar) ? Math.min(2, Math.abs(i10)) : Math.min(7, Math.abs(i10)))).appendQueryParameter("next_days", "2").toString();
        String string2 = uriP.buildUpon().appendPath((String) nVar.getValue()).appendQueryParameter(AppLovinEventParameters.USER_ACCOUNT_IDENTIFIER, U()).appendQueryParameter("password", Q()).toString();
        og.a0.a aVar2 = this.f30064a;
        List listSingletonList = Collections.singletonList(Integer.valueOf((aVar2 != null ? aVar2 : null).f29886a));
        SparseArray sparseArray = new SparseArray();
        sparseArray.put(2, Collections.singletonList(string2));
        cc.r rVar = cc.r.f5602a;
        return Collections.singletonList(new hh.z(2, string, listSingletonList, false, sparseArray, null, 152));
    }

    /* JADX WARN: Code duplicated, block: B:42:0x0093  */
    /* JADX WARN: Code duplicated, block: B:44:0x009b  */
    /* JADX WARN: Code duplicated, block: B:46:0x00a1  */
    /* JADX WARN: Code duplicated, block: B:49:0x00ab  */
    /* JADX WARN: Code duplicated, block: B:52:0x00b5  */
    /* JADX WARN: Code duplicated, block: B:76:0x00c3 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:77:? A[LOOP:1: B:50:0x00af->B:77:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // og.m
    public final String m(ng.e eVar, ng.h hVar, int i10) {
        List list;
        List list2;
        Iterator it;
        String strM;
        g1 g1Var = this.f35605i.f35623i;
        if (g1Var != null && (strM = g1Var.m(eVar, hVar, i10)) != null && xc.n.y(strM, "://", false)) {
            return strM;
        }
        Uri uriP = P();
        if (uriP == null) {
            return "";
        }
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        String strD = aVar.f29897m.d("pp:arproto");
        if (strD == null || strD.equals("auto")) {
            strD = null;
        }
        if (strD == null && this.f35604h == null) {
            cc.n nVar = ag.g0.f588c;
            cc.j jVarB = bg.f.b(null, T(i10, uriP, eVar, hVar));
            int iIntValue = ((Number) jVarB.f5588a).intValue();
            Map map = (Map) jVarB.f5589b;
            if (iIntValue == 200) {
                List list3 = (List) map.get("content-type");
                if (list3 != null) {
                    List list4 = list3;
                    if (!(list4 instanceof Collection) || !list4.isEmpty()) {
                        Iterator it2 = list4.iterator();
                        while (true) {
                            if (!it2.hasNext()) {
                                list = (List) map.get("content-type");
                                if (list != null) {
                                    list2 = list;
                                    if ((list2 instanceof Collection) || !list2.isEmpty()) {
                                        it = list2.iterator();
                                        while (it.hasNext()) {
                                            if (xc.n.y((String) it.next(), "application/", false)) {
                                            }
                                        }
                                    }
                                }
                            } else if (xc.n.y((String) it2.next(), "video/", false)) {
                            }
                            cc.n nVar2 = ag.g0.f588c;
                            this.f35604h = "xui";
                            break;
                        }
                    }
                    list = (List) map.get("content-type");
                    if (list != null) {
                        list2 = list;
                        if (list2 instanceof Collection) {
                            it = list2.iterator();
                            while (it.hasNext()) {
                                if (xc.n.y((String) it.next(), "application/", false)) {
                                    cc.n nVar3 = ag.g0.f588c;
                                    this.f35604h = "xui";
                                    break;
                                }
                            }
                        } else {
                            it = list2.iterator();
                            while (it.hasNext()) {
                                if (xc.n.y((String) it.next(), "application/", false)) {
                                    cc.n nVar4 = ag.g0.f588c;
                                    this.f35604h = "xui";
                                    break;
                                }
                            }
                        }
                    }
                } else {
                    list = (List) map.get("content-type");
                    if (list != null) {
                        list2 = list;
                        if (list2 instanceof Collection) {
                            it = list2.iterator();
                            while (it.hasNext()) {
                                if (xc.n.y((String) it.next(), "application/", false)) {
                                    cc.n nVar5 = ag.g0.f588c;
                                    this.f35604h = "xui";
                                    break;
                                }
                            }
                        } else {
                            it = list2.iterator();
                            while (it.hasNext()) {
                                if (xc.n.y((String) it.next(), "application/", false)) {
                                    cc.n nVar6 = ag.g0.f588c;
                                    this.f35604h = "xui";
                                    break;
                                }
                            }
                        }
                    }
                }
            }
            if (this.f35604h == null) {
                cc.j jVarB2 = bg.f.b(null, S(i10, uriP, eVar, hVar));
                int iIntValue2 = ((Number) jVarB2.f5588a).intValue();
                cc.n nVar7 = ag.g0.f588c;
                if (iIntValue2 == 200) {
                    this.f35604h = "xc";
                }
            }
        }
        if (strD == null) {
            strD = this.f35604h;
        }
        if (kotlin.jvm.internal.l.a(strD, "xui")) {
            return T(i10, uriP, eVar, hVar);
        }
        return kotlin.jvm.internal.l.a(strD, "xc") ? S(i10, uriP, eVar, hVar) : S(i10, uriP, eVar, hVar);
    }

    @Override // og.m
    public final boolean n() {
        return true;
    }

    @Override // og.m
    public final boolean o() {
        return true;
    }

    @Override // og.m
    public final boolean s() {
        b bVar = this.f35605i;
        g1 g1Var = bVar.f35623i;
        return g1Var != null ? g1Var.f35752f : bVar.f35616b;
    }

    @Override // og.m
    public final boolean t() {
        if (this.f35598b != null) {
            og.a0.a aVar = this.f30064a;
            if ((aVar != null ? aVar : null).f29891f != null) {
                if ((aVar != null ? aVar : null).f29892g != null) {
                    return true;
                }
            }
            return false;
        }
        og.a0.a aVar2 = this.f30064a;
        if ((aVar2 != null ? aVar2 : null).f29891f != null) {
            if ((aVar2 != null ? aVar2 : null).f29892g != null) {
                if ((aVar2 != null ? aVar2 : null).f29890e != null) {
                    return true;
                }
            }
        }
        return false;
    }

    @Override // og.m
    public final String y() {
        b bVar = this.f35605i;
        String str = bVar.f35622h;
        if (str != null) {
            return str;
        }
        a1.b bVar2 = bVar.f35624k;
        if (bVar2 == null) {
            return null;
        }
        Integer num = bVar2.f35525c;
        if (num == null) {
            if (!bVar2.f35523a) {
                return null;
            }
            studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
            return studio.scillarium.ottnavigator.b.a.a().getString(R.string.invalid_domain);
        }
        studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
        return studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred) + ": " + num;
    }

    @Override // og.m
    public final void z(sh.h hVar, vh.r0 r0Var, String str) {
        if (str.equals("generic")) {
            og.a0.a aVar = this.f30064a;
            String strD = (aVar != null ? aVar : null).f29897m.d("stt");
            if (strD == null) {
                strD = "auto";
            }
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            Map mapG = dc.b0.g(new cc.j("auto", studio.scillarium.ottnavigator.b.a.a().getString(R.string.choose_auto)), new cc.j("hls", "HLS"), new cc.j("ts", "MPEG-TS"));
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_stream_tech), (CharSequence) mapG.get(strD), null, false, false, new gg.a(15), null, null, null, null, null, false, null, null, false, new nh.x(mapG, strD, r0Var, this, 2), 65500);
            return;
        }
        if (str.equals("archive")) {
            if (this.f35605i.f35616b) {
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                vh.r0.b(r0Var, hVar, "API (try changing if not working)", "pp:arproto", dc.b0.g(new cc.j("auto", studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_detected)), new cc.j("xc", "Standard"), new cc.j("xui", "XUI")), null, 3191, 48);
            }
            if (this.f35605i.f35616b && kotlin.jvm.internal.l.a(C(null), "ts")) {
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                Map mapSingletonMap = Collections.singletonMap("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_detected));
                uc.f fVar = new uc.f(1, 12, 1);
                ArrayList arrayList = new ArrayList(dc.m.O(fVar));
                Iterator it = fVar.iterator();
                while (((uc.e) it).f34761c) {
                    int iNextInt = ((uc.e) it).nextInt();
                    String strValueOf = String.valueOf(iNextInt);
                    studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                    androidx.appcompat.view.menu.r.i(strValueOf, androidx.appcompat.widget.z.e(iNextInt, " ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.hours)), arrayList);
                }
                vh.r0.b(r0Var, hVar, "stream duration", "pp:dur", dc.b0.k(mapSingletonMap, arrayList), new gg.a(66), null, 80);
            }
        }
    }
}
