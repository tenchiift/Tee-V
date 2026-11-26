package cg;

import ag.g0;
import ag.h0;
import android.util.Base64;
import android.util.JsonReader;
import android.util.JsonWriter;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import kg.g3;
import kg.v0;
import kg.z0;
import og.b0;
import vg.c1;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5845a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5846b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f5847c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f5848d;

    public /* synthetic */ b(Object obj, Object obj2, Object obj3, int i10) {
        this.f5845a = i10;
        this.f5846b = obj;
        this.f5847c = obj2;
        this.f5848d = obj3;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:33:0x00ed  */
    @Override // pc.l
    public final Object invoke(Object obj) {
        Object objInvoke;
        String strE;
        int i10 = this.f5845a;
        String[] strArr = xa.k.f36809a;
        Object obj2 = this.f5848d;
        Object obj3 = this.f5847c;
        Object obj4 = this.f5846b;
        switch (i10) {
            case 0:
                l lVar = (l) obj4;
                com.unity3d.services.core.configuration.b bVar = (com.unity3d.services.core.configuration.b) obj3;
                JsonWriter jsonWriter = (JsonWriter) obj2;
                String str = (String) obj;
                try {
                    w wVarB = k.b(lVar, str);
                    String str2 = lVar.f5889a;
                    if (wVarB != null && (objInvoke = bVar.invoke(lVar, wVarB)) != null) {
                        if (objInvoke instanceof w) {
                            strE = h0.E(Base64.encodeToString(((w) objInvoke).a(), 0));
                            if (strE == null) {
                            }
                        } else {
                            strE = objInvoke instanceof String ? (String) objInvoke : null;
                        }
                        if (strE != null) {
                            if (!kotlin.jvm.internal.l.a(str, "<none>")) {
                                str2 = "PS" + str + "/" + str2;
                            }
                            jsonWriter.name(str2);
                            jsonWriter.value(strE);
                        }
                    }
                } catch (Exception e10) {
                    g0.b(e10, null);
                }
                break;
            case 1:
                z0 z0Var = (z0) obj4;
                kg.k kVar = (kg.k) obj3;
                z0 z0Var2 = (z0) obj2;
                String strE2 = h0.E((String) obj);
                g3.a aVar = g3.f26686i;
                g3 g3Var = z0Var.f26994h;
                g3.a.c(aVar, g3Var, strE2);
                b0.h(g3Var.f26789a);
                pc.l<kg.k, cc.r> lVar2 = z0Var.f27000o;
                if (lVar2 != null) {
                    lVar2.invoke(kVar);
                }
                v0.e(kVar, z0Var2, z0Var, null);
                break;
            case 2:
                lh.t tVar = (lh.t) obj4;
                ((sh.h.c) obj).a(tVar.f27966e.contains(obj3));
                String str3 = tVar.f27966e.size() + " / " + tVar.f27963b.size();
                sh.h.f fVar = ((sh.h) obj2).f32818p;
                TextView textView = (fVar != null ? fVar : null).f32858c;
                textView.setVisibility(h0.E(str3) == null ? 8 : 0);
                textView.setText(str3);
                break;
            case 3:
                vg.f fVar2 = (vg.f) obj4;
                JsonReader jsonReader = (JsonReader) obj3;
                String str4 = (String) obj2;
                String str5 = (String) obj;
                ah.a.f(85164906512384L, strArr);
                switch (str5.hashCode()) {
                    case -905826493:
                        if (!str5.equals(ah.a.f(85182086381568L, strArr))) {
                            jsonReader.skipValue();
                        } else {
                            fVar2.f35627x = jsonReader.nextString();
                        }
                        break;
                    case -807062458:
                        if (!str5.equals(ah.a.f(85212151152640L, strArr))) {
                            jsonReader.skipValue();
                        } else {
                            fVar2.f35626w = jsonReader.nextString();
                        }
                        break;
                    case 116939:
                        if (!str5.equals(ah.a.f(85345295138816L, strArr))) {
                            jsonReader.skipValue();
                        } else {
                            cc.n nVar = ag.k.f605a;
                            fVar2.f35628y = ag.k.h(jsonReader);
                        }
                        break;
                    case 966054973:
                        if (!str5.equals(ah.a.f(85285165596672L, strArr))) {
                            jsonReader.skipValue();
                        } else {
                            fVar2.u = a9.b.c(jsonReader.nextString(), "_", xc.n.c0('_', str4, ah.a.f(85362475008000L, strArr)));
                        }
                        break;
                    case 1725551537:
                        if (!str5.equals(ah.a.f(85246510891008L, strArr))) {
                            jsonReader.skipValue();
                        } else {
                            fVar2.f35758m = Integer.valueOf(jsonReader.nextInt());
                        }
                        break;
                    default:
                        jsonReader.skipValue();
                        break;
                }
                break;
            default:
                final JsonReader jsonReader2 = (JsonReader) obj3;
                final c1 c1Var = (c1) obj2;
                ah.a.f(68603512619008L, strArr);
                final ng.e eVar = (ng.e) ((LinkedHashMap) obj4).get((String) obj);
                if (eVar != null) {
                    final ArrayList arrayList = new ArrayList(1000);
                    cc.n nVar2 = ag.k.f605a;
                    ag.k.g(jsonReader2, new pc.a() { // from class: vg.b1
                        @Override // pc.a
                        public final Object invoke() throws Throwable {
                            ng.e eVar2 = eVar;
                            fg.c cVarC = c1.c(eVar2, jsonReader2);
                            if (cVarC != null) {
                                ArrayList arrayList2 = arrayList;
                                arrayList2.add(cVarC);
                                if (arrayList2.size() >= 1000) {
                                    c1Var.f35580c.a(dc.s.x0(arrayList2), eVar2);
                                    arrayList2.clear();
                                }
                            }
                            return cc.r.f5602a;
                        }
                    });
                    if (!arrayList.isEmpty()) {
                        c1Var.f35580c.a(arrayList, eVar);
                    }
                } else {
                    jsonReader2.skipValue();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
