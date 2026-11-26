package jh;

import ag.h0;
import android.app.Activity;
import android.util.JsonReader;
import java.io.EOFException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class i implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25959a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Comparable f25960b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f25961c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f25962d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f25963e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ Object f25964f;

    public /* synthetic */ i(Comparable comparable, Object obj, Object obj2, Object obj3, Object obj4, int i10) {
        this.f25959a = i10;
        this.f25960b = comparable;
        this.f25961c = obj;
        this.f25962d = obj2;
        this.f25963e = obj3;
        this.f25964f = obj4;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:102:0x025c  */
    /* JADX WARN: Code duplicated, block: B:75:0x01d3  */
    /* JADX WARN: Type inference failed for: r12v33, types: [T, java.lang.String] */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        Integer numN;
        int i10 = this.f25959a;
        Object obj2 = this.f25964f;
        Object obj3 = this.f25963e;
        Object obj4 = this.f25962d;
        Object obj5 = this.f25961c;
        Comparable comparable = this.f25960b;
        switch (i10) {
            case 0:
                j jVar = (j) comparable;
                JsonReader jsonReader = (JsonReader) obj5;
                ArrayList arrayList = (ArrayList) obj4;
                com.google.android.gms.internal.cast.h hVar = (com.google.android.gms.internal.cast.h) obj3;
                kotlin.jvm.internal.a0 a0Var = (kotlin.jvm.internal.a0) obj2;
                String str = (String) obj;
                switch (str) {
                    case "description":
                        jVar.f25967c.f22869b = h0.E(jsonReader.nextString());
                        break;
                    case "actors":
                        String strE = h0.E(jsonReader.nextString());
                        if (strE != null) {
                            fg.c cVar = jVar.f25967c;
                            List listX = xc.n.X(strE, new String[]{",", "\n", "\r"}, 0, 6);
                            ArrayList arrayList2 = new ArrayList();
                            Iterator it = listX.iterator();
                            while (it.hasNext()) {
                                String strE2 = h0.E((String) it.next());
                                if (strE2 != null) {
                                    arrayList2.add(strE2);
                                }
                            }
                            cVar.f22871d = hVar.a(arrayList2);
                            break;
                        }
                    case "genres":
                        arrayList.clear();
                        cc.n nVar = ag.k.f605a;
                        try {
                            jsonReader.peek();
                            jsonReader.beginArray();
                            while (jsonReader.hasNext()) {
                                cc.n nVar2 = ag.k.f605a;
                                ag.k.d(jsonReader, new hh.p(jsonReader, str, arrayList));
                                cc.r rVar = cc.r.f5602a;
                            }
                            jsonReader.endArray();
                        } catch (EOFException unused) {
                            cc.n nVar3 = ag.g0.f588c;
                        }
                        jVar.f25967c.f22870c = hVar.a(arrayList);
                        break;
                    case "o_name":
                        jsonReader.skipValue();
                        break;
                    case "censored":
                        jVar.f25978o = Boolean.valueOf(kotlin.jvm.internal.l.a(jsonReader.nextString(), "1"));
                        break;
                    case "comments":
                    case "id":
                        jsonReader.skipValue();
                        break;
                    case "url":
                        jVar.j = h0.E(jsonReader.nextString());
                        break;
                    case "name":
                        jVar.k(jsonReader.nextString());
                        break;
                    case "year":
                        String strE3 = h0.E(jsonReader.nextString());
                        if (strE3 != null && (numN = xc.k.n(10, strE3)) != null) {
                            jVar.f25967c.f22873f = numN.intValue();
                            break;
                        }
                    case "category":
                        ?? E = h0.E(jsonReader.nextString());
                        if (E != 0) {
                            a0Var.f27018a = E;
                            break;
                        }
                    case "cover":
                        jVar.f25967c.f22882p = h0.E(jsonReader.nextString());
                        break;
                    case "director":
                        String strE4 = h0.E(jsonReader.nextString());
                        if (strE4 != null) {
                            fg.c cVar2 = jVar.f25967c;
                            List listX2 = xc.n.X(strE4, new String[]{",", "\n", "\r"}, 0, 6);
                            ArrayList arrayList3 = new ArrayList();
                            Iterator it2 = listX2.iterator();
                            while (it2.hasNext()) {
                                String strE5 = h0.E((String) it2.next());
                                if (strE5 != null) {
                                    arrayList3.add(strE5);
                                }
                            }
                            cVar2.f22872e = hVar.a(arrayList3);
                            break;
                        }
                    case "country":
                        String strE6 = h0.E(jsonReader.nextString());
                        if (strE6 != null) {
                            fg.c cVar3 = jVar.f25967c;
                            List listX3 = xc.n.X(strE6, new String[]{",", "\n", "\r"}, 0, 6);
                            ArrayList arrayList4 = new ArrayList();
                            Iterator it3 = listX3.iterator();
                            while (it3.hasNext()) {
                                String strE7 = h0.E((String) it3.next());
                                if (strE7 != null) {
                                    arrayList4.add(strE7);
                                }
                            }
                            cVar3.f22880n = hVar.a(arrayList4);
                            break;
                        }
                    default:
                        cc.n nVar4 = ag.g0.f588c;
                        jsonReader.skipValue();
                        break;
                }
                break;
            default:
                lh.f fVar = (lh.f) obj5;
                Activity activity = (Activity) obj4;
                cc.n nVar5 = (cc.n) obj3;
                final pc.a aVar = (pc.a) obj2;
                final String str2 = (String) obj;
                String[] strArr = xa.k.f36809a;
                ah.a.f(126263448567808L, strArr);
                if (!kotlin.jvm.internal.l.a(h0.E(str2), ((ng.c) comparable).f29018b)) {
                    List list = (List) nVar5.getValue();
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    studio.scillarium.ottnavigator.b.a.a().getString(R.string.channel_move_cat);
                    ah.a.f(126289218371584L, strArr);
                    xc.n.l0(str2).toString();
                    new lh.t(activity, list, fVar, new og.z(1)).b(null, new pc.p() { // from class: oh.s
                        @Override // pc.p
                        public final Object invoke(Object obj6, Object obj7) {
                            String[] strArr2 = xa.k.f36809a;
                            ah.a.f(126173254254592L, strArr2);
                            ah.a.f(126207613992960L, strArr2);
                            for (ng.e eVar : (Collection) obj6) {
                                ah.e2.f761a.getClass();
                                ah.e2.f765e.n(xc.n.l0(str2).toString(), eVar);
                            }
                            pc.a aVar2 = aVar;
                            if (aVar2 != null) {
                                aVar2.invoke();
                            }
                            return cc.r.f5602a;
                        }
                    });
                } else {
                    fVar.invoke();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
