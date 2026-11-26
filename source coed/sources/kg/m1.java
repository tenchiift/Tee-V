package kg;

import android.util.JsonReader;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class m1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26858a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26859b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26860c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f26861d;

    public /* synthetic */ m1(Object obj, Object obj2, Object obj3, int i10) {
        this.f26858a = i10;
        this.f26859b = obj;
        this.f26860c = obj2;
        this.f26861d = obj3;
    }

    @Override // pc.l
    public final Object invoke(Object obj) throws Throwable {
        int i10 = this.f26858a;
        Object obj2 = this.f26861d;
        Object obj3 = this.f26860c;
        Object obj4 = this.f26859b;
        switch (i10) {
            case 0:
                c3 c3Var = (c3) obj4;
                ArrayList arrayList = (ArrayList) obj3;
                k kVar = (k) obj2;
                String str = (String) obj;
                if (ag.h0.E(str) != null) {
                    c3Var.f26531b = xc.n.l0(str).toString();
                    g3.a.c(g3.f26686i, g3.f26725o4, ag.h0.E(dc.s.h0(arrayList, com.huawei.openalliance.ad.constant.w.aG, null, null, null, 62)));
                }
                n1.a(kVar);
                break;
            case 1:
                JsonReader jsonReader = (JsonReader) obj4;
                vg.c1 c1Var = (vg.c1) obj3;
                ng.e eVar = (ng.e) obj2;
                String[] strArr = xa.k.f36809a;
                ah.a.f(68753836474368L, strArr);
                if (kotlin.jvm.internal.l.a((String) obj, ah.a.f(68783901245440L, strArr))) {
                    ArrayList arrayList2 = new ArrayList(1000);
                    cc.n nVar = ag.k.f605a;
                    ag.k.g(jsonReader, new r0(c1Var, eVar, jsonReader, arrayList2, 3));
                    if (!arrayList2.isEmpty()) {
                        c1Var.f35580c.a(arrayList2, eVar);
                    }
                } else {
                    cc.n nVar2 = ag.g0.f588c;
                    xa.k.a(68839735820288L);
                    jsonReader.skipValue();
                }
                break;
            default:
                ah.a.f(9509057593344L, xa.j.f36808a);
                ((wh.e) obj4).a((String) obj3, ag.h0.E((String) obj), (String) obj2);
                break;
        }
        return cc.r.f5602a;
    }
}
