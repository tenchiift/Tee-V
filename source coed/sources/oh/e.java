package oh;

import android.app.Activity;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class e implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30274a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30275b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30276c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ cc.a f30277d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f30278e;

    public /* synthetic */ e(Object obj, Object obj2, cc.a aVar, Object obj3, int i10) {
        this.f30274a = i10;
        this.f30275b = obj;
        this.f30276c = obj2;
        this.f30277d = aVar;
        this.f30278e = obj3;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f30274a;
        Object obj = this.f30278e;
        cc.a aVar = this.f30277d;
        Object obj2 = this.f30276c;
        Object obj3 = this.f30275b;
        switch (i10) {
            case 0:
                pc.a aVar2 = (pc.a) aVar;
                cc.n nVar = (cc.n) obj;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.restore_state);
                String[] strArr = xa.k.f36809a;
                ah.a.f(127620658233344L, strArr);
                sh.h hVar = new sh.h(string, (lh.f) obj3, 4);
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.clear_custom_ch_order);
                ah.a.f(127689377710080L, strArr);
                sh.h.d(hVar, string2, null, null, false, false, new gg.a(12), null, null, null, null, null, false, null, null, false, new ah.b1(3, aVar2, nVar), 65502);
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.restore_original_state);
                ah.a.f(127758097186816L, strArr);
                sh.h.d(hVar, string3, null, null, false, false, new gg.a(67), null, null, null, null, null, false, null, null, false, new lh.r(2, aVar2, nVar), 65502);
                hVar.g((Activity) obj2);
                return cc.r.f5602a;
            default:
                nh.k kVar = (nh.k) aVar;
                sh.x xVar = (sh.x) obj;
                try {
                    try {
                        List listC = xg.d.c(new xg.d.b((String) obj2, ((xg.c) obj3).c(), null, null, null, null, null, 1020));
                        ArrayList arrayList = new ArrayList(dc.m.O(listC));
                        Iterator it = listC.iterator();
                        while (it.hasNext()) {
                            arrayList.add(xg.c.g((xg.d.C0392d) it.next()));
                        }
                        kVar.invoke(arrayList);
                        break;
                    } catch (Exception e10) {
                        ag.g0.b(e10, null);
                        kVar.invoke(dc.u.f21755a);
                        break;
                    }
                    return cc.r.f5602a;
                } finally {
                    xVar.b();
                }
        }
    }
}
