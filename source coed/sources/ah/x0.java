package ah;

import android.app.Activity;
import android.util.JsonReader;
import java.io.IOException;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class x0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1084a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1085b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f1086c;

    public /* synthetic */ x0(int i10, Object obj, Object obj2) {
        this.f1084a = i10;
        this.f1085b = obj;
        this.f1086c = obj2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v30, types: [T, java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v5, types: [java.lang.Object, java.util.Map] */
    @Override // pc.a
    public final Object invoke() {
        fg.c cVar;
        switch (this.f1084a) {
            case 0:
                ng.h hVar = (ng.h) this.f1085b;
                Long l10 = (Long) this.f1086c;
                ArrayList<nh.a0.a> arrayList = nh.a0.f29094a;
                if (hVar != null && (cVar = hVar.f29073k) != null) {
                    ArrayList<nh.a0.a> arrayList2 = new ArrayList<>(10);
                    arrayList2.add(new nh.a0.a(cVar, l10.longValue()));
                    arrayList2.addAll(dc.s.s0(nh.a0.f29094a, 9));
                    nh.a0.f29094a = arrayList2;
                    cc.n nVar = ag.g0.f588c;
                }
                return cc.r.f5602a;
            case 1:
                kg.z0 z0Var = (kg.z0) this.f1085b;
                studio.scillarium.ottnavigator.c cVar2 = (studio.scillarium.ottnavigator.c) this.f1086c;
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                z0Var.a(cVar2.K(), null);
                return cc.r.f5602a;
            case 2:
                new oh.b0(((oh.b0) this.f1085b).f30134e, null, null).q((Activity) this.f1086c);
                return cc.r.f5602a;
            case 3:
                Activity activity = (Activity) this.f1085b;
                jh.j jVar2 = (jh.j) this.f1086c;
                e2.f761a.getClass();
                d5.A(e2.f768h, activity, jVar2, 16);
                return cc.r.f5602a;
            case 4:
                sh.p3 p3Var = (sh.p3) this.f1085b;
                cc.j jVar3 = (cc.j) this.f1086c;
                sh.k3 k3Var = p3Var.f33101q;
                mh.p pVar = (mh.p) k3Var.f32950f.get(Integer.valueOf(k3Var.f32951g));
                if (pVar != null) {
                    pVar.f(jVar3, null);
                }
                return cc.r.f5602a;
            default:
                final JsonReader jsonReader = (JsonReader) this.f1085b;
                final String str = (String) this.f1086c;
                final kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
                a0Var.f27018a = a.f(712964571136L, xa.j.f36808a);
                final kotlin.jvm.internal.a0 a0Var2 = new kotlin.jvm.internal.a0();
                final kotlin.jvm.internal.y yVar = new kotlin.jvm.internal.y();
                cc.n nVar2 = ag.k.f605a;
                ag.k.d(jsonReader, new pc.l(jsonReader, a0Var2, yVar, str) { // from class: wh.u0

                    /* JADX INFO: renamed from: b, reason: collision with root package name */
                    public final /* synthetic */ JsonReader f36556b;

                    /* JADX INFO: renamed from: c, reason: collision with root package name */
                    public final /* synthetic */ kotlin.jvm.internal.a0 f36557c;

                    /* JADX INFO: renamed from: d, reason: collision with root package name */
                    public final /* synthetic */ kotlin.jvm.internal.y f36558d;

                    /* JADX WARN: Code duplicated, block: B:19:0x0066  */
                    /* JADX WARN: Type inference failed for: r5v3, types: [T, java.lang.String] */
                    /* JADX WARN: Type inference failed for: r5v8, types: [T, java.lang.String] */
                    @Override // pc.l
                    public final Object invoke(Object obj) throws IOException {
                        String str2 = (String) obj;
                        String[] strArr = xa.j.f36808a;
                        ah.a.f(523986010112L, strArr);
                        int iHashCode = str2.hashCode();
                        JsonReader jsonReader2 = this.f36556b;
                        if (iHashCode != 3355) {
                            if (iHashCode != 3373707) {
                                if (iHashCode == 3599293 && str2.equals(ah.a.f(588410519552L, strArr))) {
                                    this.f36558d.f27029a = jsonReader2.nextInt();
                                } else {
                                    cc.n nVar3 = ag.g0.f588c;
                                    xa.j.a(678604832768L);
                                    jsonReader2.skipValue();
                                }
                            } else if (str2.equals(ah.a.f(554050781184L, strArr))) {
                                this.f36557c.f27018a = ag.h0.E(jsonReader2.nextString());
                            } else {
                                cc.n nVar4 = ag.g0.f588c;
                                xa.j.a(678604832768L);
                                jsonReader2.skipValue();
                            }
                        } else if (str2.equals(ah.a.f(575525617664L, strArr))) {
                            ?? NextString = jsonReader2.nextString();
                            ah.a.f(609885356032L, strArr);
                            this.f36555a.f27018a = NextString;
                        } else {
                            cc.n nVar5 = ag.g0.f588c;
                            xa.j.a(678604832768L);
                            jsonReader2.skipValue();
                        }
                        return cc.r.f5602a;
                    }
                });
                return new wh.t0.d((String) a0Var.f27018a, (String) a0Var2.f27018a, yVar.f27029a);
        }
    }
}
