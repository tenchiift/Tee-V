package ah;

import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.os.Handler;
import android.view.View;
import androidx.fragment.app.FragmentActivity;
import com.ctc.wstx.cfg.XmlConsts;
import java.io.File;
import java.util.Arrays;
import java.util.Iterator;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class v2 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1065a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1066b;

    public /* synthetic */ v2(Object obj, int i10) {
        this.f1065a = i10;
        this.f1066b = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.a
    public final Object invoke() {
        String string;
        int i10 = this.f1065a;
        int i11 = 0;
        Object obj = this.f1066b;
        switch (i10) {
            case 0:
                boolean z10 = vh.m1.f35931a;
                studio.scillarium.ottnavigator.c cVarO = vh.m1.o((FragmentActivity) obj);
                if (cVarO != null) {
                    studio.scillarium.ottnavigator.c.k0(cVarO, false, true, 1);
                }
                return cc.r.f5602a;
            case 1:
                ((d5) obj).F();
                return cc.r.f5602a;
            case 2:
                cc.n nVar = dh.d.f21835b;
                dh.d.a.a(false, (dh.j) obj);
                return cc.r.f5602a;
            case 3:
                studio.scillarium.ottnavigator.c cVar = (studio.scillarium.ottnavigator.c) obj;
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                hh.o oVar = (hh.o) studio.scillarium.ottnavigator.a.f33450c.d();
                if (oVar == null) {
                    return cc.r.f5602a;
                }
                FragmentActivity fragmentActivityK = cVar.K();
                cc.n nVar2 = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                kg.o oVar2 = new kg.o(fragmentActivityK, oVar);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(oVar2);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(oVar2, jLongValue);
                }
                return cc.r.f5602a;
            case 4:
                ((kg.t0) obj).invoke();
                return cc.r.f5602a;
            case 5:
                return ((vh.p.a) obj).f35964b;
            case 6:
                kotlin.jvm.internal.w wVar = (kotlin.jvm.internal.w) obj;
                wVar.f27027a = !wVar.f27027a;
                return cc.r.f5602a;
            case 7:
                e2.f761a.getClass();
                i0.w(e2.f765e, null, (ng.e) obj, false, 1);
                return cc.r.f5602a;
            case 8:
                kg.g3.a.c(kg.g3.f26686i, kg.g3.f26782y4, XmlConsts.XML_SA_YES);
                ((oh.k4) obj).f30410a.X(false);
                return cc.r.f5602a;
            case 9:
                int i12 = PlayerLayerOverlayView.u;
                boolean z11 = vh.m1.f35931a;
                nh.u uVar = ((PlayerLayerOverlayView) obj).j;
                return Integer.valueOf(((Number) vh.m1.v((uVar != null ? uVar : null).f29189a).f5589b).intValue());
            case 10:
                return (View) obj;
            case 11:
                ((lh.v) obj).i();
                return cc.r.f5602a;
            case 12:
                sh.w4 w4Var = ((sh.c4) obj).f32751b;
                (w4Var != null ? w4Var : null).dismiss();
                return cc.r.f5602a;
            case 13:
                vh.r0 r0Var = (vh.r0) obj;
                String[] strArr = xa.k.f36809a;
                sh.h hVar = new sh.h(a.f(10651518894080L, strArr), new vh.q0(i11, r0Var), 4);
                Iterator it = Arrays.asList(-1, 0, 1, 2, 3, 4, 5, 6, 7).iterator();
                while (it.hasNext()) {
                    int iIntValue = ((Number) it.next()).intValue();
                    if (iIntValue == -1) {
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_detected);
                        a.f(10711648436224L, strArr);
                    } else if (iIntValue != 0) {
                        string = String.valueOf(iIntValue);
                    } else {
                        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.no);
                        a.f(10780367912960L, strArr);
                    }
                    sh.h.d(hVar, string, null, null, false, false, null, null, null, null, null, null, false, null, null, false, new mh.i(iIntValue, r0Var), 65534);
                }
                hVar.g(r0Var.f35981a);
                return cc.r.f5602a;
            case 14:
                pc.a aVar = (pc.a) obj;
                if (aVar != null) {
                    aVar.invoke();
                }
                return cc.r.f5602a;
            case 15:
                wh.k0 k0Var = (wh.k0) obj;
                String strC = wh.p0.a.f36524a.c();
                String strC2 = wh.p0.a.f36525b.c();
                r2 r2Var = new r2(k0Var, 20);
                c1 c1Var = new c1(k0Var, 16);
                if (strC == null || strC2 == null) {
                    c1Var.invoke();
                } else {
                    wh.a.b(strC, strC2, new wh.m0(strC, strC2, r2Var, c1Var));
                }
                return cc.r.f5602a;
            case 16:
                xg.c cVar2 = (xg.c) obj;
                cVar2.e(cVar2.f36864b.f22868a);
                return cc.r.f5602a;
            default:
                Bitmap.Config[] configArr = m3.j.f28036a;
                File cacheDir = ((Context) obj).getCacheDir();
                if (cacheDir == null) {
                    throw new IllegalStateException("cacheDir == null");
                }
                cacheDir.mkdirs();
                return cacheDir;
        }
    }
}
