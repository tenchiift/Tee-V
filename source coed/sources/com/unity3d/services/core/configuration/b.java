package com.unity3d.services.core.configuration;

import ah.e2;
import ah.i0;
import android.app.Activity;
import cc.j;
import cg.l;
import cg.w;
import com.unity3d.ads.core.domain.HttpClientProvider;
import gc.d;
import java.util.LinkedHashMap;
import java.util.Map;
import kg.g3;
import mg.n;
import mg.r;
import ng.e;
import ng.h;
import nh.u;
import pc.p;
import vh.h0;
import xa.k;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
public final /* synthetic */ class b implements p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21213a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f21214b;

    public /* synthetic */ b(Object obj, int i10) {
        this.f21213a = i10;
        this.f21214b = obj;
    }

    public /* synthetic */ b(n nVar, r rVar) {
        this.f21213a = 1;
        this.f21214b = nVar;
    }

    /* JADX WARN: Type inference failed for: r0v23, types: [java.lang.Object, java.util.Map] */
    /* JADX WARN: Type inference failed for: r2v12, types: [java.lang.Object, java.util.Map] */
    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        Map<String, String> map;
        int i10;
        int i11 = this.f21213a;
        Object obj3 = this.f21214b;
        switch (i11) {
            case 0:
                return InitializeThread.InitializeStateDownloadWebView.lambda$execute$0((HttpClientProvider) obj3, (c0) obj, (d) obj2);
            case 1:
                n nVar = (n) obj3;
                l lVar = (l) obj;
                w wVar = (w) obj2;
                String[] strArr = k.f36809a;
                ah.a.f(416611827712L, strArr);
                ah.a.f(433791696896L, strArr);
                if (!nVar.f28425d) {
                    return null;
                }
                int iOrdinal = lVar.ordinal();
                if (iOrdinal != 10) {
                    return iOrdinal != 11 ? wVar : r.a(wVar.f5919c);
                }
                if (nVar.a()) {
                    map = wVar.f5919c;
                } else {
                    Map<String, String> map2 = wVar.f5919c;
                    LinkedHashMap linkedHashMap = new LinkedHashMap();
                    for (Map.Entry<String, String> entry : map2.entrySet()) {
                        e2.f761a.getClass();
                        if (i0.h(e2.f765e, entry.getKey()) != null) {
                            linkedHashMap.put(entry.getKey(), entry.getValue());
                        }
                    }
                    map = linkedHashMap;
                }
                return r.a(map);
            case 2:
                og.i0 i0Var = (og.i0) obj3;
                double dDoubleValue = ((Double) obj).doubleValue();
                double dDoubleValue2 = ((Double) obj2).doubleValue();
                int iT = (int) g3.f26684h3.t(true);
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                if (studio.scillarium.ottnavigator.b.a.a().l()) {
                    u uVar = i0Var.f29996a;
                    Integer num = uVar.f29190b.q().f906o;
                    if (num != null) {
                        iT = num.intValue();
                    }
                    Integer num2 = (Integer) uVar.f29190b.q().u.get("sx");
                    int iIntValue = num2 != null ? num2.intValue() : iT;
                    Integer num3 = (Integer) uVar.f29190b.q().u.get("sy");
                    if (num3 != null) {
                        iT = num3.intValue();
                    }
                    i10 = iT;
                    iT = iIntValue;
                } else {
                    i10 = iT;
                }
                if (iT != 100) {
                    dDoubleValue = (dDoubleValue * ((double) iT)) / ((double) 100);
                }
                if (i10 != 100) {
                    dDoubleValue2 = (dDoubleValue2 * ((double) i10)) / ((double) 100);
                }
                return new j(Double.valueOf(dDoubleValue), Double.valueOf(dDoubleValue2));
            case 3:
                h0.h((Activity) obj3, (e) obj, (h) obj2);
                return cc.r.f5602a;
            default:
                int I = xc.n.I((CharSequence) obj, (char[]) obj3, ((Integer) obj2).intValue(), false);
                if (I < 0) {
                    return null;
                }
                return new j(Integer.valueOf(I), 1);
        }
    }
}
