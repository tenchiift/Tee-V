package jh;

import ah.d5;
import ah.e2;
import ah.e4;
import ah.m3;
import android.app.Activity;
import android.util.JsonReader;
import java.util.ArrayList;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.Semaphore;
import java.util.concurrent.atomic.AtomicInteger;
import kg.c3;
import kg.j1;
import oh.d4;
import oh.k4;
import sh.a3;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;
import studio.scillarium.ottnavigator.ui.Bread;
import vh.h0;
import wh.t0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class z implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26034a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26035b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26036c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f26037d;

    public /* synthetic */ z(Object obj, Object obj2, Object obj3, int i10) {
        this.f26034a = i10;
        this.f26035b = obj;
        this.f26036c = obj2;
        this.f26037d = obj3;
    }

    @Override // pc.a
    public final Object invoke() {
        AtomicInteger atomicInteger;
        String str;
        String str2;
        String str3 = null;
        int i10 = 0;
        switch (this.f26034a) {
            case 0:
                JsonReader jsonReader = (JsonReader) this.f26035b;
                kotlin.jvm.internal.y yVar = (kotlin.jvm.internal.y) this.f26036c;
                a0 a0Var = (a0) this.f26037d;
                a0.d dVar = new a0.d();
                cc.n nVar = ag.k.f605a;
                ag.k.d(jsonReader, new x(a0Var, jsonReader, dVar, i10));
                int i11 = yVar.f27029a + 1;
                yVar.f27029a = i11;
                if (dVar.f25877a == 0) {
                    dVar.f25877a = i11;
                }
                return dVar;
            case 1:
                c3 c3Var = (c3) this.f26035b;
                kg.k kVar = (kg.k) this.f26036c;
                ArrayList arrayList = (ArrayList) this.f26037d;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                a3 a3Var = new a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_rename), false, null, 14);
                a3.p(a3Var, c3Var.f26530a, 2);
                a3Var.q(kVar.f26826a, new kg.c0(kVar, 1), new j1(kVar, c3Var, arrayList, 0));
                return cc.r.f5602a;
            case 2:
                Activity activity = (Activity) this.f26035b;
                ng.e eVar = (ng.e) this.f26036c;
                ng.h hVar = (ng.h) this.f26037d;
                BaseTopLevelActivity baseTopLevelActivity = (BaseTopLevelActivity) activity;
                if (baseTopLevelActivity instanceof MainActivity) {
                    ng.c cVar = eVar.f29048f;
                    if (cVar != null || cVar != null) {
                        str3 = cVar.f29019c;
                    }
                    nh.u.a.a(activity, 1, eVar, hVar, new Bread(str3, eVar.f29043a), 0L, null, false, false, 1, 480);
                } else if (baseTopLevelActivity instanceof PlayerActivity) {
                    PlayerActivity playerActivity = (PlayerActivity) activity;
                    nh.u uVar = playerActivity.f33401o;
                    if (uVar == null) {
                        uVar = null;
                    }
                    if (uVar.f29190b.equals(eVar)) {
                        Semaphore semaphore = h0.f35876a;
                        nh.u uVar2 = playerActivity.f33401o;
                        h0.b(uVar2 != null ? uVar2 : null, true, 60000L);
                    } else {
                        PlayerActivity.D(playerActivity, eVar, hVar, null, 0L, 12);
                    }
                }
                return cc.r.f5602a;
            case 3:
                ph.a.a((Activity) this.f26035b, (ng.e) this.f26036c, new ng.a((pc.a) this.f26037d, 2));
                return cc.r.f5602a;
            case 4:
                d5.a aVar = (d5.a) this.f26035b;
                ConcurrentLinkedQueue concurrentLinkedQueue = aVar.f748a;
                kotlin.jvm.internal.y yVar2 = (kotlin.jvm.internal.y) this.f26036c;
                k4 k4Var = (k4) this.f26037d;
                ArrayList arrayList2 = new ArrayList();
                while (true) {
                    atomicInteger = aVar.f750c;
                    if (concurrentLinkedQueue.isEmpty() || (str = (String) concurrentLinkedQueue.poll()) == null) {
                        break;
                    }
                    arrayList2.add(str);
                }
                if (yVar2.f27029a != atomicInteger.get()) {
                    yVar2.f27029a = atomicInteger.get();
                    d4 d4Var = k4Var.f30410a;
                    e2.f761a.getClass();
                    d4.V(d4Var, e2.f768h.f741b, null, 6);
                }
                if (arrayList2.isEmpty()) {
                    return null;
                }
                return arrayList2;
            case 5:
                String str4 = (String) this.f26035b;
                String str5 = (String) this.f26036c;
                mg.c cVar2 = (mg.c) this.f26037d;
                t0 t0Var = wh.a.f36431a;
                if (t0Var == null || (str2 = t0Var.f36539a) == null) {
                    return cc.r.f5602a;
                }
                String[] strArr = xa.j.f36808a;
                wh.a.a(new e4(cVar2, 5), new zf.a(ah.a.f(3659312136192L, strArr), ah.a.f(3693671874560L, strArr), dc.b0.g(new cc.j(ah.a.f(3573412790272L, strArr), str2), new cc.j(ah.a.f(3607772528640L, strArr), str4), new cc.j(ah.a.f(3637837299712L, strArr), str5)), true));
                return cc.r.f5602a;
            default:
                JsonReader jsonReader2 = (JsonReader) this.f26035b;
                kotlin.jvm.internal.y yVar3 = (kotlin.jvm.internal.y) this.f26036c;
                String str6 = (String) this.f26037d;
                cc.n nVar2 = ag.k.f605a;
                ag.k.d(jsonReader2, new m3(jsonReader2, yVar3, str6));
                return cc.r.f5602a;
        }
    }
}
