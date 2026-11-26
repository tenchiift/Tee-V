package jh;

import ag.h0;
import ah.e1;
import ah.h4;
import android.text.SpannableStringBuilder;
import android.util.JsonReader;
import java.io.EOFException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kg.g3;
import kg.z0;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class f implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25916a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25917b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f25918c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f25919d;

    public /* synthetic */ f(Object obj, Object obj2, Object obj3, int i10) {
        this.f25916a = i10;
        this.f25917b = obj;
        this.f25918c = obj2;
        this.f25919d = obj3;
    }

    public /* synthetic */ f(kotlin.jvm.internal.w wVar, JsonReader jsonReader, kotlin.jvm.internal.a0 a0Var) {
        this.f25916a = 3;
        this.f25918c = wVar;
        this.f25917b = jsonReader;
        this.f25919d = a0Var;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:187:0x03b6  */
    /* JADX WARN: Code duplicated, block: B:30:0x00c7  */
    /* JADX WARN: Code duplicated, block: B:42:0x00ee A[PHI: r0
      0x00ee: PHI (r0v38 java.lang.String) = (r0v34 java.lang.String), (r0v43 java.lang.String) binds: [B:63:0x012f, B:39:0x00e9] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Type inference failed for: r15v104, types: [T, java.lang.String] */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        Object obj2;
        Object obj3;
        Object obj4;
        String strE;
        Map map;
        String str;
        int i10 = this.f25916a;
        int i11 = 1;
        Object obj5 = this.f25919d;
        Object obj6 = this.f25917b;
        Object obj7 = this.f25918c;
        switch (i10) {
            case 0:
                JsonReader jsonReader = (JsonReader) obj6;
                g.d dVar = (g.d) obj7;
                g gVar = (g) obj5;
                String str2 = (String) obj;
                int iHashCode = str2.hashCode();
                dc.u uVar = dc.u.f21755a;
                switch (iHashCode) {
                    case -1724546052:
                        if (!str2.equals("description")) {
                            cc.n nVar = ag.g0.f588c;
                            jsonReader.skipValue();
                        } else {
                            dVar.f25935b = xc.n.l0(jsonReader.nextString()).toString();
                        }
                        break;
                    case -1422944994:
                        if (!str2.equals("actors")) {
                            cc.n nVar2 = ag.g0.f588c;
                            jsonReader.skipValue();
                        } else {
                            dVar.f25941h = xc.n.l0(jsonReader.nextString()).toString();
                        }
                        break;
                    case -1249499312:
                        if (!str2.equals("genres")) {
                            cc.n nVar3 = ag.g0.f588c;
                            jsonReader.skipValue();
                        } else {
                            cc.n nVar4 = ag.k.f605a;
                            try {
                                jsonReader.peek();
                                ArrayList arrayList = new ArrayList();
                                jsonReader.beginArray();
                                while (jsonReader.hasNext()) {
                                    g.c cVar = new g.c();
                                    cc.n nVar5 = ag.k.f605a;
                                    ag.k.d(jsonReader, new ah.g(3, cVar, jsonReader));
                                    arrayList.add(cVar);
                                }
                                jsonReader.endArray();
                                obj2 = arrayList;
                            } catch (EOFException unused) {
                                cc.n nVar6 = ag.g0.f588c;
                                obj2 = uVar;
                            }
                            dVar.f25945m = obj2;
                        }
                        break;
                    case -982450867:
                        if (!str2.equals("poster")) {
                            cc.n nVar7 = ag.g0.f588c;
                            jsonReader.skipValue();
                        } else {
                            dVar.f25936c = xc.n.l0(jsonReader.nextString()).toString();
                        }
                        break;
                    case -938102371:
                        if (!str2.equals("rating")) {
                            cc.n nVar8 = ag.g0.f588c;
                            jsonReader.skipValue();
                        } else {
                            dVar.f25942i = xc.n.l0(jsonReader.nextString()).toString();
                        }
                        break;
                    case -411285786:
                        if (!str2.equals("data_provider")) {
                            cc.n nVar9 = ag.g0.f588c;
                            jsonReader.skipValue();
                        } else {
                            jsonReader.skipValue();
                        }
                        break;
                    case 3355:
                        if (!str2.equals("id")) {
                            cc.n nVar10 = ag.g0.f588c;
                            jsonReader.skipValue();
                        } else {
                            jsonReader.skipValue();
                        }
                        break;
                    case 96511:
                        if (!str2.equals("age")) {
                            cc.n nVar11 = ag.g0.f588c;
                            jsonReader.skipValue();
                        } else {
                            dVar.f25939f = xc.n.l0(jsonReader.nextString()).toString();
                        }
                        break;
                    case 3373707:
                        if (!str2.equals("name")) {
                            cc.n nVar12 = ag.g0.f588c;
                            jsonReader.skipValue();
                        } else {
                            dVar.f25934a = xc.n.l0(jsonReader.nextString()).toString();
                        }
                        break;
                    case 3560141:
                        if (!str2.equals("time")) {
                            cc.n nVar13 = ag.g0.f588c;
                            jsonReader.skipValue();
                        } else {
                            dVar.f25937d = xc.n.l0(jsonReader.nextString()).toString();
                        }
                        break;
                    case 3704893:
                        if (!str2.equals("year")) {
                            cc.n nVar14 = ag.g0.f588c;
                            jsonReader.skipValue();
                        } else {
                            dVar.f25938e = xc.n.l0(jsonReader.nextString()).toString();
                        }
                        break;
                    case 50511102:
                        if (!str2.equals(com.huawei.openalliance.ad.constant.w.cl)) {
                            cc.n nVar15 = ag.g0.f588c;
                            jsonReader.skipValue();
                        } else {
                            dVar.f25943k = jsonReader.nextString();
                        }
                        break;
                    case 92659968:
                        if (!str2.equals("added")) {
                            cc.n nVar16 = ag.g0.f588c;
                            jsonReader.skipValue();
                        } else {
                            dVar.f25948p = Integer.valueOf(jsonReader.nextInt());
                        }
                        break;
                    case 92676538:
                        if (!str2.equals("adult")) {
                            cc.n nVar17 = ag.g0.f588c;
                            jsonReader.skipValue();
                        } else if (jsonReader.nextInt() == 1) {
                            dVar.f25944l = true;
                        }
                        break;
                    case 97434231:
                        if (!str2.equals("files")) {
                            cc.n nVar18 = ag.g0.f588c;
                            jsonReader.skipValue();
                        } else {
                            try {
                                jsonReader.peek();
                                ArrayList arrayList2 = new ArrayList();
                                jsonReader.beginArray();
                                while (jsonReader.hasNext()) {
                                    g.b bVar = new g.b();
                                    cc.n nVar19 = ag.k.f605a;
                                    ag.k.d(jsonReader, new h4(i11, bVar, jsonReader));
                                    arrayList2.add(bVar);
                                }
                                jsonReader.endArray();
                                obj3 = arrayList2;
                            } catch (EOFException unused2) {
                                cc.n nVar20 = ag.g0.f588c;
                                obj3 = uVar;
                            }
                            dVar.f25946n = obj3;
                        }
                        break;
                    case 246043532:
                        if (!str2.equals("director")) {
                            cc.n nVar110 = ag.g0.f588c;
                            jsonReader.skipValue();
                        } else {
                            dVar.f25940g = xc.n.l0(jsonReader.nextString()).toString();
                        }
                        break;
                    case 957831062:
                        if (!str2.equals("country")) {
                            cc.n nVar111 = ag.g0.f588c;
                            jsonReader.skipValue();
                        } else {
                            dVar.j = xc.n.l0(jsonReader.nextString()).toString();
                        }
                        break;
                    case 1863197753:
                        if (!str2.equals("original_name")) {
                            cc.n nVar112 = ag.g0.f588c;
                            jsonReader.skipValue();
                        } else {
                            jsonReader.skipValue();
                        }
                        break;
                    case 1968370160:
                        if (!str2.equals("seasons")) {
                            cc.n nVar113 = ag.g0.f588c;
                            jsonReader.skipValue();
                        } else {
                            cc.n nVar21 = ag.k.f605a;
                            try {
                                jsonReader.peek();
                                ArrayList arrayList3 = new ArrayList();
                                jsonReader.beginArray();
                                while (jsonReader.hasNext()) {
                                    g.e eVar = new g.e();
                                    cc.n nVar22 = ag.k.f605a;
                                    ag.k.d(jsonReader, new e1(eVar, jsonReader, gVar, i11));
                                    arrayList3.add(eVar);
                                }
                                jsonReader.endArray();
                                obj4 = arrayList3;
                            } catch (EOFException unused3) {
                                cc.n nVar23 = ag.g0.f588c;
                                obj4 = uVar;
                            }
                            dVar.f25947o = obj4;
                        }
                        break;
                    default:
                        cc.n nVar114 = ag.g0.f588c;
                        jsonReader.skipValue();
                        break;
                }
                return cc.r.f5602a;
            case 1:
                z0 z0Var = (z0) obj6;
                kg.k kVar = (kg.k) obj7;
                List list = (List) obj5;
                Double dValueOf = Double.valueOf(0.8d);
                pc.l<kg.k, CharSequence> lVar = z0Var.f26990d;
                cg.z zVar = z0Var.f26995i;
                pc.l<kg.k, Map<String, String>> lVar2 = z0Var.j;
                if ((lVar != null ? (CharSequence) lVar.invoke(kVar) : null) != null) {
                    CharSequence charSequence = (CharSequence) z0Var.f26990d.invoke(kVar);
                    if (charSequence == null || (strE = charSequence.toString()) == null) {
                        strE = "";
                    }
                } else {
                    g3 g3Var = z0Var.f26994h;
                    if (g3Var != null && g3Var.f26796h) {
                        strE = "";
                    } else if (g3Var != null && lVar2 != null) {
                        g3.a aVar = g3.f26686i;
                        strE = g3Var.y(true);
                        str = (String) ((Map) lVar2.invoke(kVar)).get(strE);
                        if (str != null) {
                            strE = str;
                        } else if (strE == null) {
                            strE = "";
                        }
                    } else if (g3Var != null) {
                        g3.a aVar2 = g3.f26686i;
                        strE = h0.E(g3Var.y(true));
                        if (strE == null) {
                            strE = "";
                        }
                    } else if (zVar != null && zVar.f5930e) {
                        strE = "";
                    } else if (zVar != null && (zVar.f5933h || lVar2 != null)) {
                        strE = zVar.c();
                        pc.a<Map<String, String>> aVar3 = zVar.f5932g;
                        if (aVar3 == null || (map = (Map) aVar3.invoke()) == null) {
                            map = lVar2 != null ? (Map) lVar2.invoke(kVar) : dc.v.f21756a;
                        }
                        str = (String) map.get(strE);
                        if (str != null) {
                            strE = str;
                        } else if (strE == null) {
                            strE = "";
                        }
                    } else if (zVar == null || (strE = h0.E(zVar.c())) == null) {
                        strE = "";
                    }
                }
                SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(strE.length() != 0 ? strE.concat("\n") : "");
                boolean z10 = m1.f35931a;
                ArrayList arrayList4 = new ArrayList();
                Iterator it = list.iterator();
                while (it.hasNext()) {
                    pc.l<kg.k, String> lVar3 = ((z0) it.next()).f26988b;
                    String str3 = lVar3 != null ? (String) lVar3.invoke(kVar) : null;
                    if (str3 != null) {
                        arrayList4.add(str3);
                    }
                }
                boolean z11 = m1.f35931a;
                return spannableStringBuilder.append(m1.r(arrayList4, "»", m1.c(R.attr.fg_normal, kVar.f26826a), m1.c(R.attr.bg_dark, kVar.f26826a), dValueOf, null, 144));
            case 2:
                wg.a aVar4 = (wg.a) obj6;
                hh.n nVar24 = (hh.n) obj7;
                kotlin.jvm.internal.w wVar = (kotlin.jvm.internal.w) obj5;
                ng.e eVar2 = (ng.e) obj;
                ah.a.f(47394964111360L, xa.k.f36809a);
                try {
                    wVar.f27027a = wg.a.a(aVar4, eVar2, nVar24) | wVar.f27027a;
                    break;
                } catch (Exception e10) {
                    cc.n nVar25 = ag.g0.f588c;
                    ag.g0.b(e10, eVar2.f29043a + " of " + aVar4.f36411a.f29889d);
                }
                return cc.r.f5602a;
            default:
                kotlin.jvm.internal.w wVar2 = (kotlin.jvm.internal.w) obj7;
                JsonReader jsonReader2 = (JsonReader) obj6;
                kotlin.jvm.internal.a0 a0Var = (kotlin.jvm.internal.a0) obj5;
                String str4 = (String) obj;
                String[] strArr = xa.j.f36808a;
                ah.a.f(3723736645632L, strArr);
                if (kotlin.jvm.internal.l.a(str4, ah.a.f(3740916514816L, strArr))) {
                    cc.n nVar26 = ag.k.f605a;
                    wVar2.f27027a = ag.k.h(jsonReader2);
                } else if (kotlin.jvm.internal.l.a(str4, ah.a.f(3770981285888L, strArr))) {
                    a0Var.f27018a = jsonReader2.nextString();
                } else {
                    jsonReader2.skipValue();
                }
                return cc.r.f5602a;
        }
    }
}
