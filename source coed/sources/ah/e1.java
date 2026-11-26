package ah;

import android.util.JsonReader;
import java.io.EOFException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class e1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f757a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f758b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f759c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f760d;

    public /* synthetic */ e1(Object obj, Object obj2, Object obj3, int i10) {
        this.f757a = i10;
        this.f759c = obj;
        this.f758b = obj2;
        this.f760d = obj3;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:122:0x0285  */
    /* JADX WARN: Code duplicated, block: B:124:0x0295  */
    /* JADX WARN: Code duplicated, block: B:125:0x029b  */
    /* JADX WARN: Code duplicated, block: B:37:0x00ca  */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        Object obj2;
        int i10 = this.f757a;
        Object obj3 = this.f760d;
        Object obj4 = this.f758b;
        Object obj5 = this.f759c;
        switch (i10) {
            case 0:
                m1 m1Var = (m1) obj5;
                JsonReader jsonReader = (JsonReader) obj4;
                HashMap map = (HashMap) obj3;
                String str = (String) obj;
                switch (str) {
                    case "subTrack":
                        m1Var.f898f = Integer.valueOf(jsonReader.nextInt());
                        break;
                    case "soundSoft":
                        cc.n nVar = ag.k.f605a;
                        m1Var.f902k = Boolean.valueOf(ag.k.h(jsonReader));
                        break;
                    case "restricted":
                        cc.n nVar2 = ag.k.f605a;
                        m1Var.j = Boolean.valueOf(ag.k.h(jsonReader));
                        break;
                    case "resize":
                        m1Var.f905n = ag.h0.E(ag.k.b(jsonReader, null, null));
                        break;
                    case "id":
                        m1Var.f893a = jsonReader.nextString();
                        break;
                    case "tz":
                        m1Var.f904m = Integer.valueOf(jsonReader.nextInt());
                        break;
                    case "cnt":
                        m1Var.f911t = Integer.valueOf(jsonReader.nextInt());
                        break;
                    case "fav":
                        cc.n nVar3 = ag.k.f605a;
                        m1Var.f909r = Boolean.valueOf(ag.k.h(jsonReader));
                        break;
                    case "num":
                        m1Var.f901i = Integer.valueOf(jsonReader.nextInt());
                        break;
                    case "dup1":
                        cc.n nVar4 = ag.k.f605a;
                        m1Var.f907p = Boolean.valueOf(ag.k.h(jsonReader));
                        break;
                    case "hide":
                        cc.n nVar5 = ag.k.f605a;
                        m1Var.f910s = Boolean.valueOf(ag.k.h(jsonReader));
                        break;
                    case "name":
                        m1Var.f894b = jsonReader.nextString();
                        break;
                    case "zoom":
                        m1Var.f906o = Integer.valueOf(jsonReader.nextInt());
                        break;
                    case "category":
                        m1Var.f897e = jsonReader.nextString();
                        break;
                    case "child":
                        cc.n nVar6 = ag.k.f605a;
                        m1Var.f899g = Boolean.valueOf(ag.k.h(jsonReader));
                        break;
                    case "codec":
                        m1Var.f908q = Integer.valueOf(jsonReader.nextInt());
                        break;
                    case "order":
                        m1Var.f900h = Integer.valueOf(jsonReader.nextInt());
                        break;
                    case "audioDelay":
                        m1Var.f895c = Integer.valueOf(jsonReader.nextInt());
                        break;
                    case "audioTrack":
                        m1Var.f896d = Integer.valueOf(jsonReader.nextInt());
                        break;
                    case "logoFile":
                        m1Var.f903l = jsonReader.nextString();
                        break;
                    default:
                        i1 i1Var = (i1) ((Map) m1.f892v.getValue()).get(str);
                        if (i1Var == null) {
                            cc.n nVar7 = ag.g0.f588c;
                            jsonReader.skipValue();
                            break;
                        } else {
                            i1Var.f840c.invoke(map, jsonReader);
                            break;
                        }
                }
                break;
            case 1:
                jh.g.e eVar = (jh.g.e) obj5;
                JsonReader jsonReader2 = (JsonReader) obj4;
                jh.g gVar = (jh.g) obj3;
                String str2 = (String) obj;
                int iHashCode = str2.hashCode();
                if (iHashCode != -1034364087) {
                    if (iHashCode != -905838985) {
                        if (iHashCode == 3373707 && str2.equals("name")) {
                            eVar.f25950b = xc.n.l0(jsonReader2.nextString()).toString();
                        } else {
                            jsonReader2.skipValue();
                        }
                    } else if (str2.equals("series")) {
                        cc.n nVar8 = ag.k.f605a;
                        try {
                            jsonReader2.peek();
                            ArrayList arrayList = new ArrayList();
                            jsonReader2.beginArray();
                            while (jsonReader2.hasNext()) {
                                jh.g.a aVar = new jh.g.a();
                                cc.n nVar9 = ag.k.f605a;
                                ag.k.d(jsonReader2, new hh.i(aVar, jsonReader2, gVar, 1));
                                arrayList.add(aVar);
                            }
                            jsonReader2.endArray();
                            obj2 = arrayList;
                        } catch (EOFException unused) {
                            cc.n nVar10 = ag.g0.f588c;
                            obj2 = dc.u.f21755a;
                        }
                        eVar.f25951c = obj2;
                    } else {
                        jsonReader2.skipValue();
                    }
                } else if (str2.equals("number")) {
                    eVar.f25949a = jsonReader2.nextInt();
                } else {
                    jsonReader2.skipValue();
                }
                break;
            case 2:
                LinkedHashMap linkedHashMap = (LinkedHashMap) obj5;
                String str3 = (String) obj4;
                vh.r0 r0Var = (vh.r0) obj3;
                String str4 = (String) obj;
                a.f(11227044511744L, xa.k.f36809a);
                if (ag.h0.E(str4) == null) {
                    linkedHashMap.remove(str3);
                } else {
                    linkedHashMap.put(str3, str4);
                }
                vh.r0.d(new ig.a(8, r0Var, linkedHashMap));
                break;
            default:
                a.f(9427453214720L, xa.j.f36808a);
                ((wh.e) obj5).a(ag.h0.E((String) obj), (String) obj4, (String) obj3);
                break;
        }
        return cc.r.f5602a;
    }
}
