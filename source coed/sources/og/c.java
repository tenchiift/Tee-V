package og;

import ah.d1;
import ah.d5;
import ah.e2;
import ah.p2;
import android.app.Activity;
import android.content.OperationApplicationException;
import android.os.Handler;
import android.os.RemoteException;
import com.huawei.openalliance.ad.ppskit.am;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import kg.g3;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class c implements d1.a {
    @Override // ah.d1.a
    public final void a() {
    }

    @Override // ah.d1.a
    public final void b(Activity activity) {
    }

    @Override // ah.d1.a
    public final void c() {
        id.i iVar = e.f29923a;
        if (g3.C.l(true) || g3.D.l(true)) {
            e.f();
        }
    }

    @Override // ah.d1.a
    public final void d() {
    }

    @Override // ah.d1.a
    public final void e() {
    }

    @Override // ah.d1.a
    public final void f() throws IOException, RemoteException, OperationApplicationException {
        id.i iVar = e.f29923a;
        if (e.d() && g3.F.l(true) && (jg.a.f25653b & 128) == 128) {
            e2 e2Var = e2.f761a;
            e2Var.getClass();
            p2 p2Var = e2.f764d;
            long jH = p2.h(p2Var, am.bp);
            Long lValueOf = Long.valueOf(jH);
            if (jH != 0) {
                lValueOf = null;
            }
            if (lValueOf != null) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                e.c(am.bp, studio.scillarium.ottnavigator.b.a.a().f() + " — " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_media_library));
            }
            long jH2 = p2.h(p2Var, am.bp);
            Long lValueOf2 = jH2 != 0 ? Long.valueOf(jH2) : null;
            if (lValueOf2 != null) {
                final long jLongValue = lValueOf2.longValue();
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                final studio.scillarium.ottnavigator.b bVarA = studio.scillarium.ottnavigator.b.a.a();
                e.b(bVarA, d2.e.a(jLongValue));
                final HashSet hashSet = new HashSet();
                e2.f(e2Var, new pc.a() { // from class: og.b
                    @Override // pc.a
                    public final Object invoke() {
                        e2.f761a.getClass();
                        d5 d5Var = e2.f768h;
                        ArrayList arrayListS = d5Var.s();
                        List<jh.j> listT = d5Var.t();
                        cc.n nVar = ag.g0.f588c;
                        Integer num = -1;
                        long jLongValue2 = num.longValue();
                        d dVar = new d(arrayListS, hashSet, bVarA, listT, jLongValue);
                        if (jLongValue2 <= 0) {
                            ((Handler) ag.g0.f588c.getValue()).post(dVar);
                        } else {
                            ((Handler) ag.g0.f588c.getValue()).postDelayed(dVar, jLongValue2);
                        }
                        return cc.r.f5602a;
                    }
                });
            }
        }
    }

    @Override // ah.d1.a
    public final void g() {
    }

    @Override // ah.d1.a
    public final void h() throws IOException {
        id.i iVar = e.f29923a;
        if (e.d()) {
            e2.f761a.getClass();
            p2 p2Var = e2.f764d;
            long jH = p2.h(p2Var, am.f13887bg);
            Long lValueOf = Long.valueOf(jH);
            if (jH != 0) {
                lValueOf = null;
            }
            if (lValueOf != null) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                e.c(am.f13887bg, studio.scillarium.ottnavigator.b.a.a().f());
            }
            if (g3.H.l(true)) {
                long jH2 = p2.h(p2Var, "132");
                Long lValueOf2 = Long.valueOf(jH2);
                if (jH2 != 0) {
                    lValueOf2 = null;
                }
                if (lValueOf2 != null) {
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    e.c("132", studio.scillarium.ottnavigator.b.a.a().f() + " — " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_recent_channels));
                }
                long jH3 = p2.h(p2Var, "133");
                if ((jH3 == 0 ? Long.valueOf(jH3) : null) != null) {
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    e.c("133", studio.scillarium.ottnavigator.b.a.a().f() + " — " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.cat_vr_continue));
                }
            }
            e.f();
        }
    }

    @Override // ah.d1.a
    public final void i() {
    }

    @Override // ah.d1.a
    public final void j() {
        id.i iVar = e.f29923a;
        e.f();
    }

    @Override // ah.d1.a
    public final void k(ng.h hVar) {
        if (hVar == null) {
            id.i iVar = e.f29923a;
            if (g3.C.l(true) || g3.D.l(true)) {
                e.f();
            }
        }
    }

    @Override // ah.d1.a
    public final void l(String str, String str2) {
    }

    @Override // ah.d1.a
    public final /* synthetic */ void m() {
    }

    @Override // ah.d1.a
    public final void n(BaseTopLevelActivity baseTopLevelActivity) {
    }

    @Override // ah.d1.a
    public final void o() {
    }

    @Override // ah.d1.a
    public final void p() {
    }
}
