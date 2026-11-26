package lh;

import ag.g0;
import ah.b5;
import ah.d1;
import ah.d5;
import ah.e2;
import ah.i0;
import ah.i5;
import ah.k4;
import ah.l4;
import ah.m1;
import ah.m2;
import ah.r0;
import ah.u3;
import ah.v0;
import ah.v1;
import android.app.Activity;
import android.os.Handler;
import com.huawei.hms.framework.common.NetworkUtil;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentSkipListSet;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.atomic.AtomicInteger;
import kg.g3;
import lh.t.a;
import oh.c1;
import oh.m3;
import oh.p3;
import oh.r1;
import sh.h2;
import sh.o0;
import sh.o2;
import sh.q1;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import vh.e1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class r implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f27957a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f27958b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f27959c;

    public /* synthetic */ r(int i10, Object obj, Object obj2) {
        this.f27957a = i10;
        this.f27958b = obj;
        this.f27959c = obj2;
    }

    /* JADX WARN: Code duplicated, block: B:38:0x012c  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.a
    public final Object invoke() throws InterruptedException, IOException {
        boolean z10;
        boolean z11;
        int i10 = this.f27957a;
        int i11 = 11;
        int i12 = 3;
        int i13 = 1;
        int i14 = 0;
        Object obj = this.f27959c;
        Object obj2 = this.f27958b;
        switch (i10) {
            case 0:
                t tVar = (t) obj2;
                LinkedHashSet<T> linkedHashSet = tVar.f27966e;
                List listX0 = dc.s.x0(linkedHashSet);
                linkedHashSet.clear();
                dc.p.Q(linkedHashSet, wc.q.B(new dc.r(tVar.f27963b), new k4(listX0, i12)));
                cc.n nVar = g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                t.a aVar = tVar.new a((pc.p) obj);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(aVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(aVar, jLongValue);
                }
                break;
            case 1:
                nh.u uVar = (nh.u) obj2;
                ch.m mVar = (ch.m) obj;
                ng.e eVar = uVar.f29190b;
                fg.c cVarM = uVar.m(false);
                nh.h hVar = uVar.f29199l;
                fg.c cVar = hVar.f29133a;
                if (cVar != null && cVarM != null && kotlin.jvm.internal.l.a(cVar.f22868a, cVarM.f22868a) && cVar.j == cVarM.j && cVar.f22877k == cVarM.f22877k && cVar.f22879m == cVarM.f22879m && kotlin.jvm.internal.l.a(cVar.f22878l, cVarM.f22878l)) {
                    hVar.f29134b++;
                    cc.n nVar2 = g0.f588c;
                    Integer num2 = -1;
                    long jLongValue2 = num2.longValue();
                    nh.g gVar = new nh.g(hVar, uVar);
                    if (jLongValue2 <= 0) {
                        ((Handler) g0.f588c.getValue()).post(gVar);
                    } else {
                        ((Handler) g0.f588c.getValue()).postDelayed(gVar, jLongValue2);
                    }
                } else {
                    uVar.f29199l = new nh.h(cVarM);
                    if (cVarM != null && cVar != null) {
                        mVar.invoke(cVarM);
                    }
                }
                break;
            case 2:
                pc.a aVar2 = (pc.a) obj2;
                List<ng.e> list = (List) ((cc.n) obj).getValue();
                ArrayList arrayList = new ArrayList();
                for (ng.e eVar2 : list) {
                    r0.b bVar = r0.f995a;
                    List listC = r0.c(eVar2);
                    if (listC == null) {
                        listC = Collections.singletonList(eVar2);
                    }
                    dc.p.P(listC, arrayList);
                }
                Set setA0 = dc.s.A0(arrayList);
                e2.f761a.getClass();
                v1 v1Var = e2.f769i;
                List listX1 = dc.s.x0(setA0);
                ag.z<String, m1> zVar = v1Var.f1053b;
                List list2 = listX1;
                ArrayList arrayList2 = new ArrayList(dc.m.O(list2));
                Iterator it = list2.iterator();
                while (it.hasNext()) {
                    arrayList2.add(((ng.e) it.next()).f29043a);
                }
                zVar.h(arrayList2);
                v1Var.f1057f.a();
                cc.n nVar3 = g0.f588c;
                v1Var.f1056e = System.currentTimeMillis() + g0.f586a;
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                break;
            case 3:
                ArrayList arrayList3 = new ArrayList();
                e2.f761a.getClass();
                e2.f765e.i(null, new ch.h(arrayList3, i12));
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                ((oh.b0) obj2).p((Activity) obj, a9.b.c(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_channels), "/", studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_status_hidden)), dc.s.r0(arrayList3, new i5(1)));
                break;
            case 4:
                p3 p3Var = (p3) obj2;
                ng.c cVar2 = (ng.c) obj;
                cc.n nVar4 = ng.b.f29012a;
                Activity activity = p3Var.f30528a;
                if (!ng.b.a(4, activity, cVar2, new m2(p3Var, i11), new gh.h(p3Var, 7))) {
                    g0.d(new m3(cVar2, new sh.x(activity), p3Var, null == true ? 1 : 0));
                }
                break;
            case 5:
                sh.a aVar3 = (sh.a) obj2;
                Activity activity2 = (Activity) obj;
                og.a0 a0Var = og.a0.f29882a;
                boolean zE = og.a0.e();
                List<og.a0.a> list3 = og.a0.f29884c;
                og.a0.a aVar4 = aVar3.f32671e;
                og.v vVar = aVar3.f32673g;
                boolean zContains = list3.contains(aVar4);
                boolean z12 = aVar4.f29895k;
                boolean z13 = !z12 && zContains;
                boolean z14 = z12 && !zContains;
                if (z12) {
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    if (!studio.scillarium.ottnavigator.b.a.a().l()) {
                        List<og.a0.a> list4 = og.a0.f29884c;
                        ArrayList arrayList4 = new ArrayList();
                        for (Object obj3 : list4) {
                            if (!kotlin.jvm.internal.l.a((og.a0.a) obj3, aVar4)) {
                                arrayList4.add(obj3);
                            }
                        }
                        int size = arrayList4.size();
                        boolean z15 = false;
                        int i15 = 0;
                        while (i15 < size) {
                            Object obj4 = arrayList4.get(i15);
                            i15++;
                            og.a0.a aVar5 = (og.a0.a) obj4;
                            aVar5.f29895k = false;
                            g0.d(new u3(aVar5, i11));
                            z15 = true;
                        }
                        if (z15) {
                            boolean z16 = vh.m1.f35931a;
                            studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                            a3.c.e(R.string.only_1_active, activity2, null);
                        }
                    }
                }
                og.a0 a0Var2 = og.a0.f29882a;
                og.a0.m(aVar4);
                g3.f26686i.getClass();
                a0Var2.o(aVar4, g3.a.f());
                if (z13) {
                    e2 e2Var = e2.f761a;
                    e2Var.getClass();
                    e2.f765e.o(aVar4);
                    d5 d5Var = e2.f768h;
                    d5Var.getClass();
                    e2.f(e2Var, new l4(i14, d5Var, aVar4));
                }
                if (aVar4.f29895k) {
                    e2.f761a.getClass();
                    if (!i0.m(e2.f765e, new hh.a0(aVar3, 1), aVar3.f32672f ? null : aVar4, 1)) {
                        if (!aVar4.c()) {
                            aVar3.p(activity2.getString(R.string.settings_provider_select_error_live));
                            if (!zE) {
                                og.b0.i(vVar.f30092a, false);
                            }
                            aVar3.o(false);
                        } else {
                            String str = aVar4.f29889d;
                            studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                            aVar3.p(str + ": " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_media_library) + "!");
                        }
                    }
                }
                if (z14) {
                    e2 e2Var2 = e2.f761a;
                    e2Var2.getClass();
                    d5 d5Var2 = e2.f768h;
                    d5Var2.getClass();
                    e2.f(e2Var2, new b5(null == true ? 1 : 0, d5Var2, new jh.c(aVar4, true)));
                    if (!aVar4.c()) {
                        e2.f766f.getClass();
                        v0.n(false);
                    }
                    CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
                    z10 = true;
                    z10 = true;
                    d1.b(new r1(aVar3, true ? 1 : 0));
                    if (!zE) {
                        og.b0.i(vVar.f30092a, true);
                    }
                } else {
                    z10 = true;
                }
                if (z13) {
                    CopyOnWriteArrayList<d1.a> copyOnWriteArrayList2 = d1.f732a;
                    d1.b(new og.z(aVar3));
                }
                aVar3.o(z10);
                break;
            case 6:
                nh.u uVar2 = ((o0) obj2).f33058a;
                ng.e eVarA = fh.i.a(uVar2.f29189a, (ng.e) obj, Collections.singletonList(uVar2.f29190b));
                if (eVarA != null) {
                    ((v) uVar2.f29189a.A.getValue()).g(eVarA);
                }
                break;
            case 7:
                c1.b((ng.e) obj2, (PlayerActivity) obj, null, null, null, 28);
                break;
            case 8:
                ((q1) obj2).p((Activity) obj);
                break;
            case 9:
                h2 h2Var = (h2) obj2;
                h2Var.q((Activity) obj, h2Var.f32870e);
                break;
            case 10:
                LinkedHashMap linkedHashMap = (LinkedHashMap) obj;
                og.a0 a0Var3 = og.a0.f29882a;
                og.a0.a aVar6 = ((vg.x) obj2).f30064a;
                if (aVar6 == null) {
                    aVar6 = null;
                }
                g3.f26686i.getClass();
                a0Var3.n(aVar6, g3.a.f());
                for (Map.Entry entry : linkedHashMap.entrySet()) {
                    String str2 = (String) entry.getKey();
                    String str3 = (String) entry.getValue();
                    og.a0 a0Var4 = og.a0.f29882a;
                    og.a0.a aVar7 = new og.a0.a();
                    aVar7.f29886a = uc.j.t(sc.d.f32657a, new uc.f(1, NetworkUtil.UNAVAILABLE, 1));
                    aVar7.f29888c = lg.a.a(26);
                    aVar7.f29889d = str2;
                    aVar7.f29890e = str3;
                    if (kotlin.jvm.internal.l.a(str2, ((Map.Entry) linkedHashMap.entrySet().iterator().next()).getKey())) {
                        z11 = true;
                    } else {
                        studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                        if (studio.scillarium.ottnavigator.b.a.a().l()) {
                            z11 = true;
                        } else {
                            z11 = false;
                        }
                    }
                    aVar7.f29895k = z11;
                    g3.f26686i.getClass();
                    a0Var4.o(aVar7, g3.a.f());
                }
                e2.f761a.getClass();
                i0.m(e2.f765e, null, null, 3);
                boolean z17 = vh.m1.f35931a;
                vh.m1.B(null, dc.s.h0(linkedHashMap.keySet(), null, null, null, new cg.i(i13), 31), null);
                break;
            default:
                final List list5 = (List) obj2;
                final o2 o2Var = (o2) obj;
                AtomicInteger atomicInteger = e1.f35835b;
                final int iIncrementAndGet = atomicInteger.incrementAndGet();
                final ConcurrentSkipListSet concurrentSkipListSet = new ConcurrentSkipListSet(vh.c0.e(null));
                e2.f761a.getClass();
                e2.f765e.getClass();
                List listK = i0.k();
                LinkedHashSet linkedHashSet2 = new LinkedHashSet();
                Iterator it2 = listK.iterator();
                while (true) {
                    if (!it2.hasNext()) {
                        break;
                    }
                    ng.c cVar3 = (ng.c) it2.next();
                    if (iIncrementAndGet != atomicInteger.get()) {
                        break;
                    }
                    e2.f761a.getClass();
                    for (ng.e eVar3 : i0.l(e2.f765e, cVar3, false, 62)) {
                        if (!concurrentSkipListSet.contains(eVar3)) {
                            if (iIncrementAndGet != atomicInteger.get()) {
                                break;
                            }
                            if (e1.b(eVar3.f29045c, list5)) {
                                concurrentSkipListSet.add(eVar3);
                                if (!((Boolean) o2Var.invoke(eVar3)).booleanValue()) {
                                }
                            } else {
                                linkedHashSet2.add(eVar3);
                            }
                        }
                    }
                    break;
                }
                e2 e2Var3 = e2.f761a;
                List listX2 = dc.s.x0(linkedHashSet2);
                pc.l lVar = new pc.l() { // from class: vh.b1
                    @Override // pc.l
                    public final Object invoke(Object obj5) {
                        int i16;
                        ng.e eVar4 = (ng.e) obj5;
                        ConcurrentSkipListSet concurrentSkipListSet2 = concurrentSkipListSet;
                        if (concurrentSkipListSet2.contains(eVar4)) {
                            i16 = 1;
                        } else {
                            if (iIncrementAndGet == e1.f35835b.get()) {
                                e2.f761a.getClass();
                                ng.h hVarU = ah.i0.u(e2.f765e, eVar4, false, 0L, 6);
                                if (hVarU.x()) {
                                    hVarU = null;
                                }
                                if (hVarU != null && e1.b(hVarU.k(), list5)) {
                                    concurrentSkipListSet2.add(eVar4);
                                    if (!((Boolean) o2Var.invoke(eVar4)).booleanValue()) {
                                    }
                                }
                                i16 = 1;
                            }
                            i16 = 2;
                        }
                        return Integer.valueOf(i16);
                    }
                };
                e2Var3.getClass();
                e2.d(listX2, 2, lVar);
                break;
        }
        return cc.r.f5602a;
    }
}
