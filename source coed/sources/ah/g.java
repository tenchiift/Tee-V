package ah;

import android.util.JsonReader;
import android.util.JsonWriter;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import java.util.Set;
import java.util.TreeSet;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class g implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f795a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f796b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f797c;

    public /* synthetic */ g(int i10, Object obj, Object obj2) {
        this.f795a = i10;
        this.f796b = obj;
        this.f797c = obj2;
    }

    public /* synthetic */ g(vg.a1.d dVar, JsonReader jsonReader, vg.a1 a1Var) {
        this.f795a = 7;
        this.f796b = dVar;
        this.f797c = jsonReader;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:89:0x0188  */
    @Override // pc.l
    public final Object invoke(Object obj) {
        fg.c cVar;
        int iIntValue;
        int i10 = this.f795a;
        String[] strArr = xa.k.f36809a;
        int i11 = 0;
        Object next = null;
        str = null;
        str = null;
        String str = null;
        Object obj2 = this.f797c;
        Object obj3 = this.f796b;
        switch (i10) {
            case 0:
                HashMap map = (HashMap) obj3;
                TreeSet treeSet = (TreeSet) obj2;
                fg.c cVar2 = (fg.c) obj;
                if (cVar2.f22877k > 0) {
                    String lowerCase = cVar2.f22868a;
                    if (lowerCase.length() != 0) {
                        lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                    }
                    Set set = (Set) map.get(lowerCase);
                    if (set != null) {
                        Iterator it = set.iterator();
                        if (it.hasNext()) {
                            next = it.next();
                            if (it.hasNext()) {
                                fg.c cVar3 = ((cg.v.a) next).f5916f;
                                int i12 = cVar3.j == cVar2.j ? cVar3.f22877k : 0;
                                do {
                                    Object next2 = it.next();
                                    fg.c cVar4 = ((cg.v.a) next2).f5916f;
                                    int i13 = cVar4.j == cVar2.j ? cVar4.f22877k : 0;
                                    if (i12 < i13) {
                                        next = next2;
                                        i12 = i13;
                                    }
                                } while (it.hasNext());
                            }
                        }
                        cg.v.a aVar = (cg.v.a) next;
                        if (aVar != null && (cVar = aVar.f5916f) != null) {
                            i11 = cVar.f22877k;
                        }
                        if (cVar2.f22877k == i11 + 1) {
                            treeSet.add(new ng.h(cVar2));
                        }
                    }
                }
                return 1;
            case 1:
                ag.y yVar = (ag.y) obj2;
                try {
                    Object objInvoke = ((pc.l) obj3).invoke(obj);
                    if (objInvoke != null) {
                        yVar.add(objInvoke);
                    }
                    break;
                } catch (InterruptedException unused) {
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
                return cc.r.f5602a;
            case 2:
                cg.z zVar = (cg.z) obj3;
                JsonWriter jsonWriter = (JsonWriter) obj2;
                String str2 = (String) obj;
                try {
                    String strD = cg.k.d(zVar, str2);
                    String str3 = zVar.f5926a;
                    if (strD == null) {
                        return cc.r.f5602a;
                    }
                    if (!kotlin.jvm.internal.l.a(str2, "<none>")) {
                        str3 = "PS" + str2 + "/" + str3;
                    }
                    jsonWriter.name(str3);
                    jsonWriter.value(strD);
                    return cc.r.f5602a;
                } catch (Exception e11) {
                    ag.g0.b(e11, null);
                }
                break;
            case 3:
                jh.g.c cVar5 = (jh.g.c) obj3;
                JsonReader jsonReader = (JsonReader) obj2;
                if (kotlin.jvm.internal.l.a((String) obj, com.huawei.openalliance.ad.constant.w.ck)) {
                    cVar5.f25933a = xc.n.l0(jsonReader.nextString()).toString();
                } else {
                    jsonReader.skipValue();
                }
                return cc.r.f5602a;
            case 4:
                a.f(132757439119360L, strArr);
                ((d1.a) obj).l((String) obj3, (String) obj2);
                return cc.r.f5602a;
            case 5:
                vg.g0 g0Var = (vg.g0) obj3;
                String str4 = (String) obj2;
                jh.j jVar = (jh.j) obj;
                a.f(68165425954816L, strArr);
                if (jVar.f25980q != 0) {
                    return new cc.j(jVar, Boolean.FALSE);
                }
                String str5 = jVar.f25975l;
                if (str5 == null) {
                    return new cc.j(jVar, Boolean.TRUE);
                }
                return new cc.j(jVar, Boolean.valueOf(g0Var.i((String) xc.n.W(str5, new char[]{':'}, 6).get(1), a.f(68182605824000L, strArr), str4) == 0));
            case 6:
                JsonReader jsonReader2 = (JsonReader) obj3;
                wg.d dVar = (wg.d) obj2;
                a.f(67959267524608L, strArr);
                if (kotlin.jvm.internal.l.a((String) obj, a.f(67980742361088L, strArr))) {
                    cc.n nVar = ag.k.f605a;
                    ag.k.d(jsonReader2, new u2(2, jsonReader2, dVar));
                } else {
                    jsonReader2.skipValue();
                }
                return cc.r.f5602a;
            default:
                vg.a1.d dVar2 = (vg.a1.d) obj3;
                JsonReader jsonReader3 = (JsonReader) obj2;
                switch ((String) obj) {
                    case "release_date":
                        dVar2.f35535h = jsonReader3.nextString();
                        break;
                    case "rating":
                        String strE = ag.h0.E(jsonReader3.nextString());
                        if (strE != null) {
                            char cCharAt = strE.charAt(0);
                            if ('0' <= cCharAt && cCharAt < ':' && strE.length() < 10) {
                                str = strE;
                            }
                            if (str != null) {
                                dVar2.f35538l = xc.k.l(str.replace(',', '.'));
                                break;
                            }
                        }
                    case "backdrop_path":
                        dVar2.f35539m = vg.a1.b(jsonReader3);
                        break;
                    case "series_id":
                        dVar2.f35529b = jsonReader3.nextInt();
                        break;
                    case "last_modified":
                        dVar2.j = jsonReader3.nextString();
                        break;
                    case "cast":
                        dVar2.f35532e = jsonReader3.nextString();
                        break;
                    case "name":
                        dVar2.f35528a = jsonReader3.nextString();
                        break;
                    case "plot":
                        dVar2.f35531d = jsonReader3.nextString();
                        break;
                    case "tmdb":
                        dVar2.f35541o = ag.h0.E(ag.k.b(jsonReader3, null, null));
                        break;
                    case "year":
                        Integer numN = xc.k.n(10, jsonReader3.nextString());
                        if (numN != null && (iIntValue = numN.intValue()) > 0) {
                            dVar2.f35536i = Integer.valueOf(iIntValue);
                            break;
                        }
                    case "cover":
                        dVar2.f35530c = jsonReader3.nextString();
                        break;
                    case "genre":
                        dVar2.f35534g = jsonReader3.nextString();
                        break;
                    case "title":
                        String strE2 = ag.h0.E(jsonReader3.nextString());
                        if (strE2 == null) {
                            strE2 = dVar2.f35528a;
                        }
                        dVar2.f35528a = strE2;
                        break;
                    case "releaseDate":
                        dVar2.f35535h = jsonReader3.nextString();
                        break;
                    case "director":
                        dVar2.f35533f = jsonReader3.nextString();
                        break;
                    case "youtube_trailer":
                        dVar2.f35540n = ag.h0.E(jsonReader3.nextString());
                        break;
                    case "category_id":
                        dVar2.f35537k = jsonReader3.nextString();
                        break;
                    default:
                        jsonReader3.skipValue();
                        break;
                }
                return cc.r.f5602a;
        }
    }
}
