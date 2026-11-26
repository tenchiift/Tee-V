package ah;

import android.app.Activity;
import android.os.Handler;
import android.util.JsonReader;
import android.view.View;
import androidx.fragment.app.FragmentActivity;
import java.io.Reader;
import java.util.HashSet;
import java.util.List;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;
import studio.scillarium.ottnavigator.ui.LauncherButtons;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class c0 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f717a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f718b;

    public /* synthetic */ c0(Object obj, int i10) {
        this.f717a = i10;
        this.f718b = obj;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean z10 = false;
        int i10 = 1;
        switch (this.f717a) {
            case 0:
                return Boolean.valueOf(!((HashSet) this.f718b).contains((String) obj));
            case 1:
                studio.scillarium.ottnavigator.c cVar = (studio.scillarium.ottnavigator.c) this.f718b;
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                return Boolean.valueOf(kotlin.jvm.internal.l.a(((View) obj).getTag(), cVar.f33483m0));
            case 2:
                cg.z zVar = (cg.z) this.f718b;
                LauncherButtons.LauncherView launcherView = (LauncherButtons.LauncherView) obj;
                if ((jg.a.f25653b & 2) == 2) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    if (studio.scillarium.ottnavigator.b.a.a().l()) {
                        e2.f761a.getClass();
                        ng.e eVarH = i0.h(e2.f765e, zVar.c());
                        if (eVarH != null) {
                            if (launcherView == null) {
                                if (zVar.c() != null) {
                                }
                            } else if (!kotlin.jvm.internal.l.a(launcherView.getTag(), eVarH.f29043a)) {
                                launcherView.setTag(eVarH.f29043a);
                                launcherView.getTitle().setText(eVarH.displayName());
                                launcherView.getIcon().c(eVarH);
                            }
                            z10 = true;
                        }
                    }
                }
                return Boolean.valueOf(z10);
            case 3:
                ((sh.h.c) obj).a(((kotlin.jvm.internal.w) this.f718b).f27027a);
                return cc.r.f5602a;
            case 4:
                ((sh.h.c) obj).a(kotlin.jvm.internal.l.a(((ng.e) this.f718b).f29043a, kg.f3.f26627o.c()));
                return cc.r.f5602a;
            case 5:
                oh.s2 s2Var = (oh.s2) this.f718b;
                if (!((Boolean) obj).booleanValue()) {
                    boolean z11 = vh.m1.f35931a;
                    FragmentActivity fragmentActivityD = s2Var.d();
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.invalid_domain);
                    a.f(135128261066752L, xa.k.f36809a);
                    vh.m1.B(fragmentActivityD, string, null);
                }
                return cc.r.f5602a;
            case 6:
                a.f(130176163774464L, xa.k.f36809a);
                ((oh.a3) this.f718b).invoke((String) obj);
                return cc.r.f5602a;
            case 7:
                sh.w4 w4Var = (sh.w4) this.f718b;
                lh.a aVar = (lh.a) obj;
                if (aVar != null && aVar.f27902a == 3) {
                    boolean zIsShowing = w4Var.isShowing();
                    Activity activity = w4Var.f33341a;
                    if (zIsShowing) {
                        BaseTopLevelActivity baseTopLevelActivity = (BaseTopLevelActivity) activity;
                        if (baseTopLevelActivity.isFinishing() || baseTopLevelActivity.isChangingConfigurations()) {
                            try {
                                w4Var.dismiss();
                                break;
                            } catch (Exception unused) {
                            }
                        }
                    }
                }
                return cc.r.f5602a;
            case 8:
                vg.h0 h0Var = (vg.h0) this.f718b;
                a.f(67684389617664L, xa.k.f36809a);
                cc.n nVar = ag.k.f605a;
                JsonReader jsonReaderE = ag.k.e((Reader) obj);
                try {
                    ag.k.d(jsonReaderE, new vg.d0(jsonReaderE, h0Var, i10));
                    cc.r rVar = cc.r.f5602a;
                    jsonReaderE.close();
                    return cc.r.f5602a;
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(jsonReaderE, th2);
                        throw th3;
                    }
                }
            case 9:
                wh.k kVar = (wh.k) this.f718b;
                wh.t0 t0Var = wh.a.f36431a;
                wh.a.d(wh.t0.c.a((String) obj));
                kVar.invoke(Boolean.valueOf(wh.a.f36431a != null));
                return cc.r.f5602a;
            default:
                xg.c cVar2 = (xg.c) this.f718b;
                cc.n nVar2 = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                xg.c.b bVar3 = new xg.c.b((List) obj, cVar2);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(bVar3);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar3, jLongValue);
                }
                return cc.r.f5602a;
        }
    }
}
