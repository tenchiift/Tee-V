package vg;

import ah.c5;
import ah.e2;
import ah.e4;
import ah.g5;
import ah.k4;
import ah.m3;
import ah.p1;
import ah.u3;
import android.content.SharedPreferences;
import android.util.JsonToken;
import com.applovin.impl.v8;
import com.huawei.hms.framework.common.ContainerUtils;
import com.huawei.hms.framework.common.NetworkUtil;
import java.io.Reader;
import java.net.HttpCookie;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.locks.ReentrantLock;
import kg.g3;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import studio.scillarium.ottnavigator.R;
import vh.j1;

/* JADX INFO: loaded from: classes4.dex */
public final class g0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final og.a0.a f35637a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f35638b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f35639c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f35640d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f35641e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f35642f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f35643g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f35644h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f35645i;
    public final String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f35646k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ag.z<String, HttpCookie> f35647l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final o0 f35648m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public String f35649n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Integer f35650o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public String f35651p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final ReentrantLock f35652q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public volatile long f35653r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f35654s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final cc.n f35655t;

    public static final /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f35656a;

        static {
            int[] iArr = new int[JsonToken.values().length];
            try {
                iArr[JsonToken.STRING.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[JsonToken.NUMBER.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            f35656a = iArr;
        }
    }

    public g0(og.a0.a aVar, String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10) {
        String strE = vh.z.f36032b;
        if (strE == null) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            SharedPreferences sharedPreferencesA = s1.a.a(studio.scillarium.ottnavigator.b.a.a());
            String language = studio.scillarium.ottnavigator.a.f33449b.get("ui-lang");
            language = language == null ? Locale.getDefault().getLanguage() : language;
            strE = ag.h0.E(sharedPreferencesA.getString(g3.f26711m1.f26789a, language));
            strE = strE == null ? language : strE;
            vh.z.f36032b = strE;
        }
        String[] strArr = xa.k.f36809a;
        ah.a.f(57844619542528L, strArr);
        ah.a.f(57874684313600L, strArr);
        ah.a.f(57896159150080L, strArr);
        this.f35637a = aVar;
        this.f35638b = str;
        this.f35639c = str2;
        this.f35640d = str3;
        this.f35641e = str4;
        this.f35642f = strE;
        this.f35643g = str5;
        this.f35644h = str6;
        this.f35645i = str7;
        this.j = str9;
        this.f35646k = str10;
        this.f35647l = new ag.z<>(3);
        this.f35648m = new o0(str8);
        this.f35651p = ah.a.f(57934813855744L, strArr);
        this.f35652q = new ReentrantLock();
        this.f35654s = true;
        this.f35655t = new cc.n(new cg.y(12));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ String c(g0 g0Var, LinkedHashMap linkedHashMap, boolean z10, boolean z11, pc.l lVar, boolean z12, int i10) {
        if ((i10 & 2) != 0) {
            z10 = true;
        }
        if ((i10 & 4) != 0) {
            z11 = true;
        }
        if ((i10 & 8) != 0) {
            lVar = null;
        }
        if ((i10 & 16) != 0) {
            z12 = true;
        }
        return g0Var.b(linkedHashMap, z10, z11, lVar, z12, true);
    }

    public static void n(g0 g0Var, LinkedHashMap linkedHashMap, u3 u3Var, pc.l lVar, int i10) {
        int i11 = (i10 & 4) != 0 ? NetworkUtil.UNAVAILABLE : 1;
        u3 u3Var2 = (i10 & 16) != 0 ? null : u3Var;
        g0Var.getClass();
        String[] strArr = xa.k.f36809a;
        ah.a.f(64368674865152L, strArr);
        int i12 = 1;
        while (true) {
            kotlin.jvm.internal.y yVar = new kotlin.jvm.internal.y();
            yVar.f27029a = 2;
            LinkedHashMap linkedHashMap2 = new LinkedHashMap(linkedHashMap);
            linkedHashMap2.put(ah.a.f(64415919505408L, strArr), String.valueOf(i12));
            JSONObject jSONObjectV = ag.h0.v(ag.h0.C(c(g0Var, linkedHashMap2, false, false, new hh.e0(yVar, 5), false, 38)), ah.a.f(64424509440000L, strArr));
            if (jSONObjectV == null) {
                return;
            }
            int iCeil = (int) Math.ceil(((double) jSONObjectV.optInt(ah.a.f(64437394341888L, strArr))) / ((double) jSONObjectV.optInt(ah.a.f(64488933949440L, strArr), 10)));
            if (i11 <= iCeil) {
                iCeil = i11;
            }
            Object objOpt = jSONObjectV.opt(ah.a.f(64553358458880L, strArr));
            if (objOpt != null) {
                if (objOpt instanceof JSONArray) {
                    lVar.invoke(objOpt);
                }
                i12++;
                if (i12 > iCeil) {
                    return;
                }
                if (u3Var2 != null && ((Boolean) u3Var2.invoke()).booleanValue()) {
                    return;
                }
            }
        }
    }

    public static void o(final g0 g0Var, final LinkedHashMap linkedHashMap, pc.l lVar, int i10, boolean z10, int i11) {
        int iOptInt;
        if ((i11 & 8) != 0) {
            i10 = NetworkUtil.UNAVAILABLE;
        }
        final boolean z11 = (i11 & 16) != 0 ? false : z10;
        g0Var.getClass();
        String[] strArr = xa.k.f36809a;
        ah.a.f(64574833295360L, strArr);
        LinkedHashMap linkedHashMap2 = new LinkedHashMap(linkedHashMap);
        linkedHashMap2.put(ah.a.f(64622077935616L, strArr), ah.a.f(64630667870208L, strArr));
        JSONObject jSONObjectV = ag.h0.v(ag.h0.C(c(g0Var, linkedHashMap2, false, false, null, z11, 46)), ah.a.f(64639257804800L, strArr));
        if (jSONObjectV != null && (iOptInt = jSONObjectV.optInt(ah.a.f(64652142706688L, strArr), 0)) > 0) {
            int iOptInt2 = jSONObjectV.optInt(ah.a.f(64703682314240L, strArr), 14);
            Object objOpt = jSONObjectV.opt(ah.a.f(64768106823680L, strArr));
            if (objOpt == null) {
                return;
            }
            if (!((objOpt instanceof JSONArray) && kotlin.jvm.internal.l.a(lVar.invoke(objOpt), Boolean.FALSE)) && iOptInt > iOptInt2) {
                int i12 = iOptInt / iOptInt2;
                if (iOptInt % iOptInt2 > 0) {
                    i12++;
                }
                if (i12 <= i10) {
                    i10 = i12;
                }
                e2 e2Var = e2.f761a;
                dc.r rVar = new dc.r(new uc.f(2, i10, 1));
                pc.l lVar2 = new pc.l() { // from class: vg.e0
                    @Override // pc.l
                    public final Object invoke(Object obj) {
                        Integer num = (Integer) obj;
                        int iIntValue = num.intValue();
                        LinkedHashMap linkedHashMap3 = new LinkedHashMap(linkedHashMap);
                        String[] strArr2 = xa.k.f36809a;
                        linkedHashMap3.put(ah.a.f(68122476281856L, strArr2), String.valueOf(iIntValue));
                        JSONObject jSONObjectV2 = ag.h0.v(ag.h0.C(g0.c(this.f35595a, linkedHashMap3, false, false, null, z11, 46)), ah.a.f(68131066216448L, strArr2));
                        if (jSONObjectV2 == null) {
                            jSONObjectV2 = new JSONObject();
                        }
                        return new cc.j(num, jSONObjectV2.opt(ah.a.f(68143951118336L, strArr2)));
                    }
                };
                e2Var.getClass();
                Iterator it = dc.s.r0(e2.b(rVar, lVar2, 4), new g5(1)).iterator();
                while (it.hasNext()) {
                    B b10 = ((cc.j) it.next()).f5589b;
                    if ((b10 instanceof JSONArray) && kotlin.jvm.internal.l.a(lVar.invoke(b10), Boolean.FALSE)) {
                        return;
                    }
                }
            }
        }
    }

    public final boolean a(boolean z10) {
        boolean zM = m(0);
        String[] strArr = xa.k.f36809a;
        if (!zM) {
            this.f35651p = ah.a.f(59399397703680L, strArr);
            return false;
        }
        this.f35651p = ah.a.f(59455232278528L, strArr);
        int i10 = 13;
        String str = this.f35639c;
        if (str == null) {
            JSONObject jSONObjectH = h();
            if (!jSONObjectH.has(ah.a.f(59459527245824L, strArr))) {
                this.f35651p = a9.b.c(jSONObjectH.optString(ah.a.f(59476707115008L, strArr), ah.a.f(59519656787968L, strArr)), " ", jSONObjectH.optString(ah.a.f(59523951755264L, strArr), ah.a.f(59541131624448L, strArr)));
                return false;
            }
            p(jSONObjectH);
        } else {
            cc.j jVar = new cc.j(ah.a.f(59545426591744L, strArr), ah.a.f(59566901428224L, strArr));
            cc.j jVar2 = new cc.j(ah.a.f(59584081297408L, strArr), ah.a.f(59614146068480L, strArr));
            cc.j jVar3 = new cc.j(ah.a.f(59648505806848L, strArr), str);
            cc.j jVar4 = new cc.j(ah.a.f(59674275610624L, strArr), this.f35640d);
            String strF = ah.a.f(59712930316288L, strArr);
            String strF2 = this.f35644h;
            if (strF2 == null) {
                strF2 = ah.a.f(59755879989248L, strArr);
            }
            cc.j jVar5 = new cc.j(strF, strF2);
            String strF3 = ah.a.f(59760174956544L, strArr);
            String strF4 = this.f35645i;
            if (strF4 == null) {
                strF4 = ah.a.f(59807419596800L, strArr);
            }
            String strC = c(this, dc.b0.f(jVar, jVar2, jVar3, jVar4, jVar5, new cc.j(strF3, strF4)), false, false, null, false, 62);
            if (!xc.n.y(strC, ah.a.f(59811714564096L, strArr), false)) {
                JSONObject jSONObjectV = ag.h0.v(ag.h0.C(strC), ah.a.f(59854664237056L, strArr));
                this.f35651p = a9.b.c(jSONObjectV != null ? jSONObjectV.optString(ah.a.f(59867549138944L, strArr), ah.a.f(59910498811904L, strArr)) : null, " ", jSONObjectV != null ? jSONObjectV.optString(ah.a.f(59914793779200L, strArr), ah.a.f(59931973648384L, strArr)) : null);
                return false;
            }
            if (!z10) {
                ag.g0.d(new c5(this, i10));
            }
        }
        if (!z10) {
            e2 e2Var = e2.f761a;
            e2.f(e2Var, new p1(this, 16));
            e2.f(e2Var, new eg.a(this, 11));
            e2.f(e2Var, new dh.i(this, i10));
        }
        return true;
    }

    public final String b(LinkedHashMap<String, String> linkedHashMap, boolean z10, boolean z11, pc.l<? super String, Boolean> lVar, boolean z12, boolean z13) throws InterruptedException {
        boolean zA;
        String[] strArr = xa.k.f36809a;
        ah.a.f(58171037057024L, strArr);
        long j = this.f35653r;
        StringBuilder sb2 = new StringBuilder(4096);
        d(linkedHashMap, z10, z11, z12, new m3(7, new char[4096], sb2));
        String string = sb2.toString();
        ah.a.f(58201101828096L, strArr);
        if (z13 && z10 && xc.l.w(string, ah.a.f(58046483005440L, strArr), true)) {
            this.f35652q.lock();
            try {
                if (this.f35653r != j) {
                    this.f35652q.unlock();
                    zA = true;
                } else {
                    cc.n nVar = ag.g0.f588c;
                    xa.k.a(58136677318656L);
                    zA = a(true);
                    this.f35652q.unlock();
                }
                if (zA) {
                    cc.n nVar2 = ag.g0.f588c;
                    xa.k.a(58261231370240L);
                    return b(linkedHashMap, z10, z11, lVar, z12, false);
                }
            } catch (Throwable th2) {
                this.f35652q.unlock();
                throw th2;
            }
        }
        if (string.length() > 500000) {
            cc.n nVar3 = ag.g0.f588c;
            xa.k.a(58295591108608L);
            new Throwable();
        }
        if (!(lVar != null && ((Boolean) lVar.invoke(string)).booleanValue())) {
            return string;
        }
        cc.n nVar4 = ag.g0.f588c;
        xa.k.a(58329950846976L);
        Thread.sleep(1000L);
        return c(this, linkedHashMap, z10, z11, lVar, false, 48);
    }

    public final void d(LinkedHashMap<String, String> linkedHashMap, boolean z10, boolean z11, boolean z12, pc.l<? super Reader, cc.r> lVar) {
        String str = this.f35638b;
        String[] strArr = xa.k.f36809a;
        String strF = this.j;
        if (strF == null) {
            strF = ah.a.f(58364310585344L, strArr);
        }
        ag.c0 c0VarA = ag.c0.a.a(6, str + strF, null);
        for (Map.Entry<String, String> entry : linkedHashMap.entrySet()) {
            c0VarA.a(entry.getValue(), entry.getKey());
        }
        if (z11) {
            c0VarA.a(ah.a.f(58493159604224L, strArr), ah.a.f(58433030062080L, strArr));
        }
        String string = c0VarA.f570a.toString();
        int i10 = 3;
        HashMap mapE = dc.b0.e(new cc.j(ah.a.f(58518929408000L, strArr), q()), new cc.j(ah.a.f(58536109277184L, strArr), this.f35642f), new cc.j(ah.a.f(58574763982848L, strArr), ah.a.f(58613418688512L, strArr)));
        this.f35647l.c(new hh.u(i10, string, mapE));
        String strF2 = ah.a.f(58630598557696L, strArr);
        og.a0.a aVar = this.f35637a;
        ag.z<String, String> zVar = aVar.f29897m;
        ag.z<String, String> zVar2 = aVar.f29897m;
        String strE = ag.h0.E(zVar.d(ah.a.f(58677843197952L, strArr)));
        o0 o0Var = this.f35648m;
        if (strE == null) {
            o0Var.getClass();
            strE = ah.a.f(93428423589888L, strArr);
        }
        cc.j jVar = new cc.j(strF2, strE);
        String strF3 = ah.a.f(58690728099840L, strArr);
        String strE2 = ag.h0.E(zVar2.d(ah.a.f(58746562674688L, strArr)));
        if (strE2 == null && (strE2 = o0Var.f35698a) == null) {
            strE2 = ah.a.f(94248762343424L, strArr);
        }
        cc.j jVar2 = new cc.j(strF3, a0.a.b("Model: ", strE2, "; Link: WiFi"));
        String strF4 = ah.a.f(58789512347648L, strArr);
        String strE3 = ag.h0.E(zVar2.d(ah.a.f(58823872086016L, strArr)));
        if (strE3 == null) {
            strE3 = a9.a.d(this.f35638b, "c/");
        }
        cc.j jVar3 = new cc.j(strF4, strE3);
        String strF5 = ah.a.f(58841051955200L, strArr);
        ArrayList arrayList = new ArrayList(mapE.size());
        for (Map.Entry entry2 : mapE.entrySet()) {
            arrayList.add(entry2.getKey() + ContainerUtils.KEY_VALUE_DELIMITER + entry2.getValue());
        }
        HashMap mapE2 = dc.b0.e(jVar, jVar2, jVar3, new cc.j(strF5, dc.s.h0(arrayList, ah.a.f(58871116726272L, strArr), null, null, null, 62)), new cc.j(ah.a.f(58884001628160L, strArr), ah.a.f(58914066399232L, strArr)));
        if (z10) {
            mapE2.put(ah.a.f(58931246268416L, strArr), "Bearer " + this.f35649n);
        }
        cc.n nVar = ag.k.f605a;
        for (Map.Entry entry3 : ag.k.j(zVar2.d(ah.a.f(58991375810560L, strArr))).entrySet()) {
            String str2 = (String) entry3.getKey();
            String str3 = (String) entry3.getValue();
            if (ag.h0.E(str3) != null) {
                mapE2.put(str2, str3);
            }
        }
        bg.f.p(string, mapE2, z12, null, new e4(this, i10), new f0(string, linkedHashMap, this, z10, z11, z12, lVar), new ah.b0(lVar, 6), 8);
    }

    public final String e(String str) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(62208306315264L, strArr);
        kotlin.jvm.internal.y yVar = new kotlin.jvm.internal.y();
        yVar.f27029a = 2;
        return c(this, dc.b0.f(new cc.j(ah.a.f(62225486184448L, strArr), ah.a.f(62246961020928L, strArr)), new cc.j(ah.a.f(62264140890112L, strArr), ah.a.f(62294205661184L, strArr)), new cc.j(ah.a.f(62345745268736L, strArr), str)), false, false, new k4(yVar, 11), false, 54);
    }

    public final String f(String str, jh.j jVar) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(62362925137920L, strArr);
        ah.a.f(62380105007104L, strArr);
        kotlin.jvm.internal.y yVar = new kotlin.jvm.internal.y();
        yVar.f27029a = 2;
        cc.j jVar2 = new cc.j(ah.a.f(62397284876288L, strArr), ah.a.f(62418759712768L, strArr));
        cc.j jVar3 = new cc.j(ah.a.f(62435939581952L, strArr), ah.a.f(62466004353024L, strArr));
        cc.j jVar4 = new cc.j(ah.a.f(62517543960576L, strArr), str);
        String strF = ah.a.f(62534723829760L, strArr);
        int i10 = jVar.f25967c.f22877k;
        return c(this, dc.b0.f(jVar2, jVar3, jVar4, new cc.j(strF, i10 > 0 ? String.valueOf(i10) : ah.a.f(62564788600832L, strArr)), new cc.j(ah.a.f(62569083568128L, strArr), ah.a.f(62633508077568L, strArr)), new cc.j(ah.a.f(62637803044864L, strArr), ah.a.f(62685047685120L, strArr)), new cc.j(ah.a.f(62693637619712L, strArr), ah.a.f(62732292325376L, strArr)), new cc.j(ah.a.f(62740882259968L, strArr), ah.a.f(62826781605888L, strArr))), false, false, new nh.k(yVar, 4), false, 54);
    }

    public final List<jh.j> g(String str, jh.j jVar) throws JSONException {
        JSONObject jSONObjectC;
        JSONArray jSONArrayOptJSONArray;
        String[] strArr = xa.k.f36809a;
        ah.a.f(65163243814912L, strArr);
        ah.a.f(65184718651392L, strArr);
        String strE = ag.h0.E(k(str));
        if (strE != null && (jSONObjectC = ag.h0.C(strE)) != null && (jSONArrayOptJSONArray = jSONObjectC.optJSONArray(ah.a.f(65206193487872L, strArr))) != null) {
            if (jSONArrayOptJSONArray.length() <= 0) {
                jSONArrayOptJSONArray = null;
            }
            if (jSONArrayOptJSONArray != null) {
                ArrayList arrayList = new ArrayList();
                int length = jSONArrayOptJSONArray.length();
                for (int i10 = 0; i10 < length; i10++) {
                    JSONObject jSONObject = jSONArrayOptJSONArray.getJSONObject(i10);
                    String strOptString = jSONObject.optString(ah.a.f(65219078389760L, strArr), ah.a.f(65231963291648L, strArr));
                    if (kotlin.jvm.internal.l.a(strOptString, ah.a.f(65240553226240L, strArr))) {
                        strOptString = null;
                    }
                    if (strOptString != null) {
                        String strOptString2 = jSONObject.optString(ah.a.f(65249143160832L, strArr), ah.a.f(65274912964608L, strArr));
                        if (kotlin.jvm.internal.l.a(strOptString2, ah.a.f(65283502899200L, strArr))) {
                            strOptString2 = null;
                        }
                        if (strOptString2 != null) {
                            jh.j jVar2 = new jh.j(jVar, ng.j.f29079d);
                            jVar2.k(strOptString2);
                            jVar2.f25978o = Boolean.valueOf(jSONObject.optInt(ah.a.f(65292092833792L, strArr)) == 1);
                            jVar2.f25975l = v8.d(str, ":", strOptString, ":*");
                            jVar2.f25969e = this.f35637a.f29886a;
                            arrayList.add(jVar2);
                        }
                    }
                }
                return arrayList;
            }
        }
        return dc.u.f21755a;
    }

    public final JSONObject h() {
        LinkedHashMap linkedHashMap;
        String strQ = q();
        Locale locale = Locale.ROOT;
        String upperCase = strQ.toUpperCase(locale);
        String[] strArr = xa.k.f36809a;
        ah.a.f(59936268615680L, strArr);
        String strR0 = this.f35643g;
        if (strR0 == null) {
            String upperCase2 = a4.b.j(upperCase).toUpperCase(locale);
            ah.a.f(60009283059712L, strArr);
            strR0 = xc.o.r0(13, upperCase2);
        }
        sc.d.f32657a.getClass();
        String strJ = a4.b.j(String.valueOf(sc.d.f32658b.r()));
        LinkedHashMap linkedHashMapF = dc.b0.f(new cc.j(ah.a.f(60082297503744L, strArr), ah.a.f(60103772340224L, strArr)), new cc.j(ah.a.f(60120952209408L, strArr), ah.a.f(60151016980480L, strArr)));
        if (this.f35654s) {
            cc.j jVar = new cc.j(ah.a.f(60202556588032L, strArr), ah.a.f(60215441489920L, strArr));
            String strF = ah.a.f(60224031424512L, strArr);
            og.a0.a aVar = this.f35637a;
            ag.z<String, String> zVar = aVar.f29897m;
            ag.z<String, String> zVar2 = aVar.f29897m;
            String strE = ag.h0.E(zVar.d(ah.a.f(60241211293696L, strArr)));
            o0 o0Var = this.f35648m;
            if (strE == null) {
                String str = o0Var.f35698a;
                strE = str != null ? androidx.appcompat.widget.y.e("0.2.18-r14-pub-", xc.n.d0(str, ah.a.f(93939524698112L, strArr))) : ah.a.f(93956704567296L, strArr);
            } else {
                linkedHashMapF = linkedHashMapF;
            }
            String strE2 = ag.h0.E(zVar2.d(ah.a.f(60318520705024L, strArr)));
            if (strE2 == null) {
                o0Var.getClass();
                strE2 = ah.a.f(94038308945920L, strArr);
            }
            String str2 = strR0;
            String strE3 = ag.h0.E(zVar2.d(ah.a.f(60365765345280L, strArr)));
            if (strE3 == null) {
                o0Var.getClass();
                strE3 = ah.a.f(94162862997504L, strArr);
            }
            o0Var.getClass();
            String str3 = o0Var.f35698a;
            String strF2 = ah.a.f(94188632801280L, strArr);
            String strF3 = ah.a.f(94205812670464L, strArr);
            String strF4 = ah.a.f(94222992539648L, strArr);
            StringBuilder sbF = a0.g.f("ImageDescription: ", strE, "; ImageDate: ", strE2, "; PORTAL version: ");
            a0.f.d(sbF, strE3, "; API Version: JS API version: ", strF2, "; STB API version: ");
            cc.j jVar2 = new cc.j(strF, androidx.appcompat.app.q.c(sbF, strF3, "; Player Engine version: ", strF4));
            cc.j jVar3 = new cc.j(ah.a.f(60434484822016L, strArr), ah.a.f(60477434494976L, strArr));
            cc.j jVar4 = new cc.j(ah.a.f(60486024429568L, strArr), str2);
            String strF5 = ah.a.f(60498909331456L, strArr);
            String strE4 = ag.h0.E(zVar2.d(ah.a.f(60537564037120L, strArr)));
            if (strE4 == null) {
                strE4 = str3 != null ? str3 : ah.a.f(94248762343424L, strArr);
            }
            cc.j jVar5 = new cc.j(strF5, strE4);
            String strF6 = ah.a.f(60580513710080L, strArr);
            String strE5 = ag.h0.E(zVar2.d(ah.a.f(60640643252224L, strArr)));
            if (strE5 == null) {
                strE5 = ah.a.f(94278827114496L, strArr);
            }
            cc.j jVar6 = new cc.j(strF6, strE5);
            cc.j jVar7 = new cc.j(ah.a.f(60705067761664L, strArr), ah.a.f(60748017434624L, strArr));
            String strF7 = ah.a.f(60769492271104L, strArr);
            String strF8 = this.f35644h;
            if (strF8 == null) {
                strF8 = ah.a.f(60812441944064L, strArr);
            }
            cc.j jVar8 = new cc.j(strF7, strF8);
            String strF9 = ah.a.f(60816736911360L, strArr);
            String strF10 = this.f35645i;
            if (strF10 == null) {
                strF10 = ah.a.f(60863981551616L, strArr);
            }
            cc.j jVar9 = new cc.j(strF9, strF10);
            String strF11 = ah.a.f(60868276518912L, strArr);
            String strF12 = this.f35646k;
            if (strF12 == null) {
                strF12 = ah.a.f(60911226191872L, strArr);
            }
            cc.j jVar10 = new cc.j(strF11, strF12);
            cc.j jVar11 = new cc.j(ah.a.f(60915521159168L, strArr), ah.a.f(60988535603200L, strArr));
            String strF13 = ah.a.f(60997125537792L, strArr);
            String strE6 = ag.h0.E(zVar2.d(ah.a.f(61044370178048L, strArr)));
            if (strE6 == null) {
                strE6 = ah.a.f(94296006983680L, strArr);
            }
            cc.j jVar12 = new cc.j(strF13, strE6);
            cc.j jVar13 = new cc.j(ah.a.f(61095909785600L, strArr), ah.a.f(61164629262336L, strArr));
            cc.j jVar14 = new cc.j(ah.a.f(61173219196928L, strArr), ah.a.f(61224758804480L, strArr));
            String strF14 = ah.a.f(61241938673664L, strArr);
            String strE7 = ag.h0.E(zVar2.d(ah.a.f(61297773248512L, strArr)));
            if (strE7 == null) {
                strE7 = a4.b.j(upperCase);
            }
            cc.j jVar15 = new cc.j(strF14, strE7);
            String strF15 = ah.a.f(61353607823360L, strArr);
            cc.n nVar = ag.g0.f588c;
            cc.j jVar16 = new cc.j(strF15, String.valueOf((int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000))));
            cc.j jVar17 = new cc.j(ah.a.f(61396557496320L, strArr), ah.a.f(94338956656640L, strArr));
            String strF16 = ah.a.f(61456687038464L, strArr);
            String strE8 = ag.h0.E(zVar2.d(ah.a.f(61491046776832L, strArr)));
            if (strE8 == null) {
                strE8 = str3 != null ? str3 : ah.a.f(94248762343424L, strArr);
            }
            cc.j[] jVarArr = {jVar, jVar2, jVar3, jVar4, jVar5, jVar6, jVar7, jVar8, jVar9, jVar10, jVar11, jVar12, jVar13, jVar14, jVar15, jVar16, jVar17, new cc.j(strF16, androidx.transition.j.g(a0.g.f("{\"mac\":\"", upperCase, "\",\"sn\":\"", str2, "\",\"model\":\""), strE8, "\",\"type\":\"STB\",\"uid\":\"\",\"random\":\"", strJ, "\"}"))};
            linkedHashMap = linkedHashMapF;
            linkedHashMap.putAll(dc.b0.f(jVarArr));
        } else {
            linkedHashMap = linkedHashMapF;
        }
        JSONObject jSONObjectV = ag.h0.v(ag.h0.C(c(this, linkedHashMap, false, false, null, false, 62)), ah.a.f(61533996449792L, strArr));
        return jSONObjectV == null ? new JSONObject() : jSONObjectV;
    }

    public final int i(String str, String str2, String str3) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(64789581660160L, strArr);
        ah.a.f(64828236365824L, strArr);
        ah.a.f(64854006169600L, strArr);
        JSONObject jSONObjectV = ag.h0.v(ag.h0.C(c(this, dc.b0.f(new cc.j(ah.a.f(64875481006080L, strArr), str3), new cc.j(ah.a.f(64896955842560L, strArr), ah.a.f(64927020613632L, strArr)), new cc.j(ah.a.f(65000035057664L, strArr), str), new cc.j(ah.a.f(65038689763328L, strArr), str2), new cc.j(ah.a.f(65064459567104L, strArr), ah.a.f(65073049501696L, strArr))), false, false, null, false, 46)), ah.a.f(65081639436288L, strArr));
        if (jSONObjectV == null) {
            return 0;
        }
        return jSONObjectV.optInt(ah.a.f(65094524338176L, strArr));
    }

    public final String j(String str, String str2, String str3) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(62835371540480L, strArr);
        LinkedHashMap linkedHashMapF = dc.b0.f(new cc.j(ah.a.f(62869731278848L, strArr), ah.a.f(62891206115328L, strArr)), new cc.j(ah.a.f(62908385984512L, strArr), ah.a.f(62938450755584L, strArr)), new cc.j(ah.a.f(63011465199616L, strArr), str));
        if (str2 != null) {
            linkedHashMapF.put(ah.a.f(63050119905280L, strArr), str2);
        }
        if (str3 != null) {
            linkedHashMapF.put(ah.a.f(63093069578240L, strArr), str3);
        }
        return c(this, linkedHashMapF, false, false, null, false, 62);
    }

    public final String k(String str) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(64214056042496L, strArr);
        kotlin.jvm.internal.y yVar = new kotlin.jvm.internal.y();
        yVar.f27029a = 2;
        return c(this, dc.b0.f(new cc.j(ah.a.f(64235530878976L, strArr), str), new cc.j(ah.a.f(64257005715456L, strArr), ah.a.f(64287070486528L, strArr))), false, false, new ch.g(yVar, 9), false, 54);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final ArrayList<jh.j> l(String str) throws JSONException {
        JSONObject jSONObjectC;
        JSONArray jSONArrayOptJSONArray;
        String[] strArr = xa.k.f36809a;
        ah.a.f(65330747539456L, strArr);
        ArrayList<jh.j> arrayList = new ArrayList<>();
        String strE = ag.h0.E(k(str));
        if (strE != null && (jSONObjectC = ag.h0.C(strE)) != null && (jSONArrayOptJSONArray = jSONObjectC.optJSONArray(ah.a.f(65352222375936L, strArr))) != null && jSONArrayOptJSONArray.length() != 0) {
            jh.j jVar = new jh.j(null, ng.j.f29079d);
            jVar.f25980q = 1;
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_recently_added);
            ah.a.f(65369402245120L, strArr);
            jVar.k(string);
            jVar.f25975l = str.concat(":__new__:__new__");
            arrayList.add(jVar);
            int length = jSONArrayOptJSONArray.length();
            for (int i10 = 0; i10 < length; i10++) {
                JSONObject jSONObject = jSONArrayOptJSONArray.getJSONObject(i10);
                String strOptString = jSONObject.optString(ah.a.f(65433826754560L, strArr), ah.a.f(65446711656448L, strArr));
                if (!kotlin.jvm.internal.l.a(strOptString, ah.a.f(65455301591040L, strArr)) || i10 != 0 || jSONArrayOptJSONArray.length() <= 1) {
                    jh.j jVar2 = new jh.j(null, ng.j.f29079d);
                    String strOptString2 = jSONObject.optString(ah.a.f(65463891525632L, strArr), ah.a.f(65489661329408L, strArr));
                    if (kotlin.jvm.internal.l.a(strOptString2, ah.a.f(65498251264000L, strArr))) {
                        jVar2.f25980q = 2;
                        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                        strOptString2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_unsorted);
                        ah.a.f(65511136165888L, strArr);
                    }
                    jVar2.k(strOptString2);
                    jVar2.f25978o = Boolean.valueOf(jSONObject.optInt(ah.a.f(65575560675328L, strArr)) == 1);
                    jVar2.f25975l = str + ":" + strOptString + ":" + jSONObject.optString(ah.a.f(65614215380992L, strArr)) + ":__tl__";
                    arrayList.add(jVar2);
                }
            }
            e2 e2Var = e2.f761a;
            dc.r rVar = new dc.r(arrayList);
            ah.g gVar = new ah.g(5, this, str);
            e2Var.getClass();
            Iterator it = e2.b(rVar, gVar, 8).iterator();
            while (true) {
                ag.y.a aVar = (ag.y.a) it;
                if (!aVar.hasNext()) {
                    break;
                }
                cc.j jVar3 = (cc.j) aVar.next();
                jh.j jVar4 = (jh.j) jVar3.f5588a;
                if (((Boolean) jVar3.f5589b).booleanValue()) {
                    arrayList.remove(jVar4);
                }
            }
        }
        return arrayList;
    }

    public final boolean m(int i10) {
        if (i10 < 4) {
            String[] strArr = xa.k.f36809a;
            cc.j jVar = new cc.j(ah.a.f(59012850647040L, strArr), ah.a.f(59034325483520L, strArr));
            cc.j jVar2 = new cc.j(ah.a.f(59051505352704L, strArr), ah.a.f(59081570123776L, strArr));
            String strF = ah.a.f(59124519796736L, strArr);
            String strF2 = !xc.n.J(this.f35651p) ? null : this.f35649n;
            if (strF2 == null) {
                strF2 = ah.a.f(59150289600512L, strArr);
            }
            String strC = c(this, dc.b0.f(jVar, jVar2, new cc.j(strF, strF2)), false, false, null, false, 60);
            this.f35649n = null;
            if (xc.n.y(strC, ah.a.f(59154584567808L, strArr), false)) {
                JSONObject jSONObjectC = ag.h0.C(strC);
                JSONObject jSONObjectOptJSONObject = jSONObjectC != null ? jSONObjectC.optJSONObject(ah.a.f(59180354371584L, strArr)) : null;
                String strE = ag.h0.E(jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optString(ah.a.f(59193239273472L, strArr)) : null);
                if (strE == null) {
                    strE = ah.a.f(59219009077248L, strArr);
                }
                this.f35649n = strE;
                this.f35653r++;
                return true;
            }
            if (xc.n.y(this.f35638b, ah.a.f(59223304044544L, strArr), false)) {
                bg.f fVar = bg.f.f4679a;
                String strG = bg.f.g(0, xc.l.t(this.f35638b, ah.a.f(59292023521280L, strArr), ah.a.f(59360742998016L, strArr), false));
                cc.n nVar = ag.g0.f588c;
                xa.k.a(59365037965312L);
                this.f35638b = a8.d.m(strG);
                return m(i10 + 1);
            }
        }
        return false;
    }

    public final void p(JSONObject jSONObject) {
        Long lValueOf;
        Date date;
        cc.n nVar = ag.g0.f588c;
        long jCurrentTimeMillis = (System.currentTimeMillis() + ag.g0.f586a) - ag.h0.r(7);
        String[] strArr = xa.k.f36809a;
        Iterator it = dc.b0.g(new cc.j(ah.a.f(61546881351680L, strArr), ah.a.f(61585536057344L, strArr)), new cc.j(ah.a.f(61632780697600L, strArr), ah.a.f(61658550501376L, strArr))).entrySet().iterator();
        while (true) {
            String str = null;
            if (!it.hasNext()) {
                break;
            }
            Map.Entry entry = (Map.Entry) it.next();
            String str2 = (String) entry.getKey();
            String str3 = (String) entry.getValue();
            String strE = ag.h0.E(jSONObject.optString(str2));
            if (strE != null) {
                if (!xc.l.w(strE, ah.a.f(61718680043520L, strArr), false) && strE.length() >= 8) {
                    str = strE;
                }
                if (str != null) {
                    try {
                        if (xc.l.q(str, ah.a.f(61731564945408L, strArr), false)) {
                            String strE0 = xc.n.e0('(', xc.n.j0(' ', str, str), ah.a.f(61761629716480L, strArr));
                            if (strE0.length() > 0 && androidx.lifecycle.s.l(strE0)) {
                                Integer numN = xc.k.n(10, strE0);
                                int iIntValue = numN != null ? numN.intValue() : 0;
                                Calendar calendar = Calendar.getInstance();
                                calendar.add(5, iIntValue);
                                long time = calendar.getTime().getTime();
                                if (time > jCurrentTimeMillis) {
                                    this.f35650o = Integer.valueOf((int) (time / ((long) 1000)));
                                }
                            }
                        }
                        if (!str.equals(ah.a.f(61765924683776L, strArr)) && (date = new SimpleDateFormat(str3, Locale.ROOT).parse(str)) != null) {
                            long time2 = date.getTime();
                            if (time2 > jCurrentTimeMillis) {
                                this.f35650o = Integer.valueOf((int) (time2 / ((long) 1000)));
                            }
                        }
                    } catch (Exception unused) {
                        cc.n nVar2 = ag.g0.f588c;
                        xa.k.a(61787399520256L);
                    }
                }
            }
        }
        Iterator it2 = wc.m.y(ah.a.f(61821759258624L, strArr), ah.a.f(61869003898880L, strArr), ah.a.f(61954903244800L, strArr)).iterator();
        while (it2.hasNext()) {
            String strE2 = ag.h0.E(jSONObject.optString((String) it2.next()));
            if (strE2 != null) {
                if (xc.l.w(strE2, ah.a.f(62040802590720L, strArr), false)) {
                    strE2 = null;
                }
                if (strE2 != null) {
                    SimpleDateFormat simpleDateFormat = j1.f35907k.get();
                    if ("null".equals(strE2)) {
                        lValueOf = null;
                    } else {
                        try {
                            lValueOf = Long.valueOf(simpleDateFormat.parse(strE2).getTime());
                        } catch (ParseException unused2) {
                            cc.n nVar3 = ag.g0.f588c;
                            lValueOf = null;
                        }
                    }
                    if (lValueOf != null) {
                        long jLongValue = lValueOf.longValue();
                        if (jLongValue > jCurrentTimeMillis) {
                            this.f35650o = Integer.valueOf((int) (jLongValue / ((long) 1000)));
                        }
                    }
                }
            }
        }
    }

    public final String q() {
        String str = this.f35641e;
        if (str != null) {
            return str;
        }
        String str2 = this.f35639c;
        if (str2 == null) {
            return (String) this.f35655t.getValue();
        }
        return a4.b.j(str2 + this.f35640d);
    }
}
