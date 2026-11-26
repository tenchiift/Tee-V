package com.unity3d.services.core.configuration;

import ag.g0;
import ah.e2;
import ah.i0;
import ah.m1;
import ah.v1;
import android.app.Activity;
import cc.j;
import cc.n;
import cc.r;
import com.unity3d.ads.core.domain.HttpClientProvider;
import gc.d;
import java.util.Collection;
import java.util.Iterator;
import java.util.concurrent.Semaphore;
import ng.c;
import ng.e;
import ng.h;
import nh.l;
import nh.u;
import pc.p;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.Bread;
import vh.h0;
import xa.k;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
public final /* synthetic */ class a implements p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21211a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f21212b;

    public /* synthetic */ a(Object obj, int i10) {
        this.f21211a = i10;
        this.f21212b = obj;
    }

    /* JADX WARN: Code duplicated, block: B:31:0x00f0  */
    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int i10 = this.f21211a;
        String str = null;
        String[] strArr = k.f36809a;
        Object obj3 = this.f21212b;
        switch (i10) {
            case 0:
                return InitializeThread.InitializeStateConfig.lambda$executeWithLoader$0((HttpClientProvider) obj3, (c0) obj, (d) obj2);
            case 1:
                Activity activity = (Activity) obj3;
                e eVar = (e) obj;
                c cVar = (c) obj2;
                ah.a.f(113318417137664L, strArr);
                ah.a.f(113331302039552L, strArr);
                if (cVar != null) {
                    str = cVar.f29019c;
                } else {
                    c cVar2 = eVar.f29048f;
                    if (cVar2 != null) {
                        str = cVar2.f29019c;
                    }
                }
                u.a.a(activity, 0, eVar, null, new Bread(str, eVar.f29043a), 0L, null, false, false, 0, 992);
                return r.f5602a;
            case 2:
                PlayerActivity playerActivity = ((l) obj3).f29141a;
                e eVar2 = (e) obj;
                h hVar = (h) obj2;
                if (hVar.u() > eVar2.p()) {
                    long jV = hVar.v();
                    n nVar = g0.f588c;
                    if (jV < System.currentTimeMillis() + g0.f586a) {
                        Semaphore semaphore = h0.f35876a;
                        h0.g(playerActivity, eVar2, hVar, eVar2.f29048f);
                    } else {
                        new sh.r(hVar, playerActivity).a();
                    }
                } else {
                    new sh.r(hVar, playerActivity).a();
                }
                return r.f5602a;
            case 3:
                pc.a aVar = (pc.a) obj3;
                Collection<e> collection = (Collection) obj2;
                ah.a.f(126014340464640L, strArr);
                ah.a.f(126048700203008L, strArr);
                for (e eVar3 : (Collection) obj) {
                    e2.f761a.getClass();
                    i0.w(e2.f765e, null, eVar3, true, 1);
                }
                for (e eVar4 : collection) {
                    e2.f761a.getClass();
                    i0.w(e2.f765e, null, eVar4, false, 1);
                }
                if (aVar != null) {
                    aVar.invoke();
                }
                return r.f5602a;
            default:
                j jVar = (j) obj3;
                ah.a.f(126817499348992L, strArr);
                ah.a.f(126851859087360L, strArr);
                Iterator it = ((Collection) obj).iterator();
                while (it.hasNext()) {
                    m1 m1VarQ = ((e) it.next()).q();
                    m1VarQ.getClass();
                    ah.a.f(126796024512512L, strArr);
                    Object obj4 = jVar.f5588a;
                    if (((Number) obj4).intValue() == 0) {
                        obj4 = null;
                    }
                    m1VarQ.f908q = (Integer) obj4;
                    r rVar = r.f5602a;
                    e2.f761a.getClass();
                    v1 v1Var = e2.f769i;
                    v1Var.getClass();
                    n nVar2 = g0.f588c;
                    v1Var.f1057f.a();
                }
                return r.f5602a;
        }
    }
}
