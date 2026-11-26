package ah;

import android.app.Activity;
import android.media.AudioManager;
import android.os.Handler;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class b1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f656a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f657b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f658c;

    public /* synthetic */ b1(int i10, Object obj, Object obj2) {
        this.f656a = i10;
        this.f657b = obj;
        this.f658c = obj2;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f656a;
        String[] strArr = xa.k.f36809a;
        sh.h2.a aVar = null;
        Object obj = this.f658c;
        Object obj2 = this.f657b;
        switch (i10) {
            case 0:
                ((pc.l) obj2).invoke((d1.a) obj);
                break;
            case 1:
                ((studio.scillarium.ottnavigator.f.d) obj).f33582l.setProgress(((AudioManager) obj2).getStreamVolume(3));
                break;
            case 2:
                lh.t tVar = (lh.t) obj;
                ((pc.p) obj2).invoke(tVar.f27966e, wc.q.F(wc.q.B(new dc.r(tVar.f27963b), new lh.s(tVar, 0))));
                break;
            case 3:
                pc.a aVar2 = (pc.a) obj2;
                for (ng.e eVar : (List) ((cc.n) obj).getValue()) {
                    r0.b bVar = r0.f995a;
                    List listC = r0.c(eVar);
                    if (listC == null) {
                        listC = Collections.singletonList(eVar);
                    }
                    Iterator it = listC.iterator();
                    while (it.hasNext()) {
                        m1 m1VarQ = ((ng.e) it.next()).q();
                        m1VarQ.getClass();
                        a.f(127603478364160L, strArr);
                        m1VarQ.f900h = null;
                        cc.r rVar = cc.r.f5602a;
                        e2.f761a.getClass();
                        v1 v1Var = e2.f769i;
                        v1Var.getClass();
                        cc.n nVar = ag.g0.f588c;
                        v1Var.f1057f.a();
                    }
                }
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                break;
            case 4:
                Activity activity = (Activity) obj2;
                oh.b0 b0Var = (oh.b0) obj;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_categories), new oh.v(b0Var, activity), 4);
                e2.f761a.getClass();
                for (ng.c cVar : i0.j(e2.f765e, 5)) {
                    String str = cVar.f29018b;
                    og.i iVar = cVar.f29017a;
                    iVar.getClass();
                    sh.h.d(hVar, str, null, null, false, false, null, Integer.valueOf(iVar.f29994b), null, null, null, null, false, null, null, false, new kg.q0(activity, cVar, b0Var, 2), 65438);
                }
                hVar.g(activity);
                break;
            case 5:
                oh.p3 p3Var = (oh.p3) obj2;
                sh.x xVar = (sh.x) obj;
                e2.f761a.getClass();
                i0 i0Var = e2.f765e;
                ng.c cVar2 = p3Var.j;
                List listL = i0.l(i0Var, cVar2 != null ? cVar2 : null, false, 62);
                cc.n nVar2 = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                oh.p3.e eVar2 = new oh.p3.e(xVar, p3Var, listL);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(eVar2);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(eVar2, jLongValue);
                }
                break;
            case 6:
                ((sh.q1) obj2).getClass();
                ArrayList arrayList = new ArrayList(sh.q1.s());
                String str2 = ((sh.q1.c) obj).f33178a;
                if (arrayList.contains(str2)) {
                    arrayList.remove(str2);
                } else {
                    arrayList.add(str2);
                }
                kg.f3.f26638z.e(dc.s.h0(arrayList, ",", null, null, null, 62));
                break;
            case 7:
                pc.a aVar3 = (pc.a) obj;
                kg.f3.f26608e.e(Integer.valueOf(((og.a0.a) obj2).f29886a));
                r0.b bVar3 = r0.f995a;
                r0.d();
                k kVar = k.f868a;
                k.a();
                if (aVar3 != null) {
                    aVar3.invoke();
                }
                break;
            default:
                sh.h2 h2Var = (sh.h2) obj2;
                ng.e eVar3 = (ng.e) obj;
                sh.h2.a aVar4 = h2Var.f32872g;
                if (aVar4 == null) {
                    a.f(139977279143936L, strArr);
                    aVar4 = null;
                }
                aVar4.f32880g.setText(eVar3.displayName());
                sh.h2.a aVar5 = h2Var.f32872g;
                if (aVar5 == null) {
                    a.f(139985869078528L, strArr);
                } else {
                    aVar = aVar5;
                }
                aVar.f32881h.setText(a.f(139994459013120L, strArr));
                ag.g0.d(new jg.y0(8, eVar3, h2Var));
                break;
        }
        return cc.r.f5602a;
    }
}
