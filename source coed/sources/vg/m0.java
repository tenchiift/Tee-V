package vg;

import ah.a3;
import ah.d5;
import ah.e2;
import ah.p1;
import ah.q2;
import ah.r1;
import ah.r4;
import ah.s4;
import ah.u3;
import ah.y1;
import com.applovin.impl.v8;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.et;
import com.huawei.openalliance.ad.ppskit.constant.fr;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;
import kg.f2;
import kg.g3;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import studio.scillarium.ottnavigator.R;
import vh.j1;
import vh.m1;
import wg.a.C0385a;
import wg.a.b;
import wg.a.d;

/* JADX INFO: loaded from: classes4.dex */
public final class m0 extends og.m {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f35682b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final pc.l<og.a0.a, String> f35683c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final pc.q<ng.e, ng.h, String, String> f35684d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f35685e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public cc.n f35686f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f35687g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f35688h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f35689i;
    public jh.j j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public jh.j f35690k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final i0 f35691l;

    public interface a {
        String a(ng.e eVar, ng.h hVar, int i10);
    }

    public final class b implements a {
        public b() {
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // vg.m0.a
        public final String a(ng.e eVar, ng.h hVar, int i10) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(83292300771328L, strArr);
            ah.a.f(83326660509696L, strArr);
            final long jQ = ((long) hVar.f29066c) + ((long) (hVar.q() / 2));
            for (String str : dc.s.V(Arrays.asList(j1.b(hVar.u()), j1.b(hVar.u() - ag.h0.s(12)), j1.b(ag.h0.s(12) + hVar.u())))) {
                final kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
                final m0 m0Var = m0.this;
                g0 g0Var = (g0) m0Var.f35686f.getValue();
                cc.j jVar = new cc.j(ah.a.f(83348135346176L, strArr), ah.a.f(83369610182656L, strArr));
                cc.j jVar2 = new cc.j(ah.a.f(83386790051840L, strArr), ah.a.f(83416854822912L, strArr));
                String strF = ah.a.f(83511344103424L, strArr);
                String str2 = eVar.f29044b;
                if (str2 == null) {
                    str2 = eVar.f29043a;
                }
                g0.n(g0Var, dc.b0.f(jVar, jVar2, new cc.j(strF, str2), new cc.j(ah.a.f(83537113907200L, strArr), str)), new u3(a0Var, 14), new pc.l() { // from class: vg.n0
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // pc.l
                    public final Object invoke(Object obj) throws JSONException {
                        long j;
                        String strOptString;
                        JSONObject jSONObject;
                        JSONArray jSONArray = (JSONArray) obj;
                        String[] strArr2 = xa.k.f36809a;
                        ah.a.f(83558588743680L, strArr2);
                        int i11 = 0;
                        for (int length = jSONArray.length(); i11 < length; length = length) {
                            JSONObject jSONObject2 = jSONArray.getJSONObject(i11);
                            String strE = ag.h0.E(jSONObject2.optString(ah.a.f(83575768612864L, strArr2)));
                            jSONObject2.toString();
                            long j10 = 0;
                            if (strE == null) {
                                j = 0;
                            } else {
                                try {
                                    j = Long.parseLong(strE);
                                } catch (NumberFormatException unused) {
                                    j = 0;
                                }
                            }
                            String strE2 = ag.h0.E(jSONObject2.optString(ah.a.f(83644488089600L, strArr2)));
                            jSONObject2.toString();
                            if (strE2 != null) {
                                try {
                                    j10 = Long.parseLong(strE2);
                                } catch (NumberFormatException unused2) {
                                }
                            }
                            long j11 = jQ;
                            if (j <= j11 && j11 <= j10 && (strOptString = jSONObject2.optString(ah.a.f(83708912599040L, strArr2))) != null) {
                                g0 g0Var2 = (g0) m0Var.f35686f.getValue();
                                g0Var2.getClass();
                                ah.a.f(63423782060032L, strArr2);
                                kotlin.jvm.internal.y yVar = new kotlin.jvm.internal.y();
                                yVar.f27029a = 2;
                                String strC = g0.c(g0Var2, dc.b0.f(new cc.j(ah.a.f(63449551863808L, strArr2), ah.a.f(63471026700288L, strArr2)), new cc.j(ah.a.f(63518271340544L, strArr2), ah.a.f(63548336111616L, strArr2)), new cc.j(ah.a.f(63599875719168L, strArr2), a0.a.b("auto /media/", strOptString, ".mpg")), new cc.j(ah.a.f(63617055588352L, strArr2), ah.a.f(63647120359424L, strArr2)), new cc.j(ah.a.f(63651415326720L, strArr2), ah.a.f(63715839836160L, strArr2)), new cc.j(ah.a.f(63720134803456L, strArr2), ah.a.f(63767379443712L, strArr2)), new cc.j(ah.a.f(63775969378304L, strArr2), ah.a.f(63814624083968L, strArr2)), new cc.j(ah.a.f(63823214018560L, strArr2), ah.a.f(63909113364480L, strArr2))), false, false, new mg.c(yVar, 3), false, 54);
                                String strF2 = ah.a.f(73783243177984L, strArr2);
                                String strE3 = ag.h0.E(strC);
                                if (strE3 == null) {
                                    strE3 = ah.a.f(73379516252160L, strArr2);
                                }
                                Object objOpt = new JSONObject(strE3).opt(strF2);
                                if (objOpt == null) {
                                    jSONObject = new JSONObject();
                                } else if (objOpt instanceof JSONObject) {
                                    jSONObject = (JSONObject) objOpt;
                                } else {
                                    cc.n nVar = ag.g0.f588c;
                                    xa.k.a(73392401154048L);
                                    jSONObject = new JSONObject();
                                }
                                String strOptString2 = jSONObject.optString(ah.a.f(83721797500928L, strArr2));
                                if (strOptString2 != null) {
                                    boolean z10 = xc.n.z(strOptString2, ' ');
                                    T tC0 = strOptString2;
                                    if (z10) {
                                        tC0 = xc.n.c0(' ', strOptString2, strOptString2);
                                    }
                                    a0Var.f27018a = tC0;
                                    break;
                                }
                            }
                            i11++;
                            jSONArray = jSONArray;
                        }
                        return cc.r.f5602a;
                    }
                }, 206);
                T t10 = a0Var.f27018a;
                if (t10 != 0) {
                    m0Var.f35688h = false;
                    return (String) t10;
                }
            }
            return null;
        }
    }

    public final class c implements a {
        public c() {
        }

        @Override // vg.m0.a
        public final String a(ng.e eVar, ng.h hVar, int i10) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(39311835660288L, strArr);
            ah.a.f(39346195398656L, strArr);
            m0 m0Var = m0.this;
            String strF = m0Var.f(eVar);
            if (strF == null) {
                return null;
            }
            long j = ((long) hVar.f29066c) + ((long) i10);
            int iQ = hVar.q() - i10;
            if (xc.n.y(strF, ah.a.f(39367670235136L, strArr), false)) {
                m0Var.f35688h = true;
                return xc.l.t(strF, ah.a.f(39397735006208L, strArr), "/index-" + j + aw.ky + iQ, false);
            }
            if (xc.n.y(strF, ah.a.f(39427799777280L, strArr), false)) {
                m0Var.f35688h = true;
                return xc.l.t(strF, ah.a.f(39457864548352L, strArr), "/index-" + j + aw.ky + iQ, false);
            }
            if (!xc.n.y(strF, ah.a.f(39487929319424L, strArr), false)) {
                return null;
            }
            m0Var.f35688h = true;
            return xc.l.t(strF, ah.a.f(39513699123200L, strArr), "/index-" + j + aw.ky + iQ, false);
        }
    }

    public static final class d {
        public static List a() {
            String[] strArr = xa.k.f36809a;
            int i10 = 17;
            return Arrays.asList(new og.o(ah.a.f(44074954391552L, strArr), new gh.j(15)), new og.o(ah.a.f(44100724195328L, strArr), new ah.w(20)), new og.o(ah.a.f(44113609097216L, strArr), new ag.d0(16)), new og.o(ah.a.f(44143673868288L, strArr), new ag.e0(18)), new og.o(ah.a.f(44186623541248L, strArr), new ah.z(i10)), new og.o(ah.a.f(44238163148800L, strArr), new q2(16)), new og.o(ah.a.f(44293997723648L, strArr), new ag.d(20)), new og.o(ah.a.f(44311177592832L, strArr), new ah.l(17)), new og.o(ah.a.f(44388487004160L, strArr), new ah.m0(20)), new og.o(ah.a.f(44435731644416L, strArr), new ah.q0(20)), new og.o(ah.a.f(44500156153856L, strArr), new a3(18)), new og.o(ah.a.f(44568875630592L, strArr), new ah.s(i10)), new og.o(ah.a.f(44590350467072L, strArr), new r1(18)), new og.o(ah.a.f(44603235368960L, strArr), new fh.e(14)));
        }
    }

    /* JADX WARN: Type inference failed for: r3v3, types: [vg.i0] */
    public m0(String str, f2 f2Var, og.s sVar, int i10) {
        str = (i10 & 1) != 0 ? null : str;
        f2Var = (i10 & 2) != 0 ? null : f2Var;
        sVar = (i10 & 4) != 0 ? null : sVar;
        boolean z10 = (i10 & 16) != 0;
        this.f35682b = str;
        this.f35683c = f2Var;
        this.f35684d = sVar;
        this.f35685e = z10;
        this.f35686f = new cc.n(new p1(this, 17));
        this.f35688h = true;
        this.f35691l = new pc.r() { // from class: vg.i0
            @Override // pc.r
            public final Object a(Object obj, Object obj2, Object obj3, Object obj4) {
                final int iIntValue = ((Integer) obj).intValue();
                final AtomicInteger atomicInteger = (AtomicInteger) obj2;
                String str2 = (String) obj3;
                final int iIntValue2 = ((Integer) obj4).intValue();
                String[] strArr = xa.k.f36809a;
                ah.a.f(77635828842496L, strArr);
                ah.a.f(77687368450048L, strArr);
                final ArrayList arrayList = new ArrayList();
                for (final String str3 : Arrays.asList(ah.a.f(77695958384640L, strArr), ah.a.f(77713138253824L, strArr))) {
                    if (arrayList.size() >= iIntValue2) {
                        break;
                    }
                    final m0 m0Var = this.f35663a;
                    String str4 = str2;
                    arrayList = arrayList;
                    g0.o((g0) m0Var.f35686f.getValue(), dc.b0.f(new cc.j(ah.a.f(77743203024896L, strArr), str3), new cc.j(ah.a.f(77764677861376L, strArr), ah.a.f(77794742632448L, strArr)), new cc.j(ah.a.f(77867757076480L, strArr), str2), new cc.j(ah.a.f(77897821847552L, strArr), ah.a.f(77936476553216L, strArr)), new cc.j(ah.a.f(77945066487808L, strArr), ah.a.f(77970836291584L, strArr)), new cc.j(ah.a.f(77979426226176L, strArr), ah.a.f(78009490997248L, strArr)), new cc.j(ah.a.f(78030965833728L, strArr), ah.a.f(78048145702912L, strArr)), new cc.j(ah.a.f(78056735637504L, strArr), ah.a.f(78069620539392L, strArr)), new cc.j(ah.a.f(78078210473984L, strArr), ah.a.f(78121160146944L, strArr))), new pc.l() { // from class: vg.j0
                        @Override // pc.l
                        public final Object invoke(Object obj5) throws JSONException {
                            JSONArray jSONArray = (JSONArray) obj5;
                            ah.a.f(77627238907904L, xa.k.f36809a);
                            ArrayList<jh.j> arrayList2 = arrayList;
                            if (arrayList2.size() >= iIntValue2) {
                                return Boolean.FALSE;
                            }
                            m0Var.Q(jSONArray, null, arrayList2, null, true, str3);
                            return Boolean.valueOf(iIntValue == atomicInteger.get());
                        }
                    }, (iIntValue2 / 14) + 1, false, 20);
                    str2 = str4;
                }
                return arrayList;
            }
        };
    }

    public static String S(String str) {
        if (kotlin.jvm.internal.l.a(str, ah.a.f(72718091288576L, xa.k.f36809a))) {
            return null;
        }
        return str;
    }

    @Override // og.m
    public final String C(ng.e eVar) {
        String strA;
        if (eVar == null || (strA = eVar.a("st_tech")) == null) {
            return null;
        }
        return strA;
    }

    @Override // og.m
    public final List<ng.e> F() throws JSONException, InterruptedException {
        char c10;
        cc.j jVar;
        JSONArray jSONArrayOptJSONArray;
        og.i iVar;
        String str = ((g0) this.f35686f.getValue()).f35649n;
        dc.u uVar = dc.u.f21755a;
        if (str == null && !((g0) this.f35686f.getValue()).a(false)) {
            this.f35689i = androidx.appcompat.widget.y.e("no auth: ", ((g0) this.f35686f.getValue()).f35651p);
            return uVar;
        }
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        g0 g0Var = (g0) this.f35686f.getValue();
        g0Var.getClass();
        String[] strArr = xa.k.f36809a;
        String strC = g0.c(g0Var, dc.b0.f(new cc.j(ah.a.f(63917703299072L, strArr), ah.a.f(63939178135552L, strArr)), new cc.j(ah.a.f(63956358004736L, strArr), ah.a.f(63986422775808L, strArr))), false, false, null, false, 62);
        if (xc.n.z(strC, '{')) {
            JSONObject jSONObjectC = ag.h0.C(strC);
            if (jSONObjectC == null || (jSONArrayOptJSONArray = jSONObjectC.optJSONArray(ah.a.f(72468983185408L, strArr))) == null) {
                c10 = 0;
                jVar = null;
            } else {
                int length = jSONArrayOptJSONArray.length();
                int i10 = 0;
                while (i10 < length) {
                    JSONObject jSONObject = jSONArrayOptJSONArray.getJSONObject(i10);
                    String strOptString = jSONObject.optString(ah.a.f(72481868087296L, strArr));
                    String strOptString2 = jSONObject.optString(ah.a.f(72494752989184L, strArr));
                    int i11 = length;
                    String strOptString3 = jSONObject.optString(ah.a.f(72520522792960L, strArr));
                    int i12 = i10;
                    if (!kotlin.jvm.internal.l.a(strOptString, ah.a.f(72559177498624L, strArr)) || jSONArrayOptJSONArray.length() <= 1) {
                        ng.c cVar = new ng.c(og.i.Generic, strOptString, strOptString2);
                        cVar.f29022f = i12 + 1;
                        if (kotlin.jvm.internal.l.a(strOptString3, ah.a.f(72567767433216L, strArr))) {
                            arrayList2.add(cVar);
                            iVar = og.i.Adult;
                        } else {
                            ng.d.a aVar = ng.d.f29025f;
                            ng.d dVar = ng.d.GENERIC;
                            aVar.getClass();
                            iVar = ng.d.a.a(strOptString2, dVar).f29038a;
                        }
                        cVar.f29017a = iVar;
                        arrayList.add(cVar);
                    }
                    i10 = i12 + 1;
                    length = i11;
                }
                c10 = 0;
                jVar = new cc.j(arrayList, arrayList2);
            }
        } else {
            jVar = null;
            c10 = 0;
        }
        if (jVar != null) {
            List list = (List) jVar.f5588a;
            if (!list.isEmpty()) {
                List list2 = (List) jVar.f5589b;
                ArrayList arrayList3 = new ArrayList();
                ArrayList arrayList4 = new ArrayList();
                ArrayList arrayList5 = new ArrayList();
                com.applovin.impl.mediation.x xVar = new com.applovin.impl.mediation.x(this, list, arrayList3, 3);
                y1 y1Var = new y1(list2, this, list, arrayList4, 1);
                int i13 = 6;
                com.applovin.adview.a aVar2 = g3.F1.l(true) ? new com.applovin.adview.a(6, this, arrayList5) : null;
                Runnable[] runnableArr = new Runnable[3];
                runnableArr[c10] = xVar;
                runnableArr[1] = y1Var;
                runnableArr[2] = aVar2;
                dc.r rVar = new dc.r(dc.k.v(runnableArr));
                e2 e2Var = e2.f761a;
                oh.r1 r1Var = new oh.r1(i13);
                e2Var.getClass();
                e2.b(rVar, r1Var, 4);
                arrayList3.addAll(arrayList4);
                arrayList3.addAll(arrayList5);
                if (arrayList3.isEmpty()) {
                    cc.n nVar = ag.g0.f588c;
                    xa.k.a(69668664508416L);
                    kotlin.jvm.internal.w wVar = new kotlin.jvm.internal.w();
                    for (String str2 : Arrays.asList(ah.a.f(69737383985152L, strArr), ah.a.f(69754563854336L, strArr))) {
                        if (!wVar.f27027a) {
                            g0.n((g0) this.f35686f.getValue(), dc.b0.f(new cc.j(ah.a.f(69784628625408L, strArr), str2), new cc.j(ah.a.f(69806103461888L, strArr), ah.a.f(69836168232960L, strArr)), new cc.j(ah.a.f(69909182676992L, strArr), ah.a.f(69947837382656L, strArr)), new cc.j(ah.a.f(69956427317248L, strArr), ah.a.f(69986492088320L, strArr)), new cc.j(ah.a.f(70012261892096L, strArr), ah.a.f(70038031695872L, strArr))), null, new s4(wVar, 9), 216);
                        }
                    }
                    if (wVar.f27027a) {
                        cc.n nVar2 = ag.g0.f588c;
                        xa.k.a(69703024246784L);
                        ng.e eVar = new ng.e();
                        og.a0.a aVar3 = this.f30064a;
                        if (aVar3 == null) {
                            aVar3 = null;
                        }
                        String str3 = aVar3.f29889d;
                        String string = studio.scillarium.ottnavigator.b.f33463h.get("vod");
                        if (string == null) {
                            string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_media_library);
                            if (string.length() > 0) {
                                StringBuilder sb2 = new StringBuilder();
                                char cCharAt = string.charAt(0);
                                string = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
                            }
                        }
                        String strD = v8.d(str3, " (", string, ")");
                        eVar.w("_" + eVar.f29054m + "_vod", strD);
                        eVar.f29045c = strD;
                        eVar.f29048f = og.m.D(dc.v.f21756a, new HashMap());
                        arrayList3.add(eVar);
                    }
                }
                this.f35689i = null;
                return arrayList3;
            }
        }
        g0 g0Var2 = (g0) this.f35686f.getValue();
        g0Var2.f35647l.a();
        g0Var2.f35649n = null;
        g0Var2.f35650o = null;
        g0Var2.f35651p = ah.a.f(58042188038144L, strArr);
        if (((g0) this.f35686f.getValue()).f35654s) {
            cc.n nVar3 = ag.g0.f588c;
            xa.k.a(69634304770048L);
            ((g0) this.f35686f.getValue()).f35654s = false;
            if (((g0) this.f35686f.getValue()).a(false)) {
                return F();
            }
        } else {
            ((g0) this.f35686f.getValue()).f35654s = true;
        }
        this.f35689i = androidx.appcompat.widget.y.e("no categories: ", ((g0) this.f35686f.getValue()).f35651p);
        return uVar;
    }

    /* JADX WARN: Code duplicated, block: B:101:0x0511  */
    /* JADX WARN: Code duplicated, block: B:103:0x0529  */
    /* JADX WARN: Code duplicated, block: B:104:0x0533  */
    /* JADX WARN: Code duplicated, block: B:107:0x0570  */
    /* JADX WARN: Code duplicated, block: B:109:0x0573  */
    /* JADX WARN: Code duplicated, block: B:112:0x0598  */
    /* JADX WARN: Code duplicated, block: B:113:0x059b  */
    /* JADX WARN: Code duplicated, block: B:78:0x0391  */
    /* JADX WARN: Code duplicated, block: B:91:0x043d  */
    /* JADX WARN: Code duplicated, block: B:93:0x0458  */
    /* JADX WARN: Code duplicated, block: B:96:0x049d  */
    /* JADX WARN: Code duplicated, block: B:99:0x0502  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // og.m
    public final List<jh.j> G(final jh.j jVar, d5.a aVar) throws JSONException {
        String str;
        String str2;
        String strF;
        LinkedHashMap linkedHashMapF;
        String strF2;
        int i10;
        boolean z10;
        String strF3;
        JSONObject jSONObjectC;
        JSONArray jSONArrayOptJSONArray;
        String[] strArr = xa.k.f36809a;
        ah.a.f(73796128079872L, strArr);
        int i11 = 0;
        final q0 q0Var = null;
        if (jVar == null) {
            this.j = null;
            this.f35690k = null;
            ArrayList arrayList = new ArrayList();
            ArrayList<jh.j> arrayListL = ((g0) this.f35686f.getValue()).l(ah.a.f(73813307949056L, strArr));
            if (arrayListL.isEmpty()) {
                arrayListL = null;
            }
            if (arrayListL != null) {
                jh.j jVar2 = new jh.j(null, ng.j.f29081f);
                String string = studio.scillarium.ottnavigator.b.f33463h.get("vod-video");
                if (string == null) {
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_movies);
                    if (string.length() > 0) {
                        StringBuilder sb2 = new StringBuilder();
                        char cCharAt = string.charAt(0);
                        string = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
                    }
                }
                jVar2.k(string);
                jVar2.f25971g = 559;
                jVar2.b("_bt", ah.a.f(73830487818240L, strArr));
                jVar2.f25968d.addAll(arrayListL);
                int size = arrayListL.size();
                int i12 = 0;
                while (i12 < size) {
                    jh.j jVar3 = arrayListL.get(i12);
                    i12++;
                    jVar3.f25965a = jVar2;
                }
                arrayList.add(jVar2);
            }
            ArrayList<jh.j> arrayListL2 = ((g0) this.f35686f.getValue()).l(ah.a.f(73869142523904L, strArr));
            if (arrayListL2.isEmpty()) {
                arrayListL2 = null;
            }
            if (arrayListL2 != null) {
                jh.j jVar4 = new jh.j(null, ng.j.f29081f);
                String string2 = studio.scillarium.ottnavigator.b.f33463h.get("vod-series");
                if (string2 == null) {
                    string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_series);
                    if (string2.length() > 0) {
                        StringBuilder sb3 = new StringBuilder();
                        char cCharAt2 = string2.charAt(0);
                        string2 = a0.g.e(sb3, Character.isLowerCase(cCharAt2) ? a4.c.q(cCharAt2, Locale.getDefault()) : String.valueOf(cCharAt2), string2, 1);
                    }
                }
                jVar4.k(string2);
                jVar4.f25971g = 817;
                jVar4.b("_bt", ah.a.f(73899207294976L, strArr));
                jVar4.f25968d.addAll(arrayListL2);
                int size2 = arrayListL2.size();
                while (i11 < size2) {
                    jh.j jVar5 = arrayListL2.get(i11);
                    i11++;
                    jVar5.f25965a = jVar4;
                }
                arrayList.add(jVar4);
            }
            return arrayList;
        }
        ng.j jVar6 = jVar.f25966b;
        ng.j jVar7 = ng.j.f29079d;
        if (jVar6 == jVar7) {
            ((g0) this.f35686f.getValue()).getClass();
            ah.a.f(65657165053952L, strArr);
            String str3 = jVar.f25975l;
            if (str3 != null ? xc.l.q(str3, ah.a.f(65674344923136L, strArr), false) : false) {
                g0 g0Var = (g0) this.f35686f.getValue();
                g0Var.getClass();
                ah.a.f(65704409694208L, strArr);
                ah.a.f(65725884530688L, strArr);
                ArrayList arrayList2 = new ArrayList();
                String str4 = jVar.f25975l;
                if (str4 != null) {
                    List listW = xc.n.W(str4, new char[]{':'}, 6);
                    String str5 = (String) listW.get(0);
                    String str6 = (String) listW.get(1);
                    String str7 = (String) listW.get(2);
                    ah.a.f(63140314218496L, strArr);
                    ah.a.f(63166084022272L, strArr);
                    kotlin.jvm.internal.y yVar = new kotlin.jvm.internal.y();
                    yVar.f27029a = 2;
                    String strE = ag.h0.E(g0.c(g0Var, dc.b0.f(new cc.j(ah.a.f(63187558858752L, strArr), str5), new cc.j(ah.a.f(63209033695232L, strArr), ah.a.f(63239098466304L, strArr)), new cc.j(ah.a.f(63363652517888L, strArr), str7)), false, false, new r4(yVar, 8), false, 54));
                    if (strE != null && (jSONObjectC = ag.h0.C(strE)) != null && (jSONArrayOptJSONArray = jSONObjectC.optJSONArray(ah.a.f(65743064399872L, strArr))) != null) {
                        ArrayList arrayList3 = new ArrayList();
                        int length = jSONArrayOptJSONArray.length();
                        for (int i13 = 0; i13 < length; i13++) {
                            JSONObject jSONObject = jSONArrayOptJSONArray.getJSONObject(i13);
                            String strOptString = jSONObject.optString(ah.a.f(65755949301760L, strArr), ah.a.f(65768834203648L, strArr));
                            if (!kotlin.jvm.internal.l.a(strOptString, ah.a.f(65777424138240L, strArr))) {
                                String strE2 = ag.h0.E(jSONObject.optString(ah.a.f(65786014072832L, strArr)));
                                if (strE2 == null) {
                                    strE2 = ah.a.f(65811783876608L, strArr);
                                }
                                androidx.appcompat.view.menu.r.i(strOptString, strE2, arrayList3);
                            }
                        }
                        ArrayList arrayList4 = new ArrayList();
                        e2 e2Var = e2.f761a;
                        dc.r rVar = new dc.r(arrayList3);
                        jh.x xVar = new jh.x(g0Var, str6, str5, 1);
                        e2Var.getClass();
                        Iterator it = e2.b(rVar, xVar, 8).iterator();
                        while (true) {
                            ag.y.a aVar2 = (ag.y.a) it;
                            if (!aVar2.hasNext()) {
                                ng.j jVar8 = ng.j.f29079d;
                                jh.j jVar9 = new jh.j(jVar, jVar8);
                                jVar9.f25980q = 1;
                                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_recently_added);
                                ah.a.f(65901978189824L, strArr);
                                jVar9.k(string3);
                                jVar9.f25975l = str5 + ":" + str6 + ":__new__";
                                arrayList2.add(jVar9);
                                jh.j jVar10 = new jh.j(jVar, jVar8);
                                jVar10.f25980q = 2;
                                String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_unsorted);
                                ah.a.f(65970697666560L, strArr);
                                jVar10.k(string4);
                                jVar10.f25975l = str5 + ":" + str6 + ":*";
                                arrayList2.add(jVar10);
                                arrayList2.addAll(arrayList4);
                                return arrayList2;
                            }
                            cc.j jVar11 = (cc.j) aVar2.next();
                            String str8 = (String) jVar11.f5588a;
                            String str9 = (String) jVar11.f5589b;
                            jh.j jVar12 = new jh.j(jVar, ng.j.f29079d);
                            if (kotlin.jvm.internal.l.a(str9, ah.a.f(65820373811200L, strArr))) {
                                jVar12.f25980q = 2;
                                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                                String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_unsorted);
                                ah.a.f(65833258713088L, strArr);
                                jVar12.k(string5);
                            } else {
                                jVar12.k(str9);
                            }
                            jVar12.f25975l = androidx.appcompat.app.s.f(str5, ":", str6, ":", str8);
                            arrayList4.add(jVar12);
                        }
                    }
                }
            } else if (jVar.f25966b == jVar7 && jVar.f25975l != null) {
                final ArrayList arrayList5 = new ArrayList();
                str = jVar.f25976m;
                if (str != null && xc.n.Z(str, '{')) {
                    JSONObject jSONObject2 = new JSONObject(str);
                    q0Var = new q0(jSONObject2.optString("id"), ag.h0.E(jSONObject2.optString("m")), ag.h0.E(jSONObject2.optString("sn")), ag.h0.E(jSONObject2.optString("ep")));
                }
                String str10 = jVar.f25975l;
                ah.a.f(73950746902528L, strArr);
                List listW2 = xc.n.W(str10, new char[]{':'}, 6);
                String str11 = (String) listW2.get(0);
                str2 = (String) listW2.get(1);
                strF = (String) listW2.get(2);
                linkedHashMapF = dc.b0.f(new cc.j(ah.a.f(74169790234624L, strArr), str11), new cc.j(ah.a.f(74191265071104L, strArr), ah.a.f(74221329842176L, strArr)));
                if (q0Var != null) {
                    if (kotlin.jvm.internal.l.a(strF, ah.a.f(74702366179328L, strArr))) {
                        String strF4 = ah.a.f(74736725917696L, strArr);
                        if (kotlin.jvm.internal.l.a(str2, ah.a.f(74775380623360L, strArr))) {
                            strF2 = ah.a.f(74809740361728L, strArr);
                        } else {
                            strF2 = str2;
                        }
                        linkedHashMapF.put(strF4, strF2);
                        linkedHashMapF.put(ah.a.f(74818330296320L, strArr), ah.a.f(74848395067392L, strArr));
                        linkedHashMapF.put(ah.a.f(74874164871168L, strArr), ah.a.f(74899934674944L, strArr));
                        i10 = kotlin.jvm.internal.l.a(str2, ah.a.f(74908524609536L, strArr)) ? 5 : 3;
                    } else {
                        linkedHashMapF.put(ah.a.f(74942884347904L, strArr), str2);
                        linkedHashMapF.put(ah.a.f(74981539053568L, strArr), strF);
                    }
                    g0 g0Var2 = (g0) this.f35686f.getValue();
                    if (q0Var != null) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                    g0.o(g0Var2, linkedHashMapF, new pc.l() { // from class: vg.l0
                        @Override // pc.l
                        public final Object invoke(Object obj) throws JSONException {
                            ah.a.f(78129750081536L, xa.k.f36809a);
                            this.f35675a.Q((JSONArray) obj, jVar, arrayList5, q0Var, false, null);
                            return Boolean.TRUE;
                        }
                    }, i10, z10, 4);
                    return arrayList5;
                }
                linkedHashMapF.put(ah.a.f(74294344286208L, strArr), q0Var.f35704b);
                String strF5 = ah.a.f(74332998991872L, strArr);
                strF3 = q0Var.f35705c;
                if (strF3 == null) {
                    strF3 = ah.a.f(74375948664832L, strArr);
                }
                linkedHashMapF.put(strF5, strF3);
                linkedHashMapF.put(ah.a.f(74384538599424L, strArr), ah.a.f(74431783239680L, strArr));
                linkedHashMapF.put(ah.a.f(74440373174272L, strArr), str2);
                String strF6 = ah.a.f(74479027879936L, strArr);
                if (kotlin.jvm.internal.l.a(strF, ah.a.f(74504797683712L, strArr))) {
                    strF = ah.a.f(74539157422080L, strArr);
                }
                linkedHashMapF.put(strF6, strF);
                linkedHashMapF.put(ah.a.f(74547747356672L, strArr), ah.a.f(74564927225856L, strArr));
                linkedHashMapF.put(ah.a.f(74573517160448L, strArr), ah.a.f(74603581931520L, strArr));
                linkedHashMapF.put(ah.a.f(74629351735296L, strArr), ah.a.f(74672301408256L, strArr));
                linkedHashMapF.put(ah.a.f(74680891342848L, strArr), ah.a.f(74693776244736L, strArr));
                i10 = NetworkUtil.UNAVAILABLE;
                g0 g0Var3 = (g0) this.f35686f.getValue();
                if (q0Var != null) {
                    z10 = true;
                } else {
                    z10 = false;
                }
                g0.o(g0Var3, linkedHashMapF, new pc.l() { // from class: vg.l0
                    @Override // pc.l
                    public final Object invoke(Object obj) throws JSONException {
                        ah.a.f(78129750081536L, xa.k.f36809a);
                        this.f35675a.Q((JSONArray) obj, jVar, arrayList5, q0Var, false, null);
                        return Boolean.TRUE;
                    }
                }, i10, z10, 4);
                return arrayList5;
            }
        } else if (jVar.f25966b == jVar7) {
            final ArrayList arrayList6 = new ArrayList();
            str = jVar.f25976m;
            if (str != null) {
                JSONObject jSONObject3 = new JSONObject(str);
                q0Var = new q0(jSONObject3.optString("id"), ag.h0.E(jSONObject3.optString("m")), ag.h0.E(jSONObject3.optString("sn")), ag.h0.E(jSONObject3.optString("ep")));
            }
            String str12 = jVar.f25975l;
            ah.a.f(73950746902528L, strArr);
            List listW3 = xc.n.W(str12, new char[]{':'}, 6);
            String str13 = (String) listW3.get(0);
            str2 = (String) listW3.get(1);
            strF = (String) listW3.get(2);
            linkedHashMapF = dc.b0.f(new cc.j(ah.a.f(74169790234624L, strArr), str13), new cc.j(ah.a.f(74191265071104L, strArr), ah.a.f(74221329842176L, strArr)));
            if (q0Var != null) {
                if (kotlin.jvm.internal.l.a(strF, ah.a.f(74702366179328L, strArr))) {
                    String strF7 = ah.a.f(74736725917696L, strArr);
                    if (kotlin.jvm.internal.l.a(str2, ah.a.f(74775380623360L, strArr))) {
                        strF2 = ah.a.f(74809740361728L, strArr);
                    } else {
                        strF2 = str2;
                    }
                    linkedHashMapF.put(strF7, strF2);
                    linkedHashMapF.put(ah.a.f(74818330296320L, strArr), ah.a.f(74848395067392L, strArr));
                    linkedHashMapF.put(ah.a.f(74874164871168L, strArr), ah.a.f(74899934674944L, strArr));
                    i10 = kotlin.jvm.internal.l.a(str2, ah.a.f(74908524609536L, strArr)) ? 5 : 3;
                } else {
                    linkedHashMapF.put(ah.a.f(74942884347904L, strArr), str2);
                    linkedHashMapF.put(ah.a.f(74981539053568L, strArr), strF);
                }
                g0 g0Var4 = (g0) this.f35686f.getValue();
                if (q0Var != null) {
                    z10 = true;
                } else {
                    z10 = false;
                }
                g0.o(g0Var4, linkedHashMapF, new pc.l() { // from class: vg.l0
                    @Override // pc.l
                    public final Object invoke(Object obj) throws JSONException {
                        ah.a.f(78129750081536L, xa.k.f36809a);
                        this.f35675a.Q((JSONArray) obj, jVar, arrayList6, q0Var, false, null);
                        return Boolean.TRUE;
                    }
                }, i10, z10, 4);
                return arrayList6;
            }
            linkedHashMapF.put(ah.a.f(74294344286208L, strArr), q0Var.f35704b);
            String strF8 = ah.a.f(74332998991872L, strArr);
            strF3 = q0Var.f35705c;
            if (strF3 == null) {
                strF3 = ah.a.f(74375948664832L, strArr);
            }
            linkedHashMapF.put(strF8, strF3);
            linkedHashMapF.put(ah.a.f(74384538599424L, strArr), ah.a.f(74431783239680L, strArr));
            linkedHashMapF.put(ah.a.f(74440373174272L, strArr), str2);
            String strF9 = ah.a.f(74479027879936L, strArr);
            if (kotlin.jvm.internal.l.a(strF, ah.a.f(74504797683712L, strArr))) {
                strF = ah.a.f(74539157422080L, strArr);
            }
            linkedHashMapF.put(strF9, strF);
            linkedHashMapF.put(ah.a.f(74547747356672L, strArr), ah.a.f(74564927225856L, strArr));
            linkedHashMapF.put(ah.a.f(74573517160448L, strArr), ah.a.f(74603581931520L, strArr));
            linkedHashMapF.put(ah.a.f(74629351735296L, strArr), ah.a.f(74672301408256L, strArr));
            linkedHashMapF.put(ah.a.f(74680891342848L, strArr), ah.a.f(74693776244736L, strArr));
            i10 = NetworkUtil.UNAVAILABLE;
            g0 g0Var5 = (g0) this.f35686f.getValue();
            if (q0Var != null) {
                z10 = true;
            } else {
                z10 = false;
            }
            g0.o(g0Var5, linkedHashMapF, new pc.l() { // from class: vg.l0
                @Override // pc.l
                public final Object invoke(Object obj) throws JSONException {
                    ah.a.f(78129750081536L, xa.k.f36809a);
                    this.f35675a.Q((JSONArray) obj, jVar, arrayList6, q0Var, false, null);
                    return Boolean.TRUE;
                }
            }, i10, z10, 4);
            return arrayList6;
        }
        return dc.u.f21755a;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0066  */
    @Override // og.m
    public final void H(List list, hh.o oVar, hh.n nVar) {
        boolean zA;
        ah.r rVarP;
        boolean z10;
        String[] strArr = xa.k.f36809a;
        ah.a.f(72576357367808L, strArr);
        ah.a.f(72615012073472L, strArr);
        ah.a.f(72640781877248L, strArr);
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        wg.a aVar2 = new wg.a(aVar, (g0) this.f35686f.getValue(), oVar);
        ah.a.f(46050639347712L, strArr);
        ah.a.f(46097883987968L, strArr);
        ArrayList arrayList = new ArrayList();
        Iterator it = list.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            ng.e eVar = (ng.e) next;
            Boolean bool = eVar.q().f910s;
            Boolean bool2 = Boolean.TRUE;
            if (!kotlin.jvm.internal.l.a(bool, bool2)) {
                ng.c cVar = eVar.f29048f;
                z10 = (cVar == null || (rVarP = cVar.p()) == null) ? false : kotlin.jvm.internal.l.a(rVarP.f989c, bool2) ? false : true;
            }
            if (z10) {
                arrayList.add(next);
            }
        }
        List listAsList = Arrays.asList(aVar2.new d(), aVar2.new b(), aVar2.new C0385a());
        if ((listAsList instanceof Collection) && listAsList.isEmpty()) {
            return;
        }
        Iterator it2 = listAsList.iterator();
        while (it2.hasNext()) {
            try {
                zA = ((wg.a.e) it2.next()).a(arrayList, nVar);
            } catch (IOException unused) {
                zA = false;
            } catch (Exception e10) {
                ag.g0.b(e10, null);
                zA = false;
            }
            if (zA) {
                return;
            }
        }
    }

    @Override // og.m
    public final void I() {
        this.f35686f = new cc.n(new ah.f0(this, 18));
        this.f35687g = 0;
        this.f35688h = true;
        this.f35689i = null;
    }

    @Override // og.m
    public final boolean M() {
        if (this.f35686f.k()) {
            return !xc.n.J(((g0) this.f35686f.getValue()).f35651p);
        }
        return false;
    }

    public final void N(Map<String, String> map, List<? extends ng.c> list, ArrayList<ng.e> arrayList, boolean z10) {
        String strConcat;
        String strE;
        String str;
        int iT;
        String[] strArr = xa.k.f36809a;
        String str2 = map.get(ah.a.f(70046621630464L, strArr));
        if (str2 == null) {
            return;
        }
        String str3 = map.get(ah.a.f(70059506532352L, strArr));
        String str4 = map.get(ah.a.f(70111046139904L, strArr));
        if (str4 == null || (strConcat = map.get(ah.a.f(70132520976384L, strArr))) == null || xc.n.J(strConcat)) {
            return;
        }
        String strF = map.get(ah.a.f(70149700845568L, strArr));
        if (strF == null) {
            strF = ah.a.f(70227010256896L, strArr);
        }
        String strC = map.get(ah.a.f(70235600191488L, strArr));
        ng.e eVar = new ng.e();
        og.a0.a aVar = this.f30064a;
        Object obj = null;
        if (aVar == null) {
            aVar = null;
        }
        if (aVar.f29887b < 1618645516000L) {
            eVar.w(str2, str4);
        } else {
            eVar.w(null, str4);
        }
        eVar.f29044b = str2;
        eVar.f29045c = str4;
        for (Object obj2 : list) {
            if (kotlin.jvm.internal.l.a(((ng.c) obj2).f29019c, str3)) {
                obj = obj2;
                break;
            }
        }
        eVar.f29048f = (ng.c) obj;
        if (z10 || xc.l.w(strConcat, ah.a.f(70257075027968L, strArr), false) || xc.l.w(strConcat, ah.a.f(70278549864448L, strArr), false)) {
            if (eVar.f29048f == null) {
                ng.c cVar = (ng.c) dc.s.c0(list);
                if (cVar == null) {
                    cVar = new ng.c(og.i.Radio, ah.a.f(70295729733632L, strArr), ah.a.f(70321499537408L, strArr));
                }
                eVar.f29048f = cVar;
            }
            eVar.b("type", ah.a.f(70347269341184L, strArr));
        }
        if (strF.equals(ah.a.f(70373039144960L, strArr))) {
            strConcat = "!".concat(strConcat);
        }
        eVar.f29049g = strConcat;
        if (!kotlin.jvm.internal.l.a(map.get(ah.a.f(70381629079552L, strArr)), ah.a.f(70458938490880L, strArr)) && (str = map.get(ah.a.f(70467528425472L, strArr))) != null && str.length() != 0 && (iT = androidx.lifecycle.s.t(0, str)) > 0) {
            if (iT > this.f35687g) {
                this.f35687g = iT;
            }
            long j = 60;
            eVar.f29053l = ((long) iT) * 1000 * j * j;
            eVar.f29052k = true;
        }
        String strE2 = ag.h0.E(map.get(ah.a.f(70553427771392L, strArr)));
        if (strE2 != null && !xc.n.J(strE2)) {
            eVar.f29057p = androidx.lifecycle.s.t(0, strE2);
        }
        eVar.f29050h = ag.h0.E(map.get(ah.a.f(70583492542464L, strArr)));
        if (strC != null && !xc.n.J(strC)) {
            if (!xc.n.y(strC, ah.a.f(70622147248128L, strArr), false)) {
                strC = a9.b.c(((g0) this.f35686f.getValue()).f35638b, "misc/logos/320/", strC);
            }
            if (strC != null && !xc.n.J(strC) && xc.n.y(strC, "://", false) && xc.l.w(strC, "http", false) && (strE = ag.h0.E(strC)) != null) {
                eVar.f29047e = strE;
            }
        }
        arrayList.add(eVar);
    }

    /* JADX WARN: Code duplicated, block: B:40:0x0053  */
    /* JADX WARN: Code duplicated, block: B:42:0x0057  */
    /* JADX WARN: Code duplicated, block: B:43:0x0059  */
    /* JADX WARN: Code duplicated, block: B:46:0x005e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:48:0x0061  */
    /* JADX WARN: Code duplicated, block: B:58:0x0075  */
    /* JADX WARN: Code duplicated, block: B:61:0x007a  */
    /* JADX WARN: Code duplicated, block: B:63:0x0091  */
    public final g0 O() {
        String str;
        String str2;
        og.a0.a aVar;
        og.a0.a aVar2;
        String str3;
        String str4;
        String str5;
        og.a0.a aVar3;
        String strE;
        og.a0.a aVar4 = this.f30064a;
        if (aVar4 == null) {
            aVar4 = null;
        }
        String str6 = aVar4.f29891f;
        if (str6 == null || !xc.n.z(str6, ':')) {
            og.a0.a aVar5 = this.f30064a;
            if (aVar5 == null) {
                aVar5 = null;
            }
            str = aVar5.f29891f;
        } else {
            str = null;
        }
        og.a0.a aVar6 = this.f30064a;
        if (aVar6 == null) {
            aVar6 = null;
        }
        String str7 = aVar6.f29891f;
        if (str7 == null || !xc.n.z(str7, ':')) {
            og.a0.a aVar7 = this.f30064a;
            if (aVar7 == null) {
                aVar7 = null;
            }
            str2 = aVar7.f29892g;
        } else {
            str2 = null;
        }
        String[] strArr = xa.k.f36809a;
        pc.l<og.a0.a, String> lVar = this.f35683c;
        if (lVar == null) {
            aVar = this.f30064a;
            if (aVar != null) {
                aVar2 = aVar;
            } else {
                aVar2 = null;
            }
            str3 = aVar2.f29893h;
            if (str3 == null) {
                if (aVar == null) {
                    aVar = null;
                }
                str5 = aVar.f29891f;
                if (str5 == null && xc.n.z(str5, ':')) {
                    og.a0.a aVar8 = this.f30064a;
                    if (aVar8 == null) {
                        aVar8 = null;
                    }
                    strE = aVar8.f29891f;
                } else {
                    aVar3 = this.f30064a;
                    if (aVar3 == null) {
                        aVar3 = null;
                    }
                    strE = ag.h0.E(aVar3.f29897m.d(ah.a.f(69483980914688L, strArr)));
                }
                str4 = strE;
            } else {
                str4 = str3;
            }
        } else {
            og.a0.a aVar9 = this.f30064a;
            if (aVar9 == null) {
                aVar9 = null;
            }
            strE = (String) lVar.invoke(aVar9);
            if (strE == null) {
                aVar = this.f30064a;
                if (aVar != null) {
                    aVar2 = aVar;
                } else {
                    aVar2 = null;
                }
                str3 = aVar2.f29893h;
                if (str3 == null) {
                    if (aVar == null) {
                        aVar = null;
                    }
                    str5 = aVar.f29891f;
                    if (str5 == null) {
                        aVar3 = this.f30064a;
                        if (aVar3 == null) {
                            aVar3 = null;
                        }
                        strE = ag.h0.E(aVar3.f29897m.d(ah.a.f(69483980914688L, strArr)));
                    } else {
                        aVar3 = this.f30064a;
                        if (aVar3 == null) {
                            aVar3 = null;
                        }
                        strE = ag.h0.E(aVar3.f29897m.d(ah.a.f(69483980914688L, strArr)));
                    }
                    str4 = strE;
                } else {
                    str4 = str3;
                }
            } else {
                str4 = strE;
            }
        }
        og.a0.a aVar10 = this.f30064a;
        if (aVar10 == null) {
            aVar10 = null;
        }
        String strE2 = ag.h0.E(aVar10.f29897m.d(ah.a.f(69501160783872L, strArr)));
        og.a0.a aVar11 = this.f30064a;
        if (aVar11 == null) {
            aVar11 = null;
        }
        String strE3 = ag.h0.E(aVar11.f29897m.d(ah.a.f(69514045685760L, strArr)));
        og.a0.a aVar12 = this.f30064a;
        if (aVar12 == null) {
            aVar12 = null;
        }
        String strE4 = ag.h0.E(aVar12.f29897m.d(ah.a.f(69539815489536L, strArr)));
        og.a0.a aVar13 = this.f30064a;
        if (aVar13 == null) {
            aVar13 = null;
        }
        String strE5 = ag.h0.E(aVar13.f29897m.d(ah.a.f(69569880260608L, strArr)));
        og.a0.a aVar14 = this.f30064a;
        if (aVar14 == null) {
            aVar14 = null;
        }
        String strE6 = ag.h0.E(aVar14.f29897m.d(ah.a.f(69591355097088L, strArr)));
        og.a0.a aVar15 = this.f30064a;
        if (aVar15 == null) {
            aVar15 = null;
        }
        String strE7 = ag.h0.E(aVar15.f29897m.d(ah.a.f(69612829933568L, strArr)));
        og.a0.a aVar16 = this.f30064a;
        og.a0.a aVar17 = aVar16 != null ? aVar16 : null;
        String strF = this.f35682b;
        if (strF == null) {
            strF = (aVar16 != null ? aVar16 : null).f29890e;
            if (strF == null) {
                strF = ah.a.f(69630009802752L, strArr);
            }
        }
        return new g0(aVar17, a8.d.m(strF), str, str2, str4, strE2, strE3, strE4, strE6, strE5, strE7);
    }

    public final void P(jh.j jVar, JSONObject jSONObject) {
        String strS;
        Double dL;
        Double dL2;
        fg.c cVar = jVar.f25967c;
        String[] strArr = xa.k.f36809a;
        cVar.f22869b = S(ag.h0.E(jSONObject.optString(ah.a.f(72735271157760L, strArr))));
        jVar.f25967c.f22875h = jSONObject.optLong(ah.a.f(72786810765312L, strArr), 0L) * 60000;
        String strS2 = S(ag.h0.E(jSONObject.optString(ah.a.f(72808285601792L, strArr))));
        if (strS2 != null) {
            jVar.f25967c.f22872e = Collections.singletonList(strS2);
        }
        String strS3 = S(ag.h0.E(jSONObject.optString(ah.a.f(72846940307456L, strArr))));
        if (strS3 != null) {
            fg.c cVar2 = jVar.f25967c;
            List listW = xc.n.W(strS3, new char[]{','}, 6);
            ArrayList arrayList = new ArrayList(dc.m.O(listW));
            Iterator it = listW.iterator();
            while (it.hasNext()) {
                arrayList.add(xc.n.l0((String) it.next()).toString());
            }
            cVar2.f22871d = arrayList;
        }
        String strE = ag.h0.E(S(jSONObject.optString(ah.a.f(72877005078528L, strArr))));
        if (strE != null) {
            if (xc.n.Z(strE, '(') && xc.n.B(strE, ')')) {
                strE = androidx.appcompat.widget.z.d(1, 1, strE);
                ah.a.f(72898479915008L, strArr);
            }
            if (xc.n.z(strE, '-')) {
                strE = xc.n.h0(strE, '-');
            }
            jVar.f25967c.f22873f = androidx.lifecycle.s.t(0, strE);
        }
        String strS4 = S(ag.h0.E(jSONObject.optString(ah.a.f(72962904424448L, strArr))));
        if (strS4 != null) {
            fg.c cVar3 = jVar.f25967c;
            List listW2 = xc.n.W(strS4, new char[]{','}, 6);
            ArrayList arrayList2 = new ArrayList(dc.m.O(listW2));
            Iterator it2 = listW2.iterator();
            while (it2.hasNext()) {
                arrayList2.add(xc.n.l0((String) it2.next()).toString());
            }
            cVar3.f22880n = arrayList2;
        }
        String strS5 = S(ag.h0.E(jSONObject.optString(ah.a.f(72997264162816L, strArr))));
        if (strS5 != null) {
            fg.c cVar4 = jVar.f25967c;
            if (!xc.n.y(strS5, ah.a.f(73061688672256L, strArr), false)) {
                strS5 = a9.a.d(((g0) this.f35686f.getValue()).f35638b, xc.n.d0(strS5, ah.a.f(73078868541440L, strArr)));
            }
            cVar4.f22882p = strS5;
        }
        String strS6 = S(ag.h0.E(jSONObject.optString(ah.a.f(73147588018176L, strArr))));
        if (strS6 != null) {
            fg.c cVar5 = jVar.f25967c;
            cc.n nVar = hh.b.f24028a;
            cVar5.f22870c = hh.b.a(xc.n.W(strS6, new char[]{','}, 6));
        }
        String strS7 = S(ag.h0.E(jSONObject.optString(ah.a.f(73194832658432L, strArr))));
        if (strS7 != null && (dL2 = xc.k.l(strS7)) != null) {
            jVar.f25967c.f22883q = dL2.doubleValue();
        }
        if (jVar.f25967c.f22883q < 1.0d && (strS = S(ag.h0.E(jSONObject.optString(ah.a.f(73267847102464L, strArr))))) != null && (dL = xc.k.l(strS)) != null) {
            jVar.f25967c.f22883q = dL.doubleValue();
        }
        String strS8 = S(ag.h0.E(jSONObject.optString(ah.a.f(73319386710016L, strArr))));
        if (strS8 != null) {
            jVar.f25967c.f22885s = strS8;
        }
        String strE2 = ag.h0.E(jSONObject.optString(ah.a.f(73353746448384L, strArr)));
        if (strE2 != null) {
            List listF = wc.q.F(xc.n.Y(strE2, new char[]{'-', ' '}));
            if (listF.size() >= 3) {
                Integer numN = xc.k.n(10, (String) listF.get(0));
                int iIntValue = numN != null ? numN.intValue() : 0;
                Integer numN2 = xc.k.n(10, (String) listF.get(1));
                int iIntValue2 = numN2 != null ? numN2.intValue() : 0;
                Integer numN3 = xc.k.n(10, (String) listF.get(2));
                int iIntValue3 = numN3 != null ? numN3.intValue() : 0;
                if (iIntValue < 2010 || 1 > iIntValue2 || iIntValue2 >= 13 || 1 > iIntValue3 || iIntValue3 >= 32) {
                    return;
                }
                Calendar calendar = Calendar.getInstance();
                calendar.set(iIntValue, iIntValue2, iIntValue3);
                jVar.f25967c.f22884r = (int) (calendar.getTimeInMillis() / 1000);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:6:0x0025  */
    public final void Q(JSONArray jSONArray, jh.j jVar, ArrayList<jh.j> arrayList, q0 q0Var, boolean z10, String str) throws JSONException {
        int i10;
        int i11;
        m0 m0Var;
        String strF;
        String strF2;
        String strE;
        q0 q0Var2;
        String str2;
        fg.c cVar;
        String strF3;
        m0 m0Var2 = this;
        jh.j jVar2 = jVar;
        int length = jSONArray.length();
        boolean z11 = false;
        int i12 = 0;
        while (i12 < length) {
            JSONObject jSONObject = jSONArray.getJSONObject(i12);
            String[] strArr = xa.k.f36809a;
            String strOptString = jSONObject.optString(ah.a.f(75007308857344L, strArr));
            if (strOptString != null) {
                if (xc.n.y(strOptString, ah.a.f(75024488726528L, strArr), z11)) {
                    strOptString = a0.a.b("ffmpeg /media/", jSONObject.optString(ah.a.f(75106093105152L, strArr)), ".mpg");
                }
                String strE2 = ag.h0.E(jSONObject.optString(ah.a.f(75118978007040L, strArr)));
                String strE3 = ag.h0.E(jSONObject.optString(ah.a.f(75140452843520L, strArr)));
                if (strE3 != null && (strE2 == null || (xc.n.z(strE2, '_') && !xc.n.z(strE3, '_')))) {
                    strE2 = strE3;
                }
                if (strE2 == null) {
                    i11 = length;
                    i10 = i12;
                } else {
                    String strOptString2 = jSONObject.optString(ah.a.f(75170517614592L, strArr));
                    i10 = i12;
                    JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray(ah.a.f(75183402516480L, strArr));
                    String strOptString3 = jSONObject.optString(ah.a.f(75213467287552L, strArr));
                    int i13 = length;
                    JSONArray jSONArray2 = jSONArrayOptJSONArray;
                    boolean zA = kotlin.jvm.internal.l.a(jSONObject.optString(ah.a.f(75256416960512L, strArr)), ah.a.f(75295071666176L, strArr));
                    if (kotlin.jvm.internal.l.a(strOptString3, ah.a.f(75303661600768L, strArr)) && (jSONArray2 == null || jSONArray2.length() == 0)) {
                        jh.j jVar3 = new jh.j(jVar2, ng.j.f29079d);
                        jVar3.k(strE2);
                        jVar3.f25978o = Boolean.valueOf(zA);
                        m0Var2.P(jVar3, jSONObject);
                        if (z10 && str != null) {
                            strF3 = str.concat(":*:*");
                        } else if (jVar2 == null || (strF3 = jVar2.f25975l) == null) {
                            strF3 = ah.a.f(75312251535360L, strArr);
                        }
                        jVar3.f25975l = strF3;
                        JSONObject jSONObject2 = new JSONObject();
                        jSONObject2.put("id", strOptString2);
                        if (strOptString2 != null) {
                            jSONObject2.put("m", strOptString2);
                        }
                        jVar3.f25976m = jSONObject2.toString();
                        arrayList.add(jVar3);
                        i11 = i13;
                    } else if (jSONObject.optBoolean(ah.a.f(75359496175616L, strArr))) {
                        cc.n nVar = ag.g0.f588c;
                        xa.k.a(75406740815872L);
                        jh.j jVar4 = new jh.j(jVar2, ng.j.f29082g);
                        if ((jVar2 == null || (cVar = jVar2.f25967c) == null || (strE = cVar.f22868a) == null) && (strE = ag.h0.E(jSONObject.optString(ah.a.f(75441100554240L, strArr)))) == null && (strE = ag.h0.E(jSONObject.optString(ah.a.f(75492640161792L, strArr)))) == null) {
                            strE = ah.a.f(75514114998272L, strArr);
                        }
                        jVar4.k(strE);
                        jVar4.f25978o = Boolean.valueOf(zA);
                        if (jVar2 != null) {
                            jVar4.f25967c.j = jVar2.f25967c.j;
                        }
                        m0Var2.P(jVar4, jSONObject);
                        jVar4.j = a0.a.b("/media/", q0Var != null ? q0Var.f35704b : null, ".mpg");
                        i11 = i13;
                        jVar4.f25967c.f22877k = jSONObject.optInt(ah.a.f(75522704932864L, strArr));
                        fg.c cVar2 = jVar4.f25967c;
                        String strE4 = ag.h0.E(jSONObject.optString(ah.a.f(75582834475008L, strArr)));
                        if (strE4 == null) {
                            strE4 = ag.h0.E(jSONObject.optString(ah.a.f(75634374082560L, strArr)));
                        }
                        cVar2.f22878l = strE4;
                        if (jVar2 == null || (str2 = jVar2.f25976m) == null || !xc.n.Z(str2, '{')) {
                            q0Var2 = null;
                        } else {
                            JSONObject jSONObject3 = new JSONObject(str2);
                            q0Var2 = new q0(jSONObject3.optString("id"), ag.h0.E(jSONObject3.optString("m")), ag.h0.E(jSONObject3.optString("sn")), ag.h0.E(jSONObject3.optString("ep")));
                        }
                        String str3 = q0Var2 != null ? q0Var2.f35704b : null;
                        String strE5 = ag.h0.E(jSONObject.optString(ah.a.f(75655848919040L, strArr)));
                        JSONObject jSONObject4 = new JSONObject();
                        jSONObject4.put("id", strOptString2);
                        if (str3 != null) {
                            jSONObject4.put("m", str3);
                        }
                        if (strE5 != null) {
                            jSONObject4.put("sn", strE5);
                        }
                        if (strOptString2 != null) {
                            jSONObject4.put("ep", strOptString2);
                        }
                        jVar4.f25976m = jSONObject4.toString();
                        arrayList.add(jVar4);
                        m0Var = this;
                        jVar2 = jVar;
                    } else {
                        i11 = i13;
                        if (jSONObject.optBoolean(ah.a.f(75698798592000L, strArr))) {
                            cc.n nVar2 = ag.g0.f588c;
                            xa.k.a(75741748264960L);
                            jVar2 = jVar;
                            jh.j jVar5 = new jh.j(jVar2, ng.j.f29079d);
                            if (jVar2 == null || (strF = jVar2.f25967c.f22868a) == null) {
                                strF = ah.a.f(75776108003328L, strArr);
                            }
                            jVar5.k(strF);
                            jVar5.f25978o = Boolean.valueOf(zA);
                            m0Var = this;
                            m0Var.P(jVar5, jSONObject);
                            jVar5.f25967c.j = jSONObject.optInt(ah.a.f(75784697937920L, strArr));
                            fg.c cVar3 = jVar5.f25967c;
                            int i14 = cVar3.j;
                            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_episode_details_season);
                            ah.a.f(75849122447360L, strArr);
                            cVar3.f22878l = androidx.appcompat.widget.z.e(i14, " ", string);
                            if (jVar2 == null || (strF2 = jVar2.f25975l) == null) {
                                strF2 = ah.a.f(75913546956800L, strArr);
                            }
                            jVar5.f25975l = strF2;
                            String strE6 = ag.h0.E(jSONObject.optString(ah.a.f(75960791597056L, strArr)));
                            JSONObject jSONObject5 = new JSONObject();
                            jSONObject5.put("id", strOptString2);
                            if (strE6 != null) {
                                jSONObject5.put("m", strE6);
                            }
                            if (strOptString2 != null) {
                                jSONObject5.put("sn", strOptString2);
                            }
                            jVar5.f25976m = jSONObject5.toString();
                            arrayList.add(jVar5);
                        } else {
                            m0Var = this;
                            jVar2 = jVar;
                            if (jSONArray2 == null || jSONArray2.length() < 1) {
                                jh.j jVar6 = new jh.j(jVar2, ng.j.f29082g);
                                jVar6.k(strE2);
                                jVar6.f25978o = Boolean.valueOf(zA);
                                jVar6.j = strOptString;
                                m0Var.P(jVar6, jSONObject);
                                JSONObject jSONObject6 = new JSONObject();
                                jSONObject6.put("id", strOptString2);
                                jVar6.f25976m = jSONObject6.toString();
                                arrayList.add(jVar6);
                            } else {
                                jh.j jVar7 = new jh.j(jVar2, ng.j.f29081f);
                                jVar7.k(strE2);
                                jVar7.f25978o = Boolean.valueOf(zA);
                                int length2 = jSONArray2.length();
                                int i15 = 0;
                                while (i15 < length2) {
                                    JSONArray jSONArray3 = jSONArray2;
                                    int iOptInt = jSONArray3.optInt(i15);
                                    if (iOptInt != 0) {
                                        jh.j jVar8 = new jh.j(jVar7, ng.j.f29082g);
                                        jVar8.k(jVar7.f25967c.f22868a);
                                        m0Var.P(jVar8, jSONObject);
                                        jVar8.f25967c.f22877k = iOptInt;
                                        jVar8.j = strOptString;
                                        JSONObject jSONObject7 = new JSONObject();
                                        jSONObject7.put("id", strOptString2);
                                        jVar8.f25976m = jSONObject7.toString();
                                        jVar7.f25968d.add(jVar8);
                                    }
                                    i15++;
                                    jSONArray2 = jSONArray3;
                                }
                                m0Var.P(jVar7, jSONObject);
                                arrayList.add(jVar7);
                            }
                        }
                    }
                }
                m0Var = m0Var2;
            } else {
                i11 = length;
                i10 = i12;
                m0Var = m0Var2;
            }
            i12 = i10 + 1;
            m0Var2 = m0Var;
            jVar2 = jVar2;
            length = i11;
            z11 = false;
        }
    }

    public final ArrayList R() {
        JSONObject jSONObjectC;
        String[] strArr = xa.k.f36809a;
        ArrayList arrayList = new ArrayList();
        try {
            String strC = g0.c((g0) this.f35686f.getValue(), dc.b0.f(new cc.j(ah.a.f(71300752080896L, strArr), ah.a.f(71322226917376L, strArr)), new cc.j(ah.a.f(71347996721152L, strArr), ah.a.f(71378061492224L, strArr))), false, false, null, false, 62);
            if (strC != null && strC.length() != 0 && xc.n.z(strC, '{') && (jSONObjectC = ag.h0.C(strC)) != null) {
                if (jSONObjectC.has(ah.a.f(71425306132480L, strArr)) && (jSONObjectC.get(ah.a.f(71438191034368L, strArr)) instanceof String)) {
                    jSONObjectC.getString(ah.a.f(71451075936256L, strArr));
                    return arrayList;
                }
                JSONArray jSONArrayOptJSONArray = jSONObjectC.optJSONArray(ah.a.f(71463960838144L, strArr));
                if (jSONArrayOptJSONArray != null) {
                    int length = jSONArrayOptJSONArray.length();
                    for (int i10 = 0; i10 < length; i10++) {
                        JSONObject jSONObject = jSONArrayOptJSONArray.getJSONObject(i10);
                        String strOptString = jSONObject.optString(ah.a.f(71476845740032L, strArr));
                        String strOptString2 = jSONObject.optString(ah.a.f(71489730641920L, strArr));
                        if (!kotlin.jvm.internal.l.a(strOptString, ah.a.f(71515500445696L, strArr)) || jSONArrayOptJSONArray.length() <= 1) {
                            ng.c cVar = new ng.c(og.i.Radio, strOptString, strOptString2);
                            cVar.f29022f = i10 + 1;
                            arrayList.add(cVar);
                        }
                    }
                }
            }
            return arrayList;
        } catch (Exception e10) {
            e10.printStackTrace();
            return arrayList;
        }
    }

    @Override // og.m
    public final og.m.a a() {
        return !this.f35686f.k() ? super.a() : new og.m.a(((g0) this.f35686f.getValue()).f35650o, null, 13);
    }

    @Override // og.m
    public final boolean b() {
        return this.f35688h;
    }

    @Override // og.m
    public final double d() {
        return this.f35687g;
    }

    /* JADX WARN: Code duplicated, block: B:54:0x0179 A[Catch: Exception -> 0x0126, TryCatch #0 {Exception -> 0x0126, blocks: (B:18:0x00b5, B:21:0x00da, B:23:0x00e0, B:26:0x00f1, B:29:0x0102, B:31:0x0108, B:32:0x0110, B:60:0x019f, B:34:0x0115, B:54:0x0179, B:39:0x0129, B:58:0x0194, B:42:0x0139, B:45:0x0149, B:48:0x0159, B:51:0x0169, B:55:0x0183, B:61:0x01a2, B:63:0x01b1, B:68:0x01f8, B:70:0x01fc, B:72:0x0208, B:64:0x01cb, B:66:0x01da, B:67:0x01f4), top: B:78:0x00b5 }] */
    /* JADX WARN: Code duplicated, block: B:58:0x0194 A[Catch: Exception -> 0x0126, TryCatch #0 {Exception -> 0x0126, blocks: (B:18:0x00b5, B:21:0x00da, B:23:0x00e0, B:26:0x00f1, B:29:0x0102, B:31:0x0108, B:32:0x0110, B:60:0x019f, B:34:0x0115, B:54:0x0179, B:39:0x0129, B:58:0x0194, B:42:0x0139, B:45:0x0149, B:48:0x0159, B:51:0x0169, B:55:0x0183, B:61:0x01a2, B:63:0x01b1, B:68:0x01f8, B:70:0x01fc, B:72:0x0208, B:64:0x01cb, B:66:0x01da, B:67:0x01f4), top: B:78:0x00b5 }] */
    /* JADX WARN: Failed to find 'out' block for switch in B:32:0x0110. Please report as an issue. */
    @Override // og.m
    public final String f(ng.e eVar) {
        JSONObject jSONObjectC;
        JSONObject jSONObjectOptJSONObject;
        String strOptString;
        String strC0;
        String strF;
        String[] strArr = xa.k.f36809a;
        ah.a.f(71524090380288L, strArr);
        String str = eVar.f29049g;
        if (str != null) {
            if (!xc.l.w(str, ah.a.f(71558450118656L, strArr), false)) {
                if (!xc.n.y(str, ah.a.f(71567040053248L, strArr), false)) {
                    String strD0 = xc.n.d0(str, ah.a.f(71687299137536L, strArr));
                    return xc.n.c0(' ', strD0, strD0);
                }
                boolean z10 = m1.f35931a;
                String str2 = eVar.f29045c;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_stream_not_reachable_no_resource);
                ah.a.f(71622874628096L, strArr);
                m1.B(null, str2 + " tmp_link error. " + string, null);
                eVar.f29049g = androidx.appcompat.widget.y.e("!", eVar.f29049g);
                return f(eVar);
            }
            if (!((g0) this.f35686f.getValue()).a(true)) {
                cc.n nVar = ag.g0.f588c;
                xa.k.a(71695889072128L);
                return xc.n.d0(str, ah.a.f(71730248810496L, strArr));
            }
            try {
                String strE = ((g0) this.f35686f.getValue()).e(xc.n.d0(str, ah.a.f(71738838745088L, strArr)));
                if (!xc.n.y(strE, ah.a.f(71747428679680L, strArr), false) && (jSONObjectC = ag.h0.C(strE)) != null && (jSONObjectOptJSONObject = jSONObjectC.optJSONObject(ah.a.f(71781788418048L, strArr))) != null && (strOptString = jSONObjectOptJSONObject.optString(ah.a.f(71794673319936L, strArr))) != null) {
                    if (eVar.a("st_tech") == null) {
                        String strH0 = xc.n.h0(strOptString, ' ');
                        switch (strH0.hashCode()) {
                            case -1277236667:
                                if (!strH0.equals(ah.a.f(71824738091008L, strArr))) {
                                    strF = null;
                                } else {
                                    strF = ah.a.f(71970766979072L, strArr);
                                }
                                break;
                            case 3271:
                                if (!strH0.equals(ah.a.f(71811853189120L, strArr))) {
                                    strF = null;
                                } else {
                                    strF = ah.a.f(71987946848256L, strArr);
                                }
                                break;
                            case 113262:
                                if (!strH0.equals(ah.a.f(71953587109888L, strArr))) {
                                    strF = null;
                                } else {
                                    strF = ah.a.f(71987946848256L, strArr);
                                }
                                break;
                            case 3140354:
                                if (!strH0.equals(ah.a.f(71906342469632L, strArr))) {
                                    strF = null;
                                } else {
                                    strF = ah.a.f(71987946848256L, strArr);
                                }
                                break;
                            case 97351024:
                                if (!strH0.equals(ah.a.f(71880572665856L, strArr))) {
                                    strF = null;
                                } else {
                                    strF = ah.a.f(71970766979072L, strArr);
                                }
                                break;
                            case 97351025:
                                if (!strH0.equals(ah.a.f(71854802862080L, strArr))) {
                                    strF = null;
                                } else {
                                    strF = ah.a.f(71970766979072L, strArr);
                                }
                                break;
                            case 97351026:
                                if (!strH0.equals(ah.a.f(71927817306112L, strArr))) {
                                    strF = null;
                                } else {
                                    strF = ah.a.f(71987946848256L, strArr);
                                }
                                break;
                            default:
                                strF = null;
                                break;
                        }
                        if (strF != null) {
                            eVar.b("st_tech", strF);
                        }
                    }
                    if (xc.n.y(strOptString, ah.a.f(72000831750144L, strArr), false)) {
                        strC0 = et.f14871a + xc.n.d0(strOptString, ah.a.f(72035191488512L, strArr));
                    } else if (xc.n.y(strOptString, ah.a.f(72069551226880L, strArr), false)) {
                        strC0 = et.f14872b + xc.n.d0(strOptString, ah.a.f(72108205932544L, strArr));
                    } else {
                        strC0 = xc.n.c0(' ', strOptString, strOptString);
                    }
                    pc.q<ng.e, ng.h, String, String> qVar = this.f35684d;
                    if (qVar == null) {
                        return strC0;
                    }
                    String str3 = (String) qVar.invoke(eVar, null, strC0);
                    if (!kotlin.jvm.internal.l.a(str3, strC0)) {
                        cc.n nVar2 = ag.g0.f588c;
                        xa.k.a(72146860638208L);
                    }
                    return str3;
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
                return null;
            }
        }
        return null;
    }

    @Override // og.m
    public final pc.p<ng.e, Long, List<fg.c>> g() {
        return new pc.p() { // from class: vg.k0
            @Override // pc.p
            public final Object invoke(Object obj, Object obj2) {
                m0 m0Var = this.f35671a;
                ng.e eVar = (ng.e) obj;
                long jLongValue = ((Long) obj2).longValue();
                ah.a.f(77592879169536L, xa.k.f36809a);
                cc.n nVar = ag.g0.f588c;
                long jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
                if (jLongValue <= 0) {
                    jLongValue = androidx.appcompat.app.q.b(1, jCurrentTimeMillis);
                }
                long j = jLongValue;
                long jMax = Math.max(eVar.p(), j - ag.h0.r(2));
                if (jMax >= j) {
                    return null;
                }
                try {
                    cc.n nVar2 = wg.a.f36405d;
                    ArrayList arrayListB = wg.a.c.b((g0) m0Var.f35686f.getValue(), eVar, jMax, j);
                    if (arrayListB.isEmpty()) {
                        return null;
                    }
                    return arrayListB;
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                    return null;
                }
            }
        };
    }

    @Override // og.m
    public final pc.r<Integer, AtomicInteger, String, Integer, List<jh.j>> k() {
        return this.f35691l;
    }

    @Override // og.m
    public final String m(ng.e eVar, ng.h hVar, int i10) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(72344429133824L, strArr);
        ah.a.f(72378788872192L, strArr);
        int i11 = 0;
        ArrayList arrayListV = dc.k.v(new a[]{this.f35685e ? new b() : null, new c()});
        int size = arrayListV.size();
        while (i11 < size) {
            Object obj = arrayListV.get(i11);
            i11++;
            String strA = ((a) obj).a(eVar, hVar, i10);
            if (strA != null) {
                cc.n nVar = ag.g0.f588c;
                xa.k.a(72400263708672L);
                pc.q<ng.e, ng.h, String, String> qVar = this.f35684d;
                if (qVar == null) {
                    return strA;
                }
                String str = (String) qVar.invoke(eVar, hVar, strA);
                if (!kotlin.jvm.internal.l.a(str, strA)) {
                    xa.k.a(72434623447040L);
                }
                return str;
            }
        }
        return null;
    }

    @Override // og.m
    public final String p(ng.e eVar) {
        String strE = ag.h0.E(eVar != null ? eVar.a(fr.f15004a) : null);
        if (strE != null) {
            return strE;
        }
        og.a0.a aVar = this.f30064a;
        if (aVar == null) {
            aVar = null;
        }
        ag.z<String, String> zVar = aVar.f29897m;
        String[] strArr = xa.k.f36809a;
        String strE2 = ag.h0.E(zVar.d(ah.a.f(72679436582912L, strArr)));
        if (strE2 != null) {
            return strE2;
        }
        og.a0.a aVar2 = this.f30064a;
        String strE3 = ag.h0.E((aVar2 != null ? aVar2 : null).f29897m.d(ah.a.f(72705206386688L, strArr)));
        if (strE3 != null) {
            return strE3;
        }
        ((g0) this.f35686f.getValue()).f35648m.getClass();
        return ah.a.f(93428423589888L, strArr);
    }

    @Override // og.m
    public final String q(jh.j jVar) {
        String strA;
        String[] strArr = xa.k.f36809a;
        ah.a.f(72181220376576L, strArr);
        String str = jVar.j;
        if (str != null && ((g0) this.f35686f.getValue()).a(true)) {
            g0 g0Var = (g0) this.f35686f.getValue();
            Iterator it = Arrays.asList(new p0.d(), new p0.c(), new p0.a(true), new p0.b(), new p0.a(false)).iterator();
            while (true) {
                if (!it.hasNext()) {
                    strA = null;
                    break;
                }
                try {
                    strA = ((p0.e) it.next()).a(g0Var, jVar);
                    cc.n nVar = ag.g0.f588c;
                    if (strA != null) {
                        break;
                    }
                } catch (Exception unused) {
                    cc.n nVar2 = ag.g0.f588c;
                }
            }
            if (strA != null) {
                return strA;
            }
            if (xc.n.y(str, ah.a.f(72198400245760L, strArr), false)) {
                return androidx.appcompat.widget.y.e(et.f14871a, xc.n.d0(str, ah.a.f(72232759984128L, strArr)));
            }
            if (xc.n.y(str, ah.a.f(72267119722496L, strArr), false)) {
                return androidx.appcompat.widget.y.e(et.f14872b, xc.n.d0(str, ah.a.f(72305774428160L, strArr)));
            }
        }
        return null;
    }

    @Override // og.m
    public final boolean r() {
        return true;
    }

    @Override // og.m
    public final boolean t() {
        String str;
        og.a0.a aVar = this.f30064a;
        if ((aVar != null ? aVar : null).f29893h == null) {
            pc.l<og.a0.a, String> lVar = this.f35683c;
            if (lVar != null) {
                if (aVar == null) {
                    aVar = null;
                }
                str = (String) lVar.invoke(aVar);
            } else {
                str = null;
            }
            if (str == null) {
                og.a0.a aVar2 = this.f30064a;
                if (aVar2 == null) {
                    aVar2 = null;
                }
                String str2 = aVar2.f29891f;
                if (str2 == null || !xc.n.z(str2, ':')) {
                    og.a0.a aVar3 = this.f30064a;
                    if ((aVar3 != null ? aVar3 : null).f29891f == null) {
                        return false;
                    }
                    if ((aVar3 != null ? aVar3 : null).f29892g == null) {
                        return false;
                    }
                }
            }
        }
        return true;
    }

    @Override // og.m
    public final jh.j u(jh.j jVar) {
        jh.j jVar2 = this.f35690k;
        if (jVar2 != null) {
            return jVar2;
        }
        jh.j jVar3 = new jh.j(null, ng.j.f29081f);
        og.a0.a aVar = this.f30064a;
        jVar3.f25969e = (aVar != null ? aVar : null).f29886a;
        String string = studio.scillarium.ottnavigator.b.f33463h.get("vod-video");
        if (string == null) {
            string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_movies);
            if (string.length() > 0) {
                StringBuilder sb2 = new StringBuilder();
                char cCharAt = string.charAt(0);
                string = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
            }
        }
        jVar3.k(string);
        String[] strArr = xa.k.f36809a;
        jVar3.b("_bt", ah.a.f(77111842832384L, strArr));
        jVar3.f25968d.addAll(((g0) this.f35686f.getValue()).g(ah.a.f(77150497538048L, strArr), jVar3));
        this.f35690k = jVar3;
        return jVar3;
    }

    @Override // og.m
    public final jh.j v(jh.j jVar) {
        jh.j jVar2 = this.j;
        if (jVar2 != null) {
            return jVar2;
        }
        jh.j jVar3 = new jh.j(null, ng.j.f29081f);
        og.a0.a aVar = this.f30064a;
        jVar3.f25969e = (aVar != null ? aVar : null).f29886a;
        String string = studio.scillarium.ottnavigator.b.f33463h.get("vod-series");
        if (string == null) {
            string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_series);
            if (string.length() > 0) {
                StringBuilder sb2 = new StringBuilder();
                char cCharAt = string.charAt(0);
                string = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
            }
        }
        jVar3.k(string);
        String[] strArr = xa.k.f36809a;
        jVar3.b("_bt", ah.a.f(77030238453760L, strArr));
        jVar3.f25968d.addAll(((g0) this.f35686f.getValue()).g(ah.a.f(77081778061312L, strArr), jVar3));
        this.j = jVar3;
        return jVar3;
    }

    @Override // og.m
    public final String y() {
        return this.f35689i;
    }

    @Override // og.m
    public final void z(sh.h hVar, vh.r0 r0Var, String str) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(76377403424768L, strArr);
        ah.a.f(76390288326656L, strArr);
        ah.a.f(76403173228544L, strArr);
        if (str.equals(ah.a.f(76437532966912L, strArr))) {
            hVar.i(ah.a.f(76471892705280L, strArr));
            vh.r0.g(r0Var, hVar, ah.a.f(76501957476352L, strArr), ah.a.f(76544907149312L, strArr), null, null, 56);
            vh.r0.g(r0Var, hVar, ah.a.f(76570676953088L, strArr), ah.a.f(76583561854976L, strArr), null, null, 56);
            vh.r0.g(r0Var, hVar, ah.a.f(76596446756864L, strArr), ah.a.f(76643691397120L, strArr), null, null, 56);
            vh.r0.g(r0Var, hVar, ah.a.f(76673756168192L, strArr), ah.a.f(76690936037376L, strArr), null, null, 56);
            vh.r0.g(r0Var, hVar, ah.a.f(76708115906560L, strArr), ah.a.f(76785425317888L, strArr), null, null, 56);
            String strF = ah.a.f(76806900154368L, strArr);
            String strF2 = ah.a.f(76845554860032L, strArr);
            String strF3 = ah.a.f(76867029696512L, strArr);
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default);
            ah.a.f(76875619631104L, strArr);
            Map mapSingletonMap = Collections.singletonMap(strF3, string);
            List listAsList = Arrays.asList(ah.a.f(76940044140544L, strArr), ah.a.f(76970108911616L, strArr), ah.a.f(77000173682688L, strArr));
            int iC = dc.a0.c(dc.m.O(listAsList));
            if (iC < 16) {
                iC = 16;
            }
            LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
            for (Object obj : listAsList) {
                linkedHashMap.put(obj, (String) obj);
            }
            vh.r0.b(r0Var, hVar, strF, strF2, dc.b0.i(mapSingletonMap, linkedHashMap), null, null, 112);
        }
    }
}
