package oh;

import android.app.Activity;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class i implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30346a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Activity f30347b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ lh.f f30348c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ cc.n f30349d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ pc.a f30350e;

    public /* synthetic */ i(Activity activity, lh.f fVar, cc.n nVar, pc.a aVar) {
        this.f30347b = activity;
        this.f30348c = fVar;
        this.f30349d = nVar;
        this.f30350e = aVar;
    }

    public /* synthetic */ i(lh.f fVar, Activity activity, pc.a aVar, cc.n nVar) {
        this.f30348c = fVar;
        this.f30347b = activity;
        this.f30350e = aVar;
        this.f30349d = nVar;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f30346a;
        final int i11 = 1;
        String[] strArr = xa.k.f36809a;
        final pc.a aVar = this.f30350e;
        final cc.n nVar = this.f30349d;
        lh.f fVar = this.f30348c;
        Activity activity = this.f30347b;
        switch (i10) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_value_to_start_from);
                ah.a.f(126718715101184L, strArr);
                sh.h hVar = new sh.h(string, fVar, 4);
                int iA = ah.s0.a(1, 9999, 50);
                if (1 <= iA) {
                    while (true) {
                        sh.h.d(hVar, String.valueOf(i11), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new pc.a() { // from class: oh.n
                            @Override // pc.a
                            public final Object invoke() {
                                ah.e2.f761a.getClass();
                                ah.v1 v1Var = ah.e2.f769i;
                                List list = (List) nVar.getValue();
                                int iC = dc.a0.c(dc.m.O(list));
                                if (iC < 16) {
                                    iC = 16;
                                }
                                LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                                int i12 = i11;
                                for (Object obj : list) {
                                    linkedHashMap.put(obj, Integer.valueOf(i12));
                                    i12++;
                                }
                                v1Var.getClass();
                                ah.e2.f761a.getClass();
                                List<ng.e> listL = ah.i0.l(ah.e2.f765e, null, false, 63);
                                ArrayList arrayList = new ArrayList();
                                for (ng.e eVar : listL) {
                                    Integer num = eVar.q().f901i;
                                    cc.j jVar = num != null ? new cc.j(num, eVar) : null;
                                    if (jVar != null) {
                                        arrayList.add(jVar);
                                    }
                                }
                                Map mapN = dc.b0.n(arrayList);
                                for (Map.Entry entry : linkedHashMap.entrySet()) {
                                    ng.e eVar2 = (ng.e) entry.getKey();
                                    int iIntValue = ((Number) entry.getValue()).intValue();
                                    ah.m1 m1VarQ = eVar2.q();
                                    m1VarQ.getClass();
                                    m1VarQ.f901i = Integer.valueOf(iIntValue);
                                    cc.r rVar = cc.r.f5602a;
                                    ah.e2.f761a.getClass();
                                    ah.v1 v1Var2 = ah.e2.f769i;
                                    v1Var2.getClass();
                                    ah.v1.a aVar2 = v1Var2.f1057f;
                                    cc.n nVar2 = ag.g0.f588c;
                                    aVar2.a();
                                    ng.e eVar3 = (ng.e) mapN.get(Integer.valueOf(iIntValue));
                                    if (eVar3 != null && !eVar3.equals(eVar2)) {
                                        ah.m1 m1VarQ2 = eVar3.q();
                                        m1VarQ2.getClass();
                                        m1VarQ2.f901i = null;
                                        aVar2.a();
                                    }
                                }
                                pc.a aVar3 = aVar;
                                if (aVar3 != null) {
                                    aVar3.invoke();
                                }
                                return cc.r.f5602a;
                            }
                        }, 65534);
                        if (i11 == iA) {
                            break;
                        }
                        i11 += 50;
                    }
                }
                hVar.g(activity);
                break;
            default:
                List list = (List) nVar.getValue();
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_man_restrict_access);
                ah.a.f(126448132161536L, strArr);
                lh.t tVar = new lh.t(activity, list, fVar, new og.p(4));
                List list2 = (List) nVar.getValue();
                ArrayList arrayList = new ArrayList();
                for (Object obj : list2) {
                    if (kotlin.jvm.internal.l.a(((ng.e) obj).q().j, Boolean.TRUE)) {
                        arrayList.add(obj);
                    }
                }
                tVar.b(arrayList, new mg.u(aVar, 1));
                break;
        }
        return cc.r.f5602a;
    }
}
