package hh;

import ah.e2;
import ah.i0;
import android.util.JsonReader;
import android.widget.TextView;
import java.io.IOException;
import java.io.Reader;
import java.util.ArrayList;
import kg.g3;
import oh.s2;
import vh.r0;
import vh.y0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class d implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24035a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f24036b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f24037c;

    public /* synthetic */ d(int i10, Object obj, Object obj2) {
        this.f24035a = i10;
        this.f24036b = obj;
        this.f24037c = obj2;
    }

    public /* synthetic */ d(jh.j jVar, JsonReader jsonReader, String str, String str2) {
        this.f24035a = 1;
        this.f24036b = jVar;
        this.f24037c = jsonReader;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:69:0x01ad  */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        long jMax;
        int i10 = this.f24035a;
        int i11 = 1;
        String[] strArr = xa.k.f36809a;
        Object obj2 = this.f24037c;
        Object obj3 = this.f24036b;
        switch (i10) {
            case 0:
                kotlin.jvm.internal.y yVar = (kotlin.jvm.internal.y) obj3;
                Long l10 = (Long) obj2;
                e2.f761a.getClass();
                ng.e eVarH = i0.h(e2.f765e, (String) obj);
                if (eVarH == null) {
                    yVar.f27029a++;
                    cc.n nVar = ag.g0.f588c;
                    return Long.valueOf((System.currentTimeMillis() + ag.g0.f586a) - ((long) (86400000 * ((double) 7))));
                }
                if (l10 == null) {
                    jMax = eVarH.p();
                } else {
                    long jP = eVarH.p();
                    cc.n nVar2 = ag.g0.f588c;
                    jMax = Math.max(jP, (System.currentTimeMillis() + ag.g0.f586a) - l10.longValue());
                }
                cc.n nVar3 = ag.g0.f588c;
                return Long.valueOf(jMax - ((long) (3600000 * ((double) 6))));
            case 1:
                jh.j jVar = (jh.j) obj3;
                JsonReader jsonReader = (JsonReader) obj2;
                switch ((String) obj) {
                    case "stream_url":
                        jVar.f25966b = ng.j.f29082g;
                        jVar.j = jsonReader.nextString();
                        break;
                    case "logo_30x30":
                        jVar.f25967c.f22882p = jsonReader.nextString();
                        break;
                    case "ident":
                        jsonReader.skipValue();
                        break;
                    case "title":
                        jVar.k(xc.n.l0(vh.k.b(jsonReader.nextString())).toString());
                        break;
                    case "playlist_url":
                        String strNextString = jsonReader.nextString();
                        if (kotlin.jvm.internal.l.a(strNextString, "submenu")) {
                            jVar.f25966b = ng.j.f29081f;
                            break;
                        } else {
                            jVar.f25975l = strNextString;
                            break;
                        }
                    default:
                        cc.n nVar4 = ag.g0.f588c;
                        jsonReader.skipValue();
                        break;
                }
                return cc.r.f5602a;
            case 2:
                ArrayList arrayList = (ArrayList) obj3;
                kg.k kVar = (kg.k) obj2;
                String strE = ag.h0.E((String) obj);
                if (strE != null) {
                    arrayList.add(strE);
                    g3.a.c(g3.f26686i, g3.f26714m4, ag.h0.E(dc.s.h0(arrayList, com.huawei.openalliance.ad.constant.w.aG, null, null, null, 62)));
                }
                kg.d0.b(kVar);
                return cc.r.f5602a;
            case 3:
                s2.a aVar = (s2.a) obj3;
                s2 s2Var = (s2) obj2;
                ah.a.f(135192685576192L, strArr);
                boolean zT = false;
                String strT = xc.l.t(xc.l.t(xc.l.t((String) obj, ah.a.f(135235635249152L, strArr), ah.a.f(135248520151040L, strArr), false), ah.a.f(135257110085632L, strArr), ah.a.f(135269994987520L, strArr), false), ah.a.f(135274289954816L, strArr), ah.a.f(135287174856704L, strArr), false);
                TextView textView = aVar.f30605b;
                textView.setText(strT);
                aVar.a(textView);
                s2Var.Y(true);
                try {
                    og.v vVar = s2Var.W;
                    if (vVar == null) {
                        ah.a.f(135291469824000L, strArr);
                        vVar = null;
                    }
                    String str = vVar.f30092a;
                    og.a0 a0Var = og.a0.f29882a;
                    if (kotlin.jvm.internal.l.a(str, lg.a.a(26))) {
                        zT = s2.T(s2Var, strT);
                    } else if (kotlin.jvm.internal.l.a(str, ah.a.f(135308649693184L, strArr))) {
                        s2.U(s2Var, strT);
                    }
                    if (!zT && !xc.n.J(strT)) {
                        y0.f36030a.b(strT, new ah.c0(s2Var, 5));
                    }
                    break;
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
                return cc.r.f5602a;
            case 4:
                vg.f fVar = (vg.f) obj3;
                String str2 = (String) obj2;
                ah.a.f(85409719648256L, strArr);
                cc.n nVar5 = ag.k.f605a;
                JsonReader jsonReaderE = ag.k.e((Reader) obj);
                try {
                    ag.k.d(jsonReaderE, new ah.s2(jsonReaderE, fVar, str2, i11));
                    cc.r rVar = cc.r.f5602a;
                    jsonReaderE.close();
                    return cc.r.f5602a;
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(jsonReaderE, th2);
                        throw th3;
                    }
                }
            default:
                r0 r0Var = (r0) obj3;
                og.a0.a aVar2 = r0Var.f35982b;
                String str3 = (String) obj2;
                ah.a.f(11261404250112L, strArr);
                String strE2 = ag.h0.E((String) obj);
                if (strE2 == null) {
                    aVar2.f29897m.i(str3, null);
                } else {
                    aVar2.f29897m.i(str3, strE2);
                }
                r0.d(null);
                r0Var.e();
                return cc.r.f5602a;
        }
    }
}
