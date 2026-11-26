package kg;

import ah.e4;
import android.app.Activity;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.NoSuchElementException;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class b0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26518a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26519b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26520c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f26521d;

    public /* synthetic */ b0(Object obj, Object obj2, Object obj3, int i10) {
        this.f26518a = i10;
        this.f26519b = obj;
        this.f26520c = obj2;
        this.f26521d = obj3;
    }

    public /* synthetic */ b0(Object obj, Object obj2, Object obj3, int i10, boolean z10) {
        this.f26518a = i10;
        this.f26520c = obj;
        this.f26519b = obj2;
        this.f26521d = obj3;
    }

    @Override // pc.a
    public final Object invoke() {
        String str;
        int i10 = 4;
        int i11 = 14;
        int i12 = 2;
        int i13 = 0;
        switch (this.f26518a) {
            case 0:
                ArrayList arrayList = (ArrayList) this.f26519b;
                String str2 = (String) this.f26520c;
                k kVar = (k) this.f26521d;
                arrayList.remove(str2);
                g3.a.c(g3.f26686i, g3.f26714m4, ag.h0.E(dc.s.h0(arrayList, com.huawei.openalliance.ad.constant.w.aG, null, null, null, 62)));
                d0.b(kVar);
                return cc.r.f5602a;
            case 1:
                cg.z zVar = (cg.z) this.f26519b;
                Map.Entry entry = (Map.Entry) this.f26520c;
                pc.a aVar = (pc.a) this.f26521d;
                zVar.e(entry.getKey());
                if (aVar != null) {
                    aVar.invoke();
                }
                return cc.r.f5602a;
            case 2:
                mg.h hVar = (mg.h) this.f26519b;
                Activity activity = (Activity) this.f26520c;
                Integer num = 10;
                ah.e2.f(ah.e2.f761a, new mg.d((mg.n) this.f26521d, new sh.x(activity, num.longValue()), activity, hVar));
                return cc.r.f5602a;
            case 3:
                oh.u.a((ng.c) this.f26519b, (Activity) this.f26520c, (pc.a) this.f26521d);
                return cc.r.f5602a;
            case 4:
                oh.i1 i1Var = (oh.i1) this.f26520c;
                ArrayList arrayList2 = (ArrayList) this.f26519b;
                hh.v.b bVar = (hh.v.b) this.f26521d;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar2 = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_attr_epg), new ag.i(i1Var, arrayList2, bVar, i10), 4);
                sh.h.h(hVar2, i1Var.f30357b.f29045c, null, 2);
                sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_unsorted), null, null, false, false, new gg.a(12), null, null, null, null, null, false, null, null, false, new lh.f(i1Var, arrayList2, bVar, 3), 65502);
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                int size = arrayList2.size();
                int i14 = 0;
                while (true) {
                    if (i14 >= size) {
                        for (Map.Entry entry2 : dc.s.r0(linkedHashMap.entrySet(), new oh.f1(i13))) {
                            String str3 = (String) entry2.getKey();
                            sh.h.d(hVar2, str3 + "  (" + ((Number) entry2.getValue()).intValue() + ")", null, null, false, false, null, null, null, null, null, null, false, null, null, false, new oh.f(i1Var, arrayList2, bVar, str3, 1), 65534);
                        }
                        hVar2.g(i1Var.f30356a);
                        return cc.r.f5602a;
                    }
                    Object obj = arrayList2.get(i14);
                    i14++;
                    for (String str4 : (Iterable) ((hh.v.a) obj).f24132b) {
                        if (str4.length() == 0) {
                            throw new NoSuchElementException("Char sequence is empty.");
                        }
                        String strValueOf = String.valueOf(Character.toUpperCase(str4.charAt(0)));
                        Integer num2 = (Integer) linkedHashMap.get(strValueOf);
                        linkedHashMap.put(strValueOf, Integer.valueOf((num2 != null ? num2.intValue() : 0) + 1));
                    }
                }
                break;
            case 5:
                Activity activity2 = (Activity) this.f26519b;
                ng.e eVar = (ng.e) this.f26520c;
                ng.a aVar2 = (ng.a) this.f26521d;
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                new sh.a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.add_new_item), false, null, 14).q(activity2, new lh.u(activity2, eVar, aVar2, i10), new j1(activity2, eVar, aVar2, i12));
                return cc.r.f5602a;
            case 6:
                String str5 = (String) this.f26520c;
                vh.r0 r0Var = (vh.r0) this.f26519b;
                String str6 = (String) this.f26521d;
                sh.a3 a3Var = new sh.a3(str5, false, null, 14);
                sh.a3.p(a3Var, r0Var.f35982b.f29897m.d(str6), 2);
                a3Var.q(r0Var.f35981a, new ah.y0(r0Var, i11), new hh.d(5, r0Var, str6));
                return cc.r.f5602a;
            default:
                String str7 = (String) this.f26520c;
                String str8 = (String) this.f26519b;
                pc.l lVar = (pc.l) this.f26521d;
                wh.t0 t0Var = wh.a.f36431a;
                if (t0Var == null || (str = t0Var.f36539a) == null) {
                    return cc.r.f5602a;
                }
                String[] strArr = xa.j.f36808a;
                LinkedHashMap linkedHashMapH = dc.b0.h(new cc.j(ah.a.f(3427383902208L, strArr), str), new cc.j(ah.a.f(3461743640576L, strArr), str7));
                if (str8 != null) {
                    linkedHashMapH.put(ah.a.f(3483218477056L, strArr), str8);
                }
                wh.a.a(new e4(lVar, 6), new zf.a(ah.a.f(3504693313536L, strArr), ah.a.f(3539053051904L, strArr), (Map) linkedHashMapH, true));
                return cc.r.f5602a;
        }
    }
}
