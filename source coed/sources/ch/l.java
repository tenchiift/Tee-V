package ch;

import ah.e2;
import ah.i0;
import android.app.Activity;
import cc.r;
import cg.z;
import nh.u;
import oh.d4;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.StudioActivity;
import studio.scillarium.ottnavigator.ui.Bread;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class l implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5956a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5957b;

    public /* synthetic */ l(Object obj, int i10) {
        this.f5956a = i10;
        this.f5957b = obj;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int i10 = this.f5956a;
        String[] strArr = xa.k.f36809a;
        String str = null;
        Object obj3 = this.f5957b;
        switch (i10) {
            case 0:
                pc.p pVar = (pc.p) obj3;
                Integer num = (Integer) obj;
                num.intValue();
                String str2 = (String) obj2;
                ah.a.f(145002390880256L, strArr);
                if (pVar != null) {
                    pVar.invoke(num, str2);
                }
                break;
            case 1:
                int i11 = StudioActivity.u;
                ah.a.f(4930622455808L, strArr);
                StudioActivity.p((StudioActivity) obj3, (ng.e) obj2, null, 6);
                break;
            case 2:
                studio.scillarium.ottnavigator.c cVar = (studio.scillarium.ottnavigator.c) obj2;
                ah.a.f(114344914321408L, strArr);
                ah.a.f(114400748896256L, strArr);
                e2.f761a.getClass();
                jh.j jVarO = e2.f768h.o(((z) obj3).c());
                if (jVarO != null) {
                    jh.j jVar = jVarO.f25966b != ng.j.f29082g ? jVarO : null;
                    if (jVar != null) {
                        String strF = ah.a.f(114439403601920L, strArr);
                        d4 d4Var = new d4();
                        d4Var.f30240q0 = jVar;
                        r rVar = r.f5602a;
                        cVar.l0(strF, d4Var, false, new jd.a());
                    }
                }
                break;
            default:
                sh.r rVar2 = (sh.r) obj3;
                ng.h hVar = (ng.h) obj;
                e2.f761a.getClass();
                ng.e eVarH = i0.h(e2.f765e, hVar.f29064a);
                if (eVarH != null) {
                    ng.c cVar2 = eVarH.f29048f;
                    if (cVar2 != null || cVar2 != null) {
                        str = cVar2.f29019c;
                    }
                    Bread bread = new Bread(str, eVarH.f29043a);
                    Activity activity = rVar2.f33211b;
                    if (activity instanceof PlayerActivity) {
                        int i12 = PlayerActivity.O;
                        ((PlayerActivity) activity).w(true);
                        PlayerActivity.B((PlayerActivity) rVar2.f33211b, 1, hVar, eVarH, bread, 0, 0L, false, 112);
                    } else {
                        u.a.a(activity, 1, eVarH, hVar, bread, 0L, null, false, false, 0, 992);
                    }
                }
                break;
        }
        return r.f5602a;
    }
}
