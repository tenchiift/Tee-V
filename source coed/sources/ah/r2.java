package ah;

import android.os.Build;
import android.os.Handler;
import com.ctc.wstx.cfg.XmlConsts;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import wh.k0.e;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class r2 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1001a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1002b;

    public /* synthetic */ r2(Object obj, int i10) {
        this.f1001a = i10;
        this.f1002b = obj;
    }

    public /* synthetic */ r2(th.h hVar, Object obj) {
        this.f1001a = 17;
        this.f1002b = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r9v0, types: [pc.a] */
    /* JADX WARN: Type inference failed for: r9v2 */
    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f1001a;
        int i11 = 0;
        int i12 = 4;
        int i13 = 10;
        int i14 = 1;
        nh.u uVar = 0;
        Object obj = this.f1002b;
        switch (i10) {
            case 0:
                e2.f761a.getClass();
                e2.f769i.l();
                ag.g0.d(new e(3));
                CopyOnWriteArrayList<d1.a> copyOnWriteArrayList = d1.f732a;
                d1.b(new f(i14));
                Integer num = -1;
                long jLongValue = num.longValue();
                b3.l lVar = new b3.l((pc.a) obj);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(lVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(lVar, jLongValue);
                }
                return cc.r.f5602a;
            case 1:
                ArrayList arrayList = (ArrayList) obj;
                List<og.a0.a> list = og.a0.f29884c;
                ArrayList arrayList2 = new ArrayList();
                for (Object obj2 : list) {
                    og.v vVar = ((og.a0.a) obj2).f29896l;
                    if (vVar == null) {
                        vVar = null;
                    }
                    if (!vVar.a()) {
                        arrayList2.add(obj2);
                    }
                }
                ArrayList arrayList3 = new ArrayList(dc.m.O(arrayList2));
                int size = arrayList2.size();
                int i15 = 0;
                while (i15 < size) {
                    Object obj3 = arrayList2.get(i15);
                    i15++;
                    arrayList3.add(Integer.valueOf(((og.a0.a) obj3).f29886a));
                }
                ArrayList arrayList4 = new ArrayList(arrayList3);
                int size2 = arrayList.size();
                while (i11 < size2) {
                    Object obj4 = arrayList.get(i11);
                    i11++;
                    List<Integer> list2 = ((hh.z) obj4).f24151c;
                    if (list2 != null) {
                        arrayList4.removeAll(list2);
                    }
                }
                return arrayList4;
            case 2:
                PlayerActivity playerActivity = (PlayerActivity) obj;
                nh.u uVar2 = playerActivity.f33401o;
                return new lh.v(uVar2 != null ? uVar2 : 0, playerActivity);
            case 3:
                studio.scillarium.ottnavigator.f.a aVar = ((studio.scillarium.ottnavigator.i) obj).f33616b.f33540c;
                return (aVar != null ? aVar : null).f33562a;
            case 4:
                kotlin.jvm.internal.w wVar = (kotlin.jvm.internal.w) obj;
                wVar.f27027a = !wVar.f27027a;
                return cc.r.f5602a;
            case 5:
                mg.h hVar = (mg.h) obj;
                hVar.b(hVar.f28375a, new mg.n(false, false, true, true, false, 51));
                return cc.r.f5602a;
            case 6:
                return new nh.u.b(((nh.u) obj).f29189a);
            case 7:
                return Integer.valueOf((int) ((nh.f0) obj).f29123a.getResources().getDimension(R.dimen.play_menu_cell_height));
            case 8:
                ng.e eVar = (ng.e) obj;
                m1 m1VarQ = eVar.q();
                if (!kotlin.jvm.internal.l.a(m1VarQ.j, Boolean.FALSE)) {
                    if (eVar.a("p_k") != null) {
                        m1VarQ.j = Boolean.FALSE;
                    } else {
                        m1VarQ.j = null;
                    }
                    cc.r rVar = cc.r.f5602a;
                    e2.f761a.getClass();
                    v1 v1Var = e2.f769i;
                    v1Var.getClass();
                    cc.n nVar = ag.g0.f588c;
                    v1Var.f1057f.a();
                }
                return cc.r.f5602a;
            case 9:
                return new cc.j((ng.c) obj, null);
            case 10:
                ((oh.s2) obj).Z();
                return cc.r.f5602a;
            case 11:
                og.a0.a aVar2 = (og.a0.a) obj;
                e2 e2Var = e2.f761a;
                e2Var.getClass();
                e2.f765e.o(aVar2);
                d5 d5Var = e2.f768h;
                d5Var.getClass();
                e2.f(e2Var, new l4(i11, d5Var, aVar2));
                CopyOnWriteArrayList<d1.a> copyOnWriteArrayList2 = d1.f732a;
                d1.b(new lh.m(aVar2));
                return cc.r.f5602a;
            case 12:
                e2.f761a.getClass();
                e2.f768h.I(new r4((jh.j) obj, i12));
                return cc.r.f5602a;
            case 13:
                oh.k4 k4Var = (oh.k4) obj;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar2 = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_section_desc), (pc.a) uVar, 6);
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.yes);
                kg.g3 g3Var = kg.g3.f26782y4;
                sh.h.d(hVar2, string, null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(g3Var.y(true), XmlConsts.XML_SA_YES)), false, null, null, false, new v2(k4Var, 8), 64510);
                sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_detected), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(g3Var.y(true), "auto")), false, null, null, false, new ch.f(k4Var, i13), 64510);
                sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.no), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(g3Var.y(true), XmlConsts.XML_SA_NO)), false, null, null, false, new dh.h(k4Var, i13), 64510);
                hVar2.g(k4Var.f30410a.K());
                return cc.r.f5602a;
            case 14:
                mg.s sVar = ((qh.a) obj).f31824c;
                og.a0 a0Var = og.a0.f29882a;
                sVar.invoke(og.a0.p(a.f(133066676764672L, xa.k.f36809a)));
                return cc.r.f5602a;
            case 15:
                return ((androidx.appcompat.app.w) obj).findViewById(R.id.content_wrapper);
            case 16:
                e2 e2Var2 = e2.f761a;
                e2Var2.getClass();
                p2 p2Var = e2.f764d;
                nh.u uVar3 = ((sh.q1) obj).f33159e;
                ng.e eVar2 = uVar3.f29190b;
                p2Var.getClass();
                p2.n(eVar2, 4);
                PlayerActivity playerActivity2 = uVar3.f29189a;
                boolean zG = uVar3.g();
                ng.e eVar3 = uVar3.f29190b;
                ng.h hVar3 = uVar3.f29192d;
                cc.n nVar2 = ag.g0.f588c;
                e2.f(e2Var2, new nh.r(hVar3, eVar3, zG, playerActivity2));
                uVar3.f29189a.finish();
                return cc.r.f5602a;
            case 17:
                th.h.g(((ng.e) obj).f29043a);
                return cc.r.f5602a;
            case 18:
                kg.k kVar = (kg.k) obj;
                if (Build.VERSION.SDK_INT >= 29) {
                    ag.g0.d(new b5(12, kVar, new sh.x(kVar.f26826a)));
                }
                return cc.r.f5602a;
            case 19:
                vh.r0 r0Var = (vh.r0) obj;
                ag.g0.d(new ag.a(i13, r0Var, new sh.x(r0Var.f35981a)));
                return cc.r.f5602a;
            default:
                cc.n nVar3 = ag.g0.f588c;
                Integer num2 = -1;
                long jLongValue2 = num2.longValue();
                wh.k0.e eVar4 = ((wh.k0) obj).new e();
                if (jLongValue2 <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(eVar4);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(eVar4, jLongValue2);
                }
                return cc.r.f5602a;
        }
    }
}
