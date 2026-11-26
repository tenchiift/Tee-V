package ah;

import ag.h0;
import android.util.JsonReader;
import android.util.JsonToken;
import java.io.EOFException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class h4 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f817a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f818b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f819c;

    public /* synthetic */ h4(int i10, Object obj, Object obj2) {
        this.f817a = i10;
        this.f818b = obj;
        this.f819c = obj2;
    }

    public /* synthetic */ h4(vg.u0.d dVar, JsonReader jsonReader, String str) {
        this.f817a = 3;
        this.f818b = dVar;
        this.f819c = jsonReader;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:21:0x008f  */
    /* JADX WARN: Code duplicated, block: B:70:0x01a5  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        fg.c cVar;
        int i10;
        fg.c cVar2;
        int i11;
        int i12 = this.f817a;
        Object obj2 = this.f819c;
        Object obj3 = this.f818b;
        switch (i12) {
            case 0:
                jh.j jVar = (jh.j) obj3;
                ArrayList arrayList = (ArrayList) obj2;
                jh.j jVar2 = (jh.j) obj;
                if (!jVar2.f25977n && kotlin.jvm.internal.l.a(jVar2.f25967c.f22868a, jVar.f25967c.f22868a) && (i10 = (cVar = jVar2.f25967c).j) >= (i11 = (cVar2 = jVar.f25967c).j)) {
                    if (i10 != i11 || cVar.f22877k >= cVar2.f22877k) {
                        if (cVar.f22877k != cVar2.f22877k || cVar.f22879m > cVar2.f22879m) {
                            arrayList.add(jVar2);
                        }
                    }
                }
                break;
            case 1:
                jh.g.b bVar = (jh.g.b) obj3;
                JsonReader jsonReader = (JsonReader) obj2;
                if (kotlin.jvm.internal.l.a((String) obj, "url")) {
                    bVar.f25932a = xc.n.l0(jsonReader.nextString()).toString();
                } else {
                    cc.n nVar = ag.g0.f588c;
                    jsonReader.skipValue();
                }
                break;
            case 2:
                jh.j jVar3 = (jh.j) obj3;
                final JsonReader jsonReader2 = (JsonReader) obj2;
                final String str = (String) obj;
                switch (str.hashCode()) {
                    case -1867795553:
                        if (str.equals("submenu")) {
                            cc.n nVar2 = ag.k.f605a;
                            try {
                                jsonReader2.peek();
                                jsonReader2.beginArray();
                                while (jsonReader2.hasNext()) {
                                    final jh.j jVar4 = new jh.j(jVar3, ng.j.f29079d);
                                    cc.n nVar3 = ag.k.f605a;
                                    ag.k.d(jsonReader2, new pc.l() { // from class: jh.s
                                        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
                                        /* JADX WARN: Code duplicated, block: B:36:0x00b7  */
                                        @Override // pc.l
                                        public final Object invoke(Object obj4) throws IOException {
                                            String str2 = (String) obj4;
                                            j jVar5 = jVar4;
                                            JsonReader jsonReader3 = jsonReader2;
                                            switch (str2) {
                                                case "submenu":
                                                    cc.n nVar4 = ag.k.f605a;
                                                    try {
                                                        jsonReader3.peek();
                                                        jsonReader3.beginArray();
                                                        while (jsonReader3.hasNext()) {
                                                            j jVar6 = new j(jVar5, ng.j.f29079d);
                                                            cc.n nVar5 = ag.k.f605a;
                                                            ag.k.d(jsonReader3, new hh.d(jVar6, jsonReader3, str, str2));
                                                            jVar5.f25968d.add(jVar6);
                                                            cc.r rVar = cc.r.f5602a;
                                                        }
                                                        jsonReader3.endArray();
                                                        break;
                                                    } catch (EOFException unused) {
                                                        cc.n nVar6 = ag.g0.f588c;
                                                        break;
                                                    }
                                                case "stream_url":
                                                    jVar5.f25966b = ng.j.f29082g;
                                                    jVar5.j = jsonReader3.nextString();
                                                    break;
                                                case "logo_30x30":
                                                    jVar5.f25967c.f22882p = jsonReader3.nextString();
                                                    break;
                                                case "ident":
                                                    jsonReader3.skipValue();
                                                    break;
                                                case "title":
                                                    List listX = xc.n.X(vh.k.b(jsonReader3.nextString()), new String[]{"\n"}, 0, 6);
                                                    ArrayList arrayList2 = new ArrayList();
                                                    Iterator it = listX.iterator();
                                                    while (it.hasNext()) {
                                                        String strE = h0.E((String) it.next());
                                                        if (strE != null) {
                                                            arrayList2.add(strE);
                                                        }
                                                    }
                                                    jVar5.k(dc.s.h0(arrayList2, " ", null, null, null, 62));
                                                    break;
                                                case "playlist_url":
                                                    String strNextString = jsonReader3.nextString();
                                                    if (!kotlin.jvm.internal.l.a(strNextString, "submenu")) {
                                                        jVar5.f25975l = strNextString;
                                                        break;
                                                    } else {
                                                        jVar5.f25966b = ng.j.f29081f;
                                                        break;
                                                    }
                                                default:
                                                    cc.n nVar7 = ag.g0.f588c;
                                                    jsonReader3.skipValue();
                                                    break;
                                            }
                                            return cc.r.f5602a;
                                        }
                                    });
                                    jVar3.f25968d.add(jVar4);
                                    cc.r rVar = cc.r.f5602a;
                                }
                                jsonReader2.endArray();
                            } catch (EOFException unused) {
                                cc.n nVar4 = ag.g0.f588c;
                            }
                        }
                        break;
                    case -1724546052:
                        if (str.equals("description")) {
                            jVar3.f25967c.f22869b = vh.k.b(jsonReader2.nextString());
                        }
                        break;
                    case -1194425296:
                        if (str.equals("stream_url")) {
                            jVar3.f25966b = ng.j.f29082g;
                            jVar3.j = jsonReader2.nextString();
                        }
                        break;
                    case -1189657148:
                        if (str.equals("logo_30x30")) {
                            jVar3.f25967c.f22882p = jsonReader2.nextString();
                        }
                        break;
                    case 110371416:
                        if (str.equals(com.huawei.openalliance.ad.constant.w.ck)) {
                            List listX = xc.n.X(vh.k.b(jsonReader2.nextString()), new String[]{"\n"}, 0, 6);
                            ArrayList arrayList2 = new ArrayList();
                            Iterator it = listX.iterator();
                            while (it.hasNext()) {
                                String strE = ag.h0.E((String) it.next());
                                if (strE != null) {
                                    arrayList2.add(strE);
                                }
                            }
                            jVar3.k(dc.s.h0(arrayList2, " ", null, null, null, 62));
                        }
                        break;
                    case 580533634:
                        if (str.equals("playlist_url")) {
                            String strNextString = jsonReader2.nextString();
                            if (!kotlin.jvm.internal.l.a(strNextString, "submenu")) {
                                jVar3.f25975l = strNextString;
                            } else {
                                jVar3.f25966b = ng.j.f29081f;
                            }
                        }
                        break;
                    case 1557721666:
                        if (str.equals("details") && jsonReader2.peek() == JsonToken.BEGIN_OBJECT) {
                            cc.n nVar5 = ag.k.f605a;
                            ag.k.d(jsonReader2, new jh.r(jsonReader2, str, jVar3));
                        } else {
                            jsonReader2.skipValue();
                        }
                        break;
                    case 1778207702:
                        if (str.equals("search_on")) {
                            jsonReader2.nextString();
                            jVar3.f25966b = ng.j.f29089o;
                        }
                        break;
                    default:
                        jsonReader2.skipValue();
                        break;
                }
                break;
            default:
                vg.u0.d dVar = (vg.u0.d) obj3;
                JsonReader jsonReader3 = (JsonReader) obj2;
                String str2 = (String) obj;
                String[] strArr = xa.k.f36809a;
                a.f(79959406149632L, strArr);
                int iHashCode = str2.hashCode();
                if (iHashCode != 3355) {
                    if (iHashCode != 1721951965) {
                        if (iHashCode == 1721952375 && str2.equals(a.f(79980880986112L, strArr))) {
                            String strNextString2 = jsonReader3.nextString();
                            a.f(80131204841472L, strArr);
                            dVar.getClass();
                            a.f(44040594653184L, strArr);
                            dVar.f35732c = strNextString2;
                        } else {
                            jsonReader3.skipValue();
                        }
                    } else if (str2.equals(a.f(80028125626368L, strArr))) {
                        String strNextString3 = jsonReader3.nextString();
                        a.f(80199924318208L, strArr);
                        dVar.getClass();
                        a.f(44006234914816L, strArr);
                        dVar.f35731b = strNextString3;
                    } else {
                        jsonReader3.skipValue();
                    }
                } else if (str2.equals(a.f(80015240724480L, strArr))) {
                    String strNextString4 = jsonReader3.nextString();
                    a.f(80062485364736L, strArr);
                    dVar.getClass();
                    a.f(43971875176448L, strArr);
                    dVar.f35730a = strNextString4;
                } else {
                    jsonReader3.skipValue();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
