package kg;

import android.app.Activity;
import android.util.JsonReader;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class r0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26896a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26897b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26898c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f26899d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f26900e;

    public /* synthetic */ r0(Object obj, Object obj2, Object obj3, Object obj4, int i10) {
        this.f26896a = i10;
        this.f26897b = obj;
        this.f26898c = obj2;
        this.f26899d = obj3;
        this.f26900e = obj4;
    }

    @Override // pc.a
    public final Object invoke() throws Throwable {
        int i10 = this.f26896a;
        int i11 = 1;
        Object obj = this.f26900e;
        Object obj2 = this.f26899d;
        Object obj3 = this.f26898c;
        Object obj4 = this.f26897b;
        switch (i10) {
            case 0:
                k kVar = (k) obj4;
                kVar.j = new jh.w(kVar, (z0) obj2, (z0) obj, i11);
                ((z0) obj3).f27001p.invoke(kVar);
                break;
            case 1:
                cc.n nVar = (cc.n) obj2;
                pc.a aVar = (pc.a) obj;
                List list = (List) nVar.getValue();
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_child_on);
                ah.a.f(126649995624448L, xa.k.f36809a);
                lh.t tVar = new lh.t((Activity) obj4, list, (lh.f) obj3, new c2(26));
                List list2 = (List) nVar.getValue();
                ArrayList arrayList = new ArrayList();
                for (Object obj5 : list2) {
                    if (kotlin.jvm.internal.l.a(((ng.e) obj5).q().f899g, Boolean.TRUE)) {
                        arrayList.add(obj5);
                    }
                }
                tVar.b(arrayList, new lh.o(aVar, i11));
                break;
            case 2:
                final JsonReader jsonReader = (JsonReader) obj4;
                ArrayList arrayList2 = (ArrayList) obj3;
                final vg.f fVar = (vg.f) obj2;
                final HashMap map = (HashMap) obj;
                final ng.e eVar = new ng.e();
                final kotlin.jvm.internal.w wVar = new kotlin.jvm.internal.w();
                cc.n nVar2 = ag.k.f605a;
                ag.k.d(jsonReader, new pc.l() { // from class: vg.e
                    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
                    /* JADX WARN: Code duplicated, block: B:45:0x0130  */
                    @Override // pc.l
                    public final Object invoke(Object obj6) throws IOException {
                        String str = (String) obj6;
                        String[] strArr = xa.k.f36809a;
                        ah.a.f(85435489452032L, strArr);
                        int iHashCode = str.hashCode();
                        JsonReader jsonReader2 = jsonReader;
                        kotlin.jvm.internal.w wVar2 = wVar;
                        f fVar2 = fVar;
                        ng.e eVar2 = eVar;
                        switch (iHashCode) {
                            case -1684475468:
                                if (!str.equals(ah.a.f(85688892522496L, strArr))) {
                                    jsonReader2.skipValue();
                                } else {
                                    int iNextInt = jsonReader2.nextInt();
                                    Integer numValueOf = iNextInt > 0 ? Integer.valueOf(iNextInt) : null;
                                    if (numValueOf != null) {
                                        int iIntValue = numValueOf.intValue();
                                        fVar2.f35752f = true;
                                        Double d10 = fVar2.f35753g;
                                        fVar2.f35753g = Double.valueOf(Math.max(d10 != null ? d10.doubleValue() : 0.0d, ((double) iIntValue) * 24.0d));
                                        eVar2.f29053l = ag.h0.r(Integer.valueOf(iIntValue));
                                    }
                                }
                                break;
                            case -748101438:
                                if (!str.equals(ah.a.f(85521388797952L, strArr))) {
                                    jsonReader2.skipValue();
                                } else if (jsonReader2.nextInt() == 1) {
                                    fVar2.f35752f = true;
                                    eVar2.f29052k = true;
                                    eVar2.b("c", fh.a.f22895i.f22898a.get(0));
                                }
                                break;
                            case -475670498:
                                if (!str.equals(ah.a.f(85581518340096L, strArr))) {
                                    jsonReader2.skipValue();
                                } else {
                                    eVar2.f29049g = jsonReader2.nextString();
                                }
                                break;
                            case 116079:
                                if (!str.equals(ah.a.f(85744727097344L, strArr))) {
                                    jsonReader2.skipValue();
                                } else {
                                    jsonReader2.nextString();
                                }
                                break;
                            case 3327403:
                                if (!str.equals(ah.a.f(85499913961472L, strArr))) {
                                    jsonReader2.skipValue();
                                } else {
                                    eVar2.f29047e = jsonReader2.nextString();
                                }
                                break;
                            case 3373707:
                                if (!str.equals(ah.a.f(85452669321216L, strArr))) {
                                    jsonReader2.skipValue();
                                } else {
                                    String strNextString = jsonReader2.nextString();
                                    eVar2.w(null, strNextString);
                                    eVar2.f29045c = strNextString;
                                }
                                break;
                            case 50511102:
                                if (!str.equals(ah.a.f(85624468013056L, strArr))) {
                                    jsonReader2.skipValue();
                                } else {
                                    eVar2.f29048f = og.m.D(Collections.singletonMap(fh.g.b.f22927g, jsonReader2.nextString()), map);
                                }
                                break;
                            case 92902992:
                                if (!str.equals(ah.a.f(85474144157696L, strArr))) {
                                    jsonReader2.skipValue();
                                } else {
                                    eVar2.f29050h = jsonReader2.nextString();
                                }
                                break;
                            case 100490289:
                                if (!str.equals(ah.a.f(85663122718720L, strArr))) {
                                    jsonReader2.skipValue();
                                } else {
                                    cc.n nVar3 = ag.k.f605a;
                                    wVar2.f27027a = !ag.k.h(jsonReader2);
                                }
                                break;
                            case 100490630:
                                if (!str.equals(ah.a.f(85555748536320L, strArr))) {
                                    jsonReader2.skipValue();
                                } else {
                                    cc.n nVar4 = ag.k.f605a;
                                    wVar2.f27027a = ag.k.h(jsonReader2);
                                }
                                break;
                            default:
                                jsonReader2.skipValue();
                                break;
                        }
                        return cc.r.f5602a;
                    }
                });
                if (!wVar.f27027a || !g3.X2.l(true)) {
                    eVar.f29057p = arrayList2.size() + 1;
                    arrayList2.add(eVar);
                }
                break;
            default:
                vg.c1 c1Var = (vg.c1) obj4;
                ng.e eVar2 = (ng.e) obj3;
                ArrayList arrayList3 = (ArrayList) obj;
                fg.c cVarC = vg.c1.c(eVar2, (JsonReader) obj2);
                if (cVarC != null) {
                    arrayList3.add(cVarC);
                    if (arrayList3.size() >= 1000) {
                        c1Var.f35580c.a(dc.s.x0(arrayList3), eVar2);
                        arrayList3.clear();
                    }
                }
                break;
        }
        return cc.r.f5602a;
    }
}
