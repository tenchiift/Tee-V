package ah;

import android.app.Activity;
import android.os.Handler;
import android.util.JsonReader;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.StudioActivity;
import studio.scillarium.ottnavigator.ui.LauncherButtons;
import studio.scillarium.ottnavigator.ui.views.ListWDesc;
import studio.scillarium.ottnavigator.ui.views.StudioVideoView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class z3 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1134a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1135b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f1136c;

    public /* synthetic */ z3(int i10, Object obj, Object obj2) {
        this.f1134a = i10;
        this.f1135b = obj;
        this.f1136c = obj2;
    }

    @Override // pc.a
    public final Object invoke() {
        List listR0;
        int i10 = this.f1134a;
        String[] strArr = xa.k.f36809a;
        int i11 = 2;
        int i12 = 0;
        Object obj = this.f1136c;
        Object obj2 = this.f1135b;
        switch (i10) {
            case 0:
                int[] iArr = (int[]) obj;
                ((bh.a) ((pc.a) ((cc.j) dc.s.n0(((a4) obj2).f643a, sc.d.f32657a)).f5589b).invoke()).getClass();
                i12 = iArr.length >= 3 ? iArr[2] : 0;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                double dI = a4.b.i(studio.scillarium.ottnavigator.b.a.a().e(), "pref");
                if (((int) Math.sqrt(((double) i12) * dI)) != ((int) dI) && i12 != 0) {
                    e2.f761a.getClass();
                    e2.g();
                }
                break;
            case 1:
                StudioVideoView studioVideoView = (StudioVideoView) obj;
                int i13 = StudioActivity.u;
                StudioActivity.A((StudioActivity) obj2, studioVideoView, studioVideoView.getChannel(), null, 12);
                break;
            case 2:
                mg.t.a aVar = (mg.t.a) obj2;
                Set<String> set = mg.t.f28442a;
                mg.t.b(aVar.f28443a, false, new m3(4, aVar, (List) obj));
                break;
            case 3:
                kg.g3.a.c(kg.g3.f26686i, kg.g3.M1, Boolean.FALSE);
                nh.a0.a((nh.a0.a) obj2, (nh.y) obj);
                break;
            case 4:
                og.i0 i0Var = (og.i0) obj2;
                PlayerActivity.c cVar = (PlayerActivity.c) obj;
                nh.u uVar = i0Var.f29996a;
                long j = uVar.f29194f;
                String strD = uVar.d(j);
                if (strD != null) {
                    cc.n nVar = ag.g0.f588c;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    og.m0 m0Var = new og.m0(i0Var, strD, j, cVar);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(m0Var);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(m0Var, jLongValue);
                    }
                }
                break;
            case 5:
                LauncherButtons.a aVar2 = LauncherButtons.f33641f;
                String str = ((ng.c) obj2).f29019c;
                List listAsList = Arrays.asList(kg.f3.f26610f, kg.f3.f26612g, kg.f3.f26614h);
                aVar2.getClass();
                LauncherButtons.a.c((Activity) obj, str, listAsList);
                break;
            case 6:
                ((oh.b0) obj2).q((Activity) obj);
                break;
            case 7:
                oh.n1 n1Var = (oh.n1) obj2;
                cc.n nVar2 = (cc.n) obj;
                e2.f761a.getClass();
                List listJ = i0.j(e2.f765e, 5);
                ArrayList arrayList = new ArrayList();
                for (Object obj3 : listJ) {
                    ng.c cVar2 = (ng.c) obj3;
                    if (((int[]) nVar2.getValue()).length != 0) {
                        e2.f761a.getClass();
                        List listL = i0.l(e2.f765e, cVar2, false, 50);
                        if (!(listL instanceof Collection) || !listL.isEmpty()) {
                            Iterator it = listL.iterator();
                            while (it.hasNext()) {
                                if (dc.k.s(((ng.e) it.next()).f29054m, (int[]) nVar2.getValue())) {
                                }
                            }
                        }
                    }
                    arrayList.add(obj3);
                }
                ArrayList arrayList2 = new ArrayList(dc.m.O(arrayList));
                int size = arrayList.size();
                int i14 = 0;
                while (i14 < size) {
                    Object obj4 = arrayList.get(i14);
                    i14++;
                    arrayList2.add(((ng.c) obj4).p());
                }
                int size2 = arrayList2.size();
                while (i12 < size2) {
                    Object obj5 = arrayList2.get(i12);
                    i12++;
                    r rVar = (r) obj5;
                    if (kotlin.jvm.internal.l.a(rVar.f989c, Boolean.TRUE)) {
                        rVar.f989c = Boolean.FALSE;
                        cc.r rVar2 = cc.r.f5602a;
                        e2.f761a.getClass();
                        e2.f769i.m();
                    }
                }
                new oh.n1(n1Var.f30450a, null, null, n1Var.f30453d, null, 32);
                break;
            case 8:
                LauncherButtons.a aVar3 = LauncherButtons.f33641f;
                List listAsList2 = Arrays.asList(kg.f3.f26621l, kg.f3.f26623m, kg.f3.f26625n);
                aVar3.getClass();
                LauncherButtons.a.c((Activity) obj, (String) obj2, listAsList2);
                break;
            case 9:
                cc.n nVar3 = ag.g0.f588c;
                Integer num2 = -1;
                long jLongValue2 = num2.longValue();
                oh.g4 g4Var = new oh.g4((oh.d4) obj2, (jh.j) obj);
                if (jLongValue2 <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(g4Var);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(g4Var, jLongValue2);
                }
                break;
            case 10:
                ((oh.p) obj2).invoke((String) obj);
                break;
            case 11:
                sh.p3 p3Var = (sh.p3) obj2;
                cc.n nVar4 = ag.g0.f588c;
                ListWDesc listWDesc = p3Var.f33087b;
                Integer num3 = -1;
                long jLongValue3 = num3.longValue();
                sh.p3.n nVar5 = new sh.p3.n(listWDesc != null ? new WeakReference(listWDesc) : null, p3Var, obj);
                if (jLongValue3 <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(nVar5);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(nVar5, jLongValue3);
                }
                break;
            case 12:
                JsonReader jsonReader = (JsonReader) obj2;
                HashMap map = new HashMap();
                cc.n nVar6 = ag.k.f605a;
                ag.k.d(jsonReader, new hh.i(i11, jsonReader, map));
                ((vg.h0) obj).invoke(map);
                break;
            case 13:
                vh.r0 r0Var = (vh.r0) obj2;
                sh.x xVar = (sh.x) obj;
                og.a0.a aVar4 = r0Var.f35982b;
                String strD2 = aVar4.f29897m.d(a.f(10591389351936L, strArr));
                if (strD2 != null) {
                    listR0 = xc.n.W(strD2, new char[]{','}, 6);
                } else {
                    og.m mVar = aVar4.j;
                    if (mVar == null) {
                        mVar = null;
                    }
                    List<ng.e> listF = mVar.F();
                    ArrayList arrayList3 = new ArrayList();
                    Iterator<T> it2 = listF.iterator();
                    while (it2.hasNext()) {
                        ng.c cVar3 = ((ng.e) it2.next()).f29048f;
                        String str2 = cVar3 != null ? cVar3.f29018b : null;
                        if (str2 != null) {
                            arrayList3.add(str2);
                        }
                    }
                    listR0 = dc.s.r0(dc.s.x0(dc.s.A0(arrayList3)), new vh.r0.j());
                }
                xVar.b();
                cc.n nVar7 = ag.g0.f588c;
                Integer num4 = -1;
                long jLongValue4 = num4.longValue();
                vh.r0.i iVar = new vh.r0.i(listR0, r0Var);
                if (jLongValue4 <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(iVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(iVar, jLongValue4);
                }
                break;
            case 14:
                vh.r0 r0Var2 = (vh.r0) obj2;
                new sh.a3(a.f(11716670783488L, strArr), false, null, 14).q(r0Var2.f35981a, new gh.k(r0Var2, 13), new m3(10, r0Var2, obj));
                break;
            default:
                ((pc.l) obj2).invoke(((ng.c) obj).f29018b);
                break;
        }
        return cc.r.f5602a;
    }
}
