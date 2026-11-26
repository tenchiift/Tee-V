package ah;

import android.app.Activity;
import android.os.Handler;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class t1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1021a;

    public /* synthetic */ t1(int i10) {
        this.f1021a = i10;
    }

    /* JADX WARN: Code duplicated, block: B:96:0x02d4  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean zL;
        int i10 = this.f1021a;
        String[] strArr = xa.k.f36809a;
        int i11 = 0;
        z = false;
        z = false;
        z = false;
        z = false;
        z = false;
        boolean z10 = false;
        z = false;
        boolean z11 = false;
        z = false;
        boolean z12 = false;
        z = false;
        boolean z13 = false;
        z = false;
        boolean z14 = false;
        switch (i10) {
            case 0:
                return Boolean.valueOf(((ng.e) obj).f29057p == 0);
            case 1:
                String str = (String) obj;
                String strG = cg.k.g(str);
                if (strG != null) {
                    return new cc.j(str, strG);
                }
                return null;
            case 2:
                fg.c cVar = ((q5.a) obj).f985a;
                long j = cVar.f22874g;
                long j10 = cVar.f22875h;
                cc.n nVar = ag.g0.f588c;
                long jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
                if (j <= jCurrentTimeMillis && jCurrentTimeMillis <= j10) {
                    z14 = true;
                }
                return Boolean.valueOf(z14);
            case 3:
                a.f(34862249541632L, strArr);
                return ag.h0.E((String) obj);
            case 4:
                return 49;
            case 5:
                return kg.e.d((kg.k) obj);
            case 6:
                kg.k kVar = (kg.k) obj;
                if (!kVar.f26833h) {
                    boolean z15 = kg.a.f26494a;
                    if (!kVar.f26828c) {
                        z13 = true;
                    }
                }
                return Boolean.valueOf(z13);
            case 7:
                kg.k kVar2 = (kg.k) obj;
                if (kg.v0.a.f26952p && !kVar2.f26831f) {
                    z12 = true;
                }
                return Boolean.valueOf(z12);
            case 8:
                a.f(203697413947392L, strArr);
                return 600;
            case 9:
                a.f(203216377610240L, strArr);
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.file_on_a_device);
                a.f(203233557479424L, strArr);
                return string;
            case 10:
                return 1723;
            case 11:
                kg.k kVar3 = (kg.k) obj;
                if (!kVar3.f26829d && !kVar3.f26832g) {
                    z11 = true;
                }
                return Boolean.valueOf(z11);
            case 12:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.b0.g(new cc.j("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.no)), new cc.j("0", studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_detected)), new cc.j("1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.yes)));
            case 13:
                String strC = kg.f3.G.c();
                if (strC != null) {
                    switch (strC.hashCode()) {
                        case 113668:
                            if (strC.equals("sbs")) {
                                z10 = true;
                            }
                            break;
                        case 109237997:
                            if (strC.equals("sbs_h")) {
                                z10 = true;
                            }
                            break;
                        case 109238001:
                            if (strC.equals("sbs_l")) {
                                z10 = true;
                            }
                            break;
                        case 109238008:
                            if (strC.equals("sbs_s")) {
                                z10 = true;
                            }
                            break;
                    }
                }
                return Boolean.valueOf(!z10);
            case 14:
                return 440;
            case 15:
                a.f(150538603724800L, strArr);
                Activity activity = ((kg.k) obj).f26826a;
                Boolean bool = p0.f956a;
                if (bool != null) {
                    zL = bool.booleanValue();
                } else {
                    zL = kg.g3.f26666e0.l(true);
                    p0.f956a = Boolean.valueOf(zL);
                }
                if (!zL) {
                    kg.g3.a aVar = kg.g3.f26686i;
                    kg.g3 g3Var = kg.g3.f26666e0;
                    Boolean bool2 = Boolean.TRUE;
                    kg.g3.a.c(aVar, g3Var, bool2);
                    p0.f956a = bool2;
                    cc.n nVar2 = ag.g0.f588c;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    o0 o0Var = new o0(activity);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(o0Var);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(o0Var, jLongValue);
                    }
                }
                return cc.r.f5602a;
            case 16:
                a.f(148601573474304L, strArr);
                return 764;
            case 17:
                return 354;
            case 18:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_ext_app_on_home);
            case 19:
                e2.f761a.getClass();
                e2.f766f.getClass();
                return Boolean.valueOf(studio.scillarium.ottnavigator.a.f33450c.d() != null);
            case 20:
                return new gg.a(2);
            case 21:
                bg.f.f4685g = new w(5);
                return cc.r.f5602a;
            case 22:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_section_desc);
            case 23:
                kg.k kVar4 = (kg.k) obj;
                e2.f761a.getClass();
                List listL = i0.l(e2.f765e, null, false, 51);
                ArrayList arrayList = new ArrayList(dc.m.O(listL));
                Iterator it = listL.iterator();
                while (it.hasNext()) {
                    arrayList.add(((ng.e) it.next()).q());
                }
                ArrayList arrayList2 = new ArrayList();
                int size = arrayList.size();
                int i12 = 0;
                while (i12 < size) {
                    Object obj2 = arrayList.get(i12);
                    i12++;
                    if (((m1) obj2).f900h != null) {
                        arrayList2.add(obj2);
                    }
                }
                int size2 = arrayList2.size();
                int i13 = 0;
                int i14 = 0;
                while (i14 < size2) {
                    Object obj3 = arrayList2.get(i14);
                    i14++;
                    m1 m1Var = (m1) obj3;
                    m1Var.getClass();
                    m1Var.f900h = null;
                    cc.r rVar = cc.r.f5602a;
                    e2.f761a.getClass();
                    v1 v1Var = e2.f769i;
                    v1Var.getClass();
                    cc.n nVar3 = ag.g0.f588c;
                    v1Var.f1057f.a();
                    i13++;
                }
                e2.f761a.getClass();
                List listJ = i0.j(e2.f765e, 5);
                ArrayList arrayList3 = new ArrayList(dc.m.O(listJ));
                Iterator it2 = listJ.iterator();
                while (it2.hasNext()) {
                    arrayList3.add(((ng.c) it2.next()).p());
                }
                ArrayList arrayList4 = new ArrayList();
                int size3 = arrayList3.size();
                int i15 = 0;
                while (i15 < size3) {
                    Object obj4 = arrayList3.get(i15);
                    i15++;
                    if (((r) obj4).f991e != null) {
                        arrayList4.add(obj4);
                    }
                }
                int size4 = arrayList4.size();
                while (i11 < size4) {
                    Object obj5 = arrayList4.get(i11);
                    i11++;
                    r rVar2 = (r) obj5;
                    rVar2.getClass();
                    rVar2.f991e = null;
                    cc.r rVar3 = cc.r.f5602a;
                    e2.f761a.getClass();
                    e2.f769i.m();
                    i13++;
                }
                boolean z16 = vh.m1.f35931a;
                Activity activity2 = kVar4.f26826a;
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                vh.m1.B(activity2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.channels_processed) + ": " + i13, null);
                return cc.r.f5602a;
            case 24:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.list_num_columns);
            case 25:
                return new gg.a(15);
            case 26:
                return Boolean.valueOf(kg.v0.a.f26940c);
            case 27:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                if (studio.scillarium.ottnavigator.b.a.a().l()) {
                    return null;
                }
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_premium);
            case 28:
                kg.g3.f26686i.getClass();
                Map map = (Map) kg.g3.f26750t.getValue();
                ArrayList arrayList5 = new ArrayList(map.size());
                for (Map.Entry entry : map.entrySet()) {
                    arrayList5.add(new cc.j(entry.getKey(), ((pc.a) entry.getValue()).invoke()));
                }
                return dc.b0.n(arrayList5);
            default:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return dc.s.h0(dc.k.v(new String[]{com.applovin.impl.mediation.ads.d.c(R.string.track_language_list, " (IETF BCP 47 / ISO3)"), ag.h0.E(kg.g3.f26774x1.y(true))}), "\n", null, null, null, 62);
        }
    }
}
