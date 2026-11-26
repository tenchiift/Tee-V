package og;

import ah.d1;
import ah.e2;
import android.view.View;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import kg.g3;
import kg.o0;
import studio.scillarium.ottnavigator.R;
import vh.j1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class y implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30108a;

    public /* synthetic */ y(int i10) {
        this.f30108a = i10;
    }

    public /* synthetic */ y(a0.a aVar) {
        this.f30108a = 3;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean zG = true;
        switch (this.f30108a) {
            case 0:
                vg.v vVar = new vg.v();
                vVar.f35735c = 72;
                return vVar;
            case 1:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_sort_order);
            case 2:
                ah.a.f(121809567481856L, xa.k.f36809a);
                return cc.r.f5602a;
            case 3:
                ah.a.f(130498286321664L, xa.k.f36809a);
                ((d1.a) obj).o();
                return cc.r.f5602a;
            case 4:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.font_size_sm);
            case 5:
                if (!((lh.v) ((nh.u) obj).f29189a.A.getValue()).c()) {
                    if (g3.E1.l(true) || g3.G1.l(true)) {
                        a0 a0Var = a0.f29882a;
                        zG = a0.g();
                    } else {
                        zG = false;
                    }
                }
                return Boolean.valueOf(zG);
            case 6:
                nh.u uVar = (nh.u) obj;
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.future_show_sheet_search_title), (pc.a) null, 6);
                fg.c cVarM = uVar.m(false);
                sh.h.h(hVar, cVarM != null ? cVarM.e() : null, null, 2);
                for (ng.h hVar2 : uVar.f29207t) {
                    e2.f761a.getClass();
                    ng.e eVarH = ah.i0.h(e2.f765e, hVar2.f29064a);
                    if (eVarH != null) {
                        sh.h.d(hVar, androidx.appcompat.app.s.f(j1.c(hVar2.u()), "  ", j1.f(hVar2.u(), j1.f35898a), aw.ky, j1.f(hVar2.v(), j1.f35898a)), androidx.appcompat.app.s.f(hVar2.r(), "\n", eVarH.displayName(), "\n", j1.d(hVar2.u(), uVar.f29189a.getResources())), null, false, false, null, null, null, null, null, null, false, null, null, false, new o0(uVar, hVar2, eVarH, 4), 65532);
                    }
                }
                hVar.g(uVar.f29189a);
                return cc.r.f5602a;
            case 7:
                if (!(obj instanceof ng.c) && ((obj instanceof ng.e) || (obj instanceof ng.h))) {
                    zG = false;
                }
                return Boolean.valueOf(zG);
            default:
                return new th.c.b((View) obj);
        }
    }
}
