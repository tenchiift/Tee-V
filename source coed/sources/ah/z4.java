package ah;

import android.app.Activity;
import android.os.Handler;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.File;
import java.io.IOException;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.LinkedList;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import kg.f3;
import oh.h3.g;
import sh.o2;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class z4 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1137a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1138b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f1139c;

    public /* synthetic */ z4(int i10, Object obj, Object obj2) {
        this.f1137a = i10;
        this.f1138b = obj;
        this.f1139c = obj2;
    }

    @Override // pc.a
    public final Object invoke() throws IOException {
        Object obj;
        Object next;
        og.a0.a aVar;
        long j;
        int i10 = this.f1137a;
        long j10 = 0;
        int i11 = -1;
        int i12 = 0;
        int i13 = 1;
        Object obj2 = this.f1139c;
        Object obj3 = this.f1138b;
        switch (i10) {
            case 0:
                Boolean bool = (Boolean) ((pc.l) obj3).invoke((jh.j) obj2);
                bool.booleanValue();
                return bool;
            case 1:
                ag.m mVar = (ag.m) obj3;
                int iX = mVar.f608a.x();
                oe.m mVar2 = mVar.f608a;
                int iX2 = mVar2.x();
                String strC = mVar.c();
                short sF = mVar2.F();
                short sF2 = mVar2.F();
                short sF3 = ((kotlin.jvm.internal.y) obj2).f27029a >= 1 ? mVar2.F() : (short) 0;
                String strC2 = mVar.c();
                String strC3 = mVar.c();
                String strC4 = mVar.c();
                String strC5 = mVar.c();
                if (strC == null) {
                    strC = "";
                }
                return new jh.e0(strC, strC2, iX, iX2, sF, sF2, sF3, strC3, strC4, strC5);
            case 2:
                mg.o oVar = (mg.o) obj3;
                Activity activity = (Activity) obj2;
                boolean z10 = oVar.f28428a;
                if (!z10 || oVar.f28429b || oVar.f28430c) {
                    boolean z11 = vh.m1.f35931a;
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    obj = null;
                    a3.c.e(R.string.feature_requires_restart, activity, null);
                    CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
                    d1.b(new kg.m2(22));
                } else {
                    cc.n nVar = ag.g0.f588c;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    mg.k kVar = new mg.k(activity);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(kVar);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(kVar, jLongValue);
                    }
                    obj = null;
                }
                if (z10 && !studio.scillarium.ottnavigator.a.f33453f) {
                    Iterator<T> it = og.a0.f29884c.iterator();
                    do {
                        if (!it.hasNext()) {
                            next = obj;
                            break;
                        }
                        next = it.next();
                        aVar = (og.a0.a) next;
                        if (kotlin.jvm.internal.l.a(aVar.f29893h, aw.f3do)) {
                            break;
                        }
                    } while (!kotlin.jvm.internal.l.a(aVar.f29891f, aw.f3do));
                    og.a0.a aVar2 = (og.a0.a) next;
                    if (aVar2 != null) {
                        cc.n nVar2 = ag.g0.f588c;
                        Integer num2 = 2;
                        long jDoubleValue = (long) (num2.doubleValue() * 1000);
                        mg.l lVar = new mg.l(activity, aVar2);
                        if (jDoubleValue <= 0) {
                            ((Handler) ag.g0.f588c.getValue()).post(lVar);
                        } else {
                            ((Handler) ag.g0.f588c.getValue()).postDelayed(lVar, jDoubleValue);
                        }
                    }
                }
                return cc.r.f5602a;
            case 3:
                og.a0.a aVar3 = (og.a0.a) obj3;
                oh.h3 h3Var = (oh.h3) obj2;
                og.a0 a0Var = og.a0.f29882a;
                kg.g3.f26686i.getClass();
                if (a0Var.n(aVar3, kg.g3.a.f()) && aVar3.f29895k) {
                    ag.g0.d(new og.r(aVar3, i13));
                }
                cc.n nVar3 = ag.g0.f588c;
                Integer num3 = -1;
                long jLongValue2 = num3.longValue();
                oh.h3.g gVar = h3Var.new g();
                if (jLongValue2 <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(gVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(gVar, jLongValue2);
                }
                return cc.r.f5602a;
            case 4:
                qh.a aVar4 = (qh.a) obj3;
                ArrayList arrayList = (ArrayList) obj2;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_generic_list_desc);
                a.f(133161166045184L, xa.k.f36809a);
                sh.h hVar = new sh.h(string, new u1(aVar4, 11), 4);
                int size = arrayList.size();
                while (i12 < size) {
                    Object obj4 = arrayList.get(i12);
                    i12++;
                    og.v vVar = (og.v) obj4;
                    sh.h.d(hVar, vVar.b(), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new og.h0(6, aVar4, vVar), 65534);
                }
                hVar.g(aVar4.f31822a);
                return cc.r.f5602a;
            case 5:
                sh.x xVar = (sh.x) obj3;
                kg.k kVar2 = (kg.k) obj2;
                LinkedList linkedList = new LinkedList(vh.s.a());
                ArrayList arrayList2 = new ArrayList();
                LinkedHashSet linkedHashSet = new LinkedHashSet();
                while (true) {
                    File file = (File) linkedList.poll();
                    if (file == null) {
                        break;
                    }
                    if (linkedHashSet.contains(file.getPath())) {
                        j = j10;
                    } else {
                        linkedHashSet.add(file.getPath());
                        try {
                            File[] fileArrListFiles = file.listFiles();
                            if (fileArrListFiles == null) {
                                j = j10;
                            } else {
                                int length = fileArrListFiles.length;
                                int i14 = 0;
                                int i15 = 0;
                                while (i14 < length) {
                                    j = j10;
                                    try {
                                        if (vg.z.f35771c.contains("." + nc.d.x(fileArrListFiles[i14]))) {
                                            i15++;
                                        }
                                        i14++;
                                        j10 = j;
                                    } catch (Exception e10) {
                                        e = e10;
                                        ag.g0.b(e, null);
                                        j10 = j;
                                        i11 = -1;
                                    }
                                }
                                j = j10;
                                if (i15 >= 10) {
                                    arrayList2.add(file);
                                }
                            }
                            try {
                                File[] fileArrListFiles2 = file.listFiles();
                                if (fileArrListFiles2 == null) {
                                    fileArrListFiles2 = new File[0];
                                }
                                for (File file2 : fileArrListFiles2) {
                                    if (((!file2.isDirectory() || xc.n.Z(file2.getName(), '.')) ? null : file2) != null) {
                                        linkedList.add(file2);
                                    }
                                }
                            } catch (Exception e11) {
                                e = e11;
                                ag.g0.b(e, null);
                            }
                        } catch (Exception e12) {
                            e = e12;
                            j = j10;
                        }
                    }
                    j10 = j;
                    i11 = -1;
                }
                xVar.b();
                cc.n nVar4 = ag.g0.f588c;
                Activity activity2 = kVar2.f26826a;
                long jLongValue3 = Integer.valueOf(i11).longValue();
                vh.t.c cVar = new vh.t.c(activity2 != null ? new WeakReference(activity2) : null, arrayList2, kVar2);
                if (jLongValue3 <= j10) {
                    ((Handler) ag.g0.f588c.getValue()).post(cVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(cVar, jLongValue3);
                }
                return cc.r.f5602a;
            case 6:
                ((vh.r0) obj3).f((List) obj2);
                return cc.r.f5602a;
            case 7:
                final List list = (List) obj3;
                final sh.o2 o2Var = (sh.o2) obj2;
                final int iIncrementAndGet = vh.e1.f35836c.incrementAndGet();
                cc.n nVar5 = ag.g0.f588c;
                Integer num4 = 500;
                ag.g0.c(num4.longValue(), new pc.a() { // from class: vh.c1
                    /* JADX WARN: Code duplicated, block: B:7:0x002a  */
                    @Override // pc.a
                    public final Object invoke() throws InterruptedException {
                        boolean z12;
                        ag.y.a aVar5;
                        final ag.y yVar = new ag.y();
                        final boolean zA = f3.f26636x.a();
                        ah.k kVar3 = ah.k.f868a;
                        og.t tVar = new og.t(6);
                        if (f3.f26635w.a()) {
                            studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                            if (studio.scillarium.ottnavigator.b.a.a().l()) {
                                z12 = true;
                            } else {
                                z12 = false;
                            }
                        } else {
                            z12 = false;
                        }
                        final int i16 = iIncrementAndGet;
                        final List list2 = list;
                        final o2 o2Var2 = o2Var;
                        ah.k.d(kVar3, null, tVar, z12, new pc.l() { // from class: vh.d1
                            @Override // pc.l
                            public final Object invoke(Object obj5) {
                                fg.c cVar2 = (fg.c) obj5;
                                int i17 = 2;
                                if (i16 == e1.f35836c.get()) {
                                    String str = cVar2.f22868a;
                                    List list3 = list2;
                                    int iMax = Math.max(e1.a(str, list3), e1.a(cVar2.f22878l, list3));
                                    if (iMax != 1) {
                                        ag.y yVar2 = yVar;
                                        if (iMax == 2) {
                                            yVar2.add(new ng.h(cVar2));
                                        } else if (zA && e1.c(list3, cVar2)) {
                                            yVar2.add(new ng.h(cVar2));
                                        }
                                    } else {
                                        if (((Boolean) o2Var2.invoke(new ng.h(cVar2))).booleanValue()) {
                                        }
                                    }
                                    i17 = 1;
                                }
                                return Integer.valueOf(i17);
                            }
                        }, 5);
                        if (!yVar.isEmpty() && i16 == e1.f35836c.get()) {
                            Iterator it2 = yVar.iterator();
                            do {
                                aVar5 = (ag.y.a) it2;
                                if (!aVar5.hasNext()) {
                                    break;
                                }
                            } while (((Boolean) o2Var2.invoke((ng.h) aVar5.next())).booleanValue());
                        }
                        return cc.r.f5602a;
                    }
                });
                return cc.r.f5602a;
            default:
                String str = (String) obj3;
                a1 a1Var = (a1) obj2;
                if (!kotlin.jvm.internal.l.a(ag.h0.E(str), str)) {
                    return cc.r.f5602a;
                }
                wh.a.c(new t2(7, str, a1Var));
                return cc.r.f5602a;
        }
    }
}
