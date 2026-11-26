package ah;

import android.util.JsonReader;
import j$.util.concurrent.ConcurrentHashMap;
import java.io.IOException;
import java.net.Proxy;
import java.util.ArrayList;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArraySet;
import okhttp3.OkHttpClient;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class n2 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f926a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f927b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f928c;

    public /* synthetic */ n2(int i10, Object obj, Object obj2) {
        this.f926a = i10;
        this.f927b = obj;
        this.f928c = obj2;
    }

    public /* synthetic */ n2(vg.a1.e eVar, JsonReader jsonReader, vg.a1 a1Var, String str) {
        this.f926a = 3;
        this.f927b = eVar;
        this.f928c = jsonReader;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:56:0x0114  */
    /* JADX WARN: Code duplicated, block: B:58:0x011e  */
    /* JADX WARN: Code duplicated, block: B:66:0x0140  */
    /* JADX WARN: Code duplicated, block: B:68:0x014a  */
    /* JADX WARN: Code duplicated, block: B:70:0x014d  */
    /* JADX WARN: Code duplicated, block: B:73:0x0158  */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        Object objPutIfAbsent;
        Integer numN;
        int i10 = this.f926a;
        int iIntValue = 0;
        String[] strArr = xa.k.f36809a;
        Object obj2 = this.f928c;
        Object obj3 = this.f927b;
        switch (i10) {
            case 0:
                cc.j jVar = (cc.j) obj2;
                OkHttpClient.Builder builder = (OkHttpClient.Builder) obj;
                builder.proxy((Proxy) obj3);
                if (jVar != null) {
                    builder.proxyAuthenticator(new o2(jVar, 0));
                }
                break;
            case 1:
                ng.c cVar = (ng.c) obj3;
                pc.a aVar = (pc.a) obj2;
                a.f(125327145697280L, strArr);
                r rVarP = cVar.p();
                e2.f761a.getClass();
                i0 i0Var = e2.f765e;
                String string = xc.n.l0((String) obj).toString();
                i0Var.getClass();
                if (!xc.n.J(string)) {
                    String lowerCase = cVar.f29018b;
                    Set<ng.e> set = (Set) i0Var.f824b.f832c.get(lowerCase.length() == 0 ? lowerCase : lowerCase.toLowerCase(Locale.getDefault()));
                    if (set != null) {
                        ng.c cVarG = i0.g(i0Var, null, string, 1);
                        if (cVarG == null) {
                            cVarG = cVar;
                        }
                        cVarG.f29018b = string;
                        i0Var.f824b.f831b.remove(lowerCase.length() == 0 ? lowerCase : lowerCase.toLowerCase(Locale.getDefault()));
                        i0Var.f824b.f831b.putIfAbsent(string.length() == 0 ? string : string.toLowerCase(Locale.getDefault()), cVarG);
                        ConcurrentHashMap<String, Set<ng.e>> concurrentHashMap = i0Var.f824b.f832c;
                        String lowerCase2 = string.length() == 0 ? string : string.toLowerCase(Locale.getDefault());
                        Object copyOnWriteArraySet = concurrentHashMap.get(lowerCase2);
                        if (copyOnWriteArraySet == null && (objPutIfAbsent = concurrentHashMap.putIfAbsent(lowerCase2, (copyOnWriteArraySet = new CopyOnWriteArraySet()))) != null) {
                            copyOnWriteArraySet = objPutIfAbsent;
                        }
                        Set set2 = (Set) copyOnWriteArraySet;
                        set2.addAll(set);
                        i0Var.f824b.f832c.put(string.length() == 0 ? string : string.toLowerCase(Locale.getDefault()), set2);
                        ConcurrentHashMap<String, Set<ng.e>> concurrentHashMap2 = i0Var.f824b.f832c;
                        if (lowerCase.length() != 0) {
                            lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                        }
                        concurrentHashMap2.remove(lowerCase);
                        for (ng.e eVar : set) {
                            eVar.f29048f = cVarG;
                            m1 m1VarQ = eVar.q();
                            m1VarQ.getClass();
                            m1VarQ.f897e = string;
                            cc.r rVar = cc.r.f5602a;
                            e2.f761a.getClass();
                            v1 v1Var = e2.f769i;
                            v1Var.getClass();
                            cc.n nVar = ag.g0.f588c;
                            v1Var.f1057f.a();
                        }
                        e2.f761a.getClass();
                        v1 v1Var2 = e2.f769i;
                        v1Var2.f1054c.i(rVarP.f987a, null);
                        rVarP.f987a = cVar.f29018b;
                        v1Var2.m();
                    }
                }
                if (aVar != null) {
                    aVar.invoke();
                }
                break;
            case 2:
                JsonReader jsonReader = (JsonReader) obj3;
                ArrayList arrayList = (ArrayList) obj2;
                String str = (String) obj;
                a.f(81282256076800L, strArr);
                if (kotlin.jvm.internal.l.a(str, a.f(81303730913280L, strArr))) {
                    cc.n nVar2 = ag.k.f605a;
                    ag.k.d(jsonReader, new sh.o3(jsonReader, str, arrayList));
                } else {
                    jsonReader.skipValue();
                }
                break;
            case 3:
                vg.a1.e eVar2 = (vg.a1.e) obj3;
                JsonReader jsonReader2 = (JsonReader) obj2;
                switch ((String) obj) {
                    case "duration":
                        String strNextString = jsonReader2.nextString();
                        String strE = ag.h0.E(xc.n.z(strNextString, ':') ? strNextString : null);
                        if (strE != null) {
                            Integer numN2 = xc.k.n(10, xc.n.e0(':', strE, strE));
                            int iIntValue2 = numN2 != null ? numN2.intValue() : 0;
                            String strJ0 = xc.n.j0(':', strE, strE);
                            Integer numN3 = xc.k.n(10, xc.n.e0(':', strJ0, strJ0));
                            int iIntValue3 = numN3 != null ? numN3.intValue() : 0;
                            if (xc.n.z(strJ0, ':') && (numN = xc.k.n(10, xc.n.h0(strJ0, ':'))) != null) {
                                iIntValue = numN.intValue();
                            }
                            int i11 = (iIntValue3 * 60) + (iIntValue * 3600) + iIntValue2;
                            if (i11 > 0) {
                                eVar2.f35550i = Integer.valueOf(i11);
                                break;
                            }
                        }
                    case "actors":
                        String strNextString2 = jsonReader2.nextString();
                        String str2 = xc.n.J(strNextString2) ? null : strNextString2;
                        if (str2 != null) {
                            eVar2.f35544c = str2;
                            break;
                        }
                    case "tmdb_id":
                        eVar2.f35551k = ag.h0.E(ag.k.b(jsonReader2, null, null));
                        break;
                    case "trailer":
                        String strE2 = ag.h0.E(jsonReader2.nextString());
                        if (strE2 != null) {
                            eVar2.f35549h = strE2;
                            break;
                        }
                    case "backdrop_path":
                        eVar2.f35548g = vg.a1.b(jsonReader2);
                        break;
                    case "movie_image":
                        eVar2.f35547f = ag.h0.E(jsonReader2.nextString());
                        break;
                    case "cast":
                        String strNextString3 = jsonReader2.nextString();
                        String str3 = xc.n.J(strNextString3) ? null : strNextString3;
                        if (str3 != null) {
                            eVar2.f35544c = str3;
                            break;
                        }
                    case "plot":
                        eVar2.f35543b = jsonReader2.nextString();
                        break;
                    case "genre":
                        eVar2.f35542a = jsonReader2.nextString();
                        break;
                    case "duration_secs":
                        Integer numN4 = xc.k.n(10, jsonReader2.nextString());
                        if (numN4 != null) {
                            Integer num = numN4.intValue() > 0 ? numN4 : null;
                            if (num != null) {
                                eVar2.f35550i = Integer.valueOf(num.intValue());
                                break;
                            }
                        }
                    case "releasedate":
                        eVar2.f35546e = jsonReader2.nextString();
                        break;
                    case "director":
                        eVar2.f35545d = jsonReader2.nextString();
                        break;
                    case "youtube_trailer":
                        String strE3 = ag.h0.E(jsonReader2.nextString());
                        if (strE3 != null) {
                            eVar2.f35549h = strE3;
                            break;
                        }
                    case "imdb_id":
                        eVar2.f35552l = ag.h0.E(ag.k.b(jsonReader2, null, null));
                        break;
                    default:
                        jsonReader2.skipValue();
                        break;
                }
                break;
            default:
                a.f(11321533792256L, strArr);
                ((sh.h.c) obj).a(!kotlin.jvm.internal.l.a(((vh.r0) obj3).f35982b.f29897m.d((String) obj2), a.f(11343008628736L, strArr)));
                break;
        }
        return cc.r.f5602a;
    }
}
