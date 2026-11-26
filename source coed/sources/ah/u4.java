package ah;

import ag.g0;
import android.util.JsonReader;
import android.util.JsonToken;
import cc.r;
import java.io.EOFException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Locale;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.w;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class u4 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1043a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1044b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f1045c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f1046d;

    public /* synthetic */ u4(Object obj, Object obj2, Object obj3, int i10) {
        this.f1043a = i10;
        this.f1044b = obj;
        this.f1045c = obj2;
        this.f1046d = obj3;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:137:0x02d6  */
    /* JADX WARN: Code duplicated, block: B:62:0x0110  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        int i10;
        int i11 = this.f1043a;
        int i12 = 1;
        Object obj2 = this.f1046d;
        Object obj3 = this.f1045c;
        Object obj4 = this.f1044b;
        switch (i11) {
            case 0:
                jh.a aVar = (jh.a) obj4;
                d5 d5Var = (d5) obj2;
                jh.j jVar = (jh.j) obj;
                jVar.f25970f = aVar.c();
                jVar.f25969e = aVar.a();
                ((kotlin.jvm.internal.y) obj3).f27029a++;
                if (!d5Var.f745f && (i10 = jVar.f25967c.f22884r) > 0) {
                    cc.n nVar = ag.g0.f588c;
                    if (androidx.appcompat.app.q.b(14, ((long) i10) * 1000) >= System.currentTimeMillis() + ag.g0.f586a) {
                        d5Var.f745f = true;
                    }
                }
                break;
            case 1:
                final gh.d dVar = (gh.d) obj4;
                final JsonReader jsonReader = (JsonReader) obj3;
                ArrayList arrayList = (ArrayList) obj2;
                final String str = (String) obj;
                final kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
                final kotlin.jvm.internal.a0 a0Var2 = new kotlin.jvm.internal.a0();
                final kotlin.jvm.internal.a0 a0Var3 = new kotlin.jvm.internal.a0();
                final kotlin.jvm.internal.w wVar = new kotlin.jvm.internal.w();
                cc.n nVar2 = ag.k.f605a;
                ag.k.d(jsonReader, new pc.l(jsonReader, a0Var, a0Var2, a0Var3, wVar, str) { // from class: gh.c

                    /* JADX INFO: renamed from: b, reason: collision with root package name */
                    public final /* synthetic */ JsonReader f23541b;

                    /* JADX INFO: renamed from: c, reason: collision with root package name */
                    public final /* synthetic */ a0 f23542c;

                    /* JADX INFO: renamed from: d, reason: collision with root package name */
                    public final /* synthetic */ a0 f23543d;

                    /* JADX INFO: renamed from: e, reason: collision with root package name */
                    public final /* synthetic */ a0 f23544e;

                    /* JADX INFO: renamed from: f, reason: collision with root package name */
                    public final /* synthetic */ w f23545f;

                    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
                    /* JADX WARN: Code duplicated, block: B:23:0x005f  */
                    /* JADX WARN: Type inference failed for: r4v4, types: [T, java.lang.String] */
                    /* JADX WARN: Type inference failed for: r4v5, types: [T, java.lang.String] */
                    /* JADX WARN: Type inference failed for: r4v6, types: [T, java.lang.String] */
                    @Override // pc.l
                    public final Object invoke(Object obj5) throws IOException {
                        JsonReader jsonReader2 = this.f23541b;
                        String strA = d.a((String) obj5, jsonReader2);
                        if (strA == null) {
                            return r.f5602a;
                        }
                        d dVar2 = this.f23540a;
                        switch (strA) {
                            case "icon":
                                cc.n nVar3 = ag.k.f605a;
                                this.f23543d.f27018a = ag.k.b(jsonReader2, strA, dVar2.f23547b);
                                break;
                            case "name":
                                cc.n nVar4 = ag.k.f605a;
                                this.f23542c.f27018a = ag.k.b(jsonReader2, strA, dVar2.f23547b);
                                break;
                            case "type":
                                cc.n nVar5 = ag.k.f605a;
                                this.f23544e.f27018a = ag.k.b(jsonReader2, strA, dVar2.f23547b);
                                break;
                            case "adult":
                                cc.n nVar6 = ag.k.f605a;
                                this.f23545f.f27027a = ag.k.h(jsonReader2);
                                break;
                            default:
                                jsonReader2.skipValue();
                                cc.n nVar7 = g0.f588c;
                                break;
                        }
                        return r.f5602a;
                    }
                });
                T t10 = a0Var.f27018a;
                Object eVar = null;
                if (t10 != 0) {
                    String str2 = (String) t10;
                    String str3 = (String) a0Var2.f27018a;
                    boolean z10 = wVar.f27027a;
                    ng.d.a aVar2 = ng.d.f29025f;
                    String lowerCase = (String) a0Var3.f27018a;
                    aVar2.getClass();
                    if (lowerCase != null) {
                        if (lowerCase.length() != 0) {
                            lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                        }
                        switch (lowerCase.hashCode()) {
                            case -677674796:
                                if (lowerCase.equals("foreign")) {
                                    eVar = ng.d.FOREIGN;
                                }
                                break;
                            case 100278:
                                if (lowerCase.equals("edu")) {
                                    eVar = ng.d.EDUCATIONAL;
                                }
                                break;
                            case 3165170:
                                if (lowerCase.equals("game")) {
                                    eVar = ng.d.GAMES;
                                }
                                break;
                            case 3377875:
                                if (lowerCase.equals("news")) {
                                    eVar = ng.d.NEWS;
                                }
                                break;
                            case 92676538:
                                if (lowerCase.equals("adult")) {
                                    eVar = ng.d.ADULT;
                                }
                                break;
                            case 94631196:
                                if (lowerCase.equals("child")) {
                                    eVar = ng.d.CHILDREN;
                                }
                                break;
                            case 104087344:
                                if (lowerCase.equals("movie")) {
                                    eVar = ng.d.MOVIES;
                                }
                                break;
                            case 104263205:
                                if (lowerCase.equals("music")) {
                                    eVar = ng.d.MUSIC;
                                }
                                break;
                            case 108270587:
                                if (lowerCase.equals("radio")) {
                                    eVar = ng.d.RADIO;
                                }
                                break;
                            case 109651828:
                                if (lowerCase.equals("sport")) {
                                    eVar = ng.d.SPORTS;
                                }
                                break;
                        }
                    }
                    eVar = new gh.e(str, str2, str3, z10, eVar);
                }
                if (eVar != null) {
                    arrayList.add(eVar);
                }
                break;
            case 2:
                jh.a0 a0Var4 = (jh.a0) obj4;
                JsonReader jsonReader2 = (JsonReader) obj3;
                jh.a0.b bVar = (jh.a0.b) obj2;
                String strA = jh.a0.a((String) obj, jsonReader2);
                if (strA != null) {
                    int i13 = 0;
                    switch (strA) {
                        case "duration":
                            bVar.f25857k = Integer.valueOf(jsonReader2.nextInt());
                            break;
                        case "trailer":
                            cc.n nVar3 = ag.k.f605a;
                            bVar.f25861o = ag.h0.E(ag.k.b(jsonReader2, strA, a0Var4.f25837k));
                            break;
                        case "poster":
                            cc.n nVar4 = ag.k.f605a;
                            bVar.f25848a = xc.n.l0(ag.k.b(jsonReader2, strA, a0Var4.f25837k)).toString();
                            break;
                        case "rating":
                            cc.n nVar5 = ag.k.f605a;
                            bVar.f25854g = xc.n.l0(ag.k.b(jsonReader2, strA, a0Var4.f25837k)).toString();
                            break;
                        case "bg":
                            cc.n nVar6 = ag.k.f605a;
                            bVar.f25849b = xc.n.l0(ag.k.b(jsonReader2, strA, a0Var4.f25837k)).toString();
                            break;
                        case "ttl":
                            bVar.f25859m = Integer.valueOf(jsonReader2.nextInt());
                            break;
                        case "cast":
                            cc.n nVar7 = ag.k.f605a;
                            bVar.f25851d = ag.k.a(jsonReader2, new cg.d(jsonReader2, strA, a0Var4));
                            break;
                        case "imdb":
                            cc.n nVar8 = ag.k.f605a;
                            bVar.f25863q = ag.h0.E(ag.k.b(jsonReader2, strA, a0Var4.f25837k));
                            break;
                        case "plot":
                            cc.n nVar9 = ag.k.f605a;
                            bVar.f25850c = xc.n.l0(ag.k.b(jsonReader2, strA, a0Var4.f25837k)).toString();
                            break;
                        case "tmdb":
                            cc.n nVar10 = ag.k.f605a;
                            bVar.f25862p = ag.h0.E(ag.k.b(jsonReader2, strA, a0Var4.f25837k));
                            break;
                        case "year":
                            bVar.f25855h = Integer.valueOf(jsonReader2.nextInt());
                            break;
                        case "added":
                            bVar.j = Integer.valueOf(jsonReader2.nextInt());
                            break;
                        case "adult":
                            cc.n nVar11 = ag.k.f605a;
                            bVar.f25858l = Boolean.valueOf(ag.k.h(jsonReader2));
                            break;
                        case "genre":
                            cc.n nVar12 = ag.k.f605a;
                            bVar.f25856i = ag.k.a(jsonReader2, new x2(jsonReader2, strA, a0Var4, i12));
                            break;
                        case "director":
                            cc.n nVar13 = ag.k.f605a;
                            bVar.f25852e = ag.k.a(jsonReader2, new jh.v(jsonReader2, strA, a0Var4, i13));
                            break;
                        case "country":
                            cc.n nVar14 = ag.k.f605a;
                            bVar.f25853f = ag.k.a(jsonReader2, new jh.w(jsonReader2, strA, a0Var4, i13));
                            break;
                        case "backdrop":
                            cc.n nVar15 = ag.k.f605a;
                            bVar.f25860n = ag.h0.E(ag.k.b(jsonReader2, strA, a0Var4.f25837k));
                            break;
                        default:
                            cc.n nVar16 = ag.g0.f588c;
                            jsonReader2.skipValue();
                            break;
                    }
                }
                break;
            default:
                og.a0.a aVar3 = (og.a0.a) obj4;
                JsonReader jsonReader3 = (JsonReader) obj3;
                kotlin.jvm.internal.z zVar = (kotlin.jvm.internal.z) obj2;
                switch ((String) obj) {
                    case "active":
                        cc.n nVar17 = ag.k.f605a;
                        aVar3.f29895k = ag.k.h(jsonReader3);
                        break;
                    case "server":
                        aVar3.f29894i = jsonReader3.nextString();
                        break;
                    case "id":
                        aVar3.f29886a = jsonReader3.nextInt();
                        break;
                    case "url":
                        aVar3.f29890e = jsonReader3.nextString();
                        break;
                    case "name":
                        aVar3.f29889d = jsonReader3.nextString();
                        break;
                    case "pass":
                        aVar3.f29892g = jsonReader3.nextString();
                        break;
                    case "type":
                        aVar3.f29888c = jsonReader3.nextString();
                        break;
                    case "added":
                        zVar.f27030a = ((long) (jsonReader3.nextInt() + 1562871850)) * 1000;
                        break;
                    case "attrs":
                        cc.n nVar18 = ag.k.f605a;
                        try {
                            if (jsonReader3.peek() != JsonToken.BEGIN_OBJECT) {
                                cc.n nVar19 = ag.g0.f588c;
                                jsonReader3.skipValue();
                                break;
                            } else {
                                jsonReader3.beginObject();
                                while (jsonReader3.hasNext()) {
                                    String strNextName = jsonReader3.nextName();
                                    if (jsonReader3.peek() == JsonToken.NULL) {
                                        jsonReader3.nextNull();
                                    } else {
                                        aVar3.f29897m.i(strNextName, jsonReader3.nextString());
                                        cc.r rVar = cc.r.f5602a;
                                    }
                                }
                                jsonReader3.endObject();
                                break;
                            }
                        } catch (EOFException unused) {
                            cc.n nVar20 = ag.g0.f588c;
                            break;
                        }
                    case "login":
                        aVar3.f29891f = jsonReader3.nextString();
                        break;
                    case "token":
                        aVar3.f29893h = jsonReader3.nextString();
                        break;
                    default:
                        cc.n nVar21 = ag.g0.f588c;
                        jsonReader3.skipValue();
                        break;
                }
                break;
        }
        return cc.r.f5602a;
    }
}
