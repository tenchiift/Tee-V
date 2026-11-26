package fh;

import android.app.Activity;
import com.applovin.impl.v8;
import java.net.CookieManager;
import java.net.CookiePolicy;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import kg.a2;
import kg.c2;
import kg.e2;
import kg.g3;
import kg.i2;
import kg.o1;
import kg.q1;
import kg.r1;
import kg.z0;
import kg.z1;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class e implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22915a;

    public /* synthetic */ e(int i10) {
        this.f22915a = i10;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f22915a;
        int i11 = 24;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                for (g.c cVar : g.c.f22963s) {
                    String str = cVar.f22964a;
                    if (str != null) {
                        Object arrayList = linkedHashMap.get(str);
                        if (arrayList == null) {
                            arrayList = new ArrayList();
                            linkedHashMap.put(str, arrayList);
                        }
                        ((ArrayList) arrayList).add(cVar);
                    }
                    String str2 = cVar.f22965b;
                    if (str2 != null) {
                        Object arrayList2 = linkedHashMap.get(str2);
                        if (arrayList2 == null) {
                            arrayList2 = new ArrayList();
                            linkedHashMap.put(str2, arrayList2);
                        }
                        ((ArrayList) arrayList2).add(cVar);
                    }
                }
                return linkedHashMap;
            case 1:
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                return Boolean.valueOf(g3.W0.l(true));
            case 2:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_tv_guide);
            case 3:
                return Boolean.TRUE;
            case 4:
                g3.a.b(g3.f26686i, ed.j.b());
                return cc.r.f5602a;
            case 5:
                return ah.a.f(153051159592960L, strArr);
            case 6:
                cc.n nVar = vh.p.f35950a;
                return vh.p.i() ? ah.a.f(158291019694080L, strArr) : ah.a.f(158316789497856L, strArr);
            case 7:
                cc.n nVar2 = vh.p.f35950a;
                return vh.p.i() ? ah.a.f(158776350998528L, strArr) : ah.a.f(158802120802304L, strArr);
            case 8:
                return ah.a.f(115556095098880L, strArr);
            case 9:
                int i12 = 25;
                int i13 = 28;
                return Arrays.asList(new z0(false, new c2(23), null, null, new i2(i12), null, null, null, og.h.f29949l, new z1(i11), null, null, new e2(i12), null, null, null, false, null, false, false, false, false, 8383725), new z0(false, new a2(25), null, null, new o1(i13), null, null, null, null, null, null, null, new q1(29), null, null, new r1(i13), false, null, false, false, false, false, 8351725));
            case 10:
                return Collections.singletonList(new og.v(ah.a.f(103792179675136L, strArr), ah.a.f(103843719282688L, strArr), 0, new c2(i11), 16, null, null, null, null, null, null, 131020));
            case 11:
                return new CookieManager(null, CookiePolicy.ACCEPT_ALL);
            case 12:
                return dc.s.r0(dc.s.x0(og.v.f30088p.c().values()), new qh.a.d());
            case 13:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.xt_compact_card), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.on_top), ")");
            case 14:
                return ah.a.f(45676977192960L, strArr);
            case 15:
                return ah.a.f(17630840750080L, strArr);
            default:
                return ah.a.f(17016660426752L, strArr);
        }
    }
}
