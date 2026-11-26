package ah;

import android.app.Activity;
import android.widget.TextView;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import java.util.List;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class k4 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f877a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f878b;

    public /* synthetic */ k4(Object obj, int i10) {
        this.f877a = i10;
        this.f878b = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean zL;
        boolean z10 = false;
        z = false;
        boolean z11 = false;
        switch (this.f877a) {
            case 0:
                return Boolean.valueOf(((jh.j) obj).f25969e == ((og.a0.a) this.f878b).f29886a);
            case 1:
                return Boolean.valueOf(((d5) this.f878b).f746g.contains(((jh.j) obj).f25967c.f22868a));
            case 2:
                studio.scillarium.ottnavigator.c cVar = (studio.scillarium.ottnavigator.c) this.f878b;
                Activity activity = (Activity) obj;
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                Boolean bool = p0.f956a;
                if (bool != null) {
                    zL = bool.booleanValue();
                } else {
                    zL = kg.g3.f26666e0.l(true);
                    p0.f956a = Boolean.valueOf(zL);
                }
                if (zL) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    new sh.e0(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_exit_child_mode), new jg.t(activity, z10 ? 1 : 0)).m(activity);
                } else {
                    cVar.W();
                    activity.finishAndRemoveTask();
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    studio.scillarium.ottnavigator.b.a.a().c(activity, false);
                }
                return cc.r.f5602a;
            case 3:
                return Boolean.valueOf(!((List) this.f878b).contains(obj));
            case 4:
                ((sh.h.c) obj).a(((kotlin.jvm.internal.w) this.f878b).f27027a);
                return cc.r.f5602a;
            case 5:
                ((sh.h.c) obj).a(!kotlin.jvm.internal.l.a(((ng.e) this.f878b).q().f910s, Boolean.TRUE));
                return cc.r.f5602a;
            case 6:
                oh.p1 p1Var = (oh.p1) this.f878b;
                List<jh.j> list = p1Var.f30487b0;
                jh.c0 c0Var = new jh.c0();
                e2.f761a.getClass();
                List<jh.j> listA = c0Var.a(e2.f768h.f741b, list);
                oh.p1.c cVar2 = p1Var.V;
                (cVar2 != null ? cVar2 : null).j.i(listA);
                return cc.r.f5602a;
            case 7:
                oh.d4 d4Var = (oh.d4) this.f878b;
                jh.j jVar2 = (jh.j) obj;
                ShowDescriptionView showDescriptionView = d4Var.f30226b0;
                if (showDescriptionView == null) {
                    showDescriptionView = null;
                }
                if (showDescriptionView.getVisibility() == 0) {
                    ShowDescriptionView showDescriptionView2 = d4Var.f30226b0;
                    if (showDescriptionView2 == null) {
                        showDescriptionView2 = null;
                    }
                    ShowDescriptionView.b(showDescriptionView2, jVar2, new z3(9, d4Var, jVar2), 6);
                    d4Var.Y(jVar2);
                }
                TextView textView = d4Var.f30227c0;
                if (textView != null) {
                    mh.p<jh.j> pVar = d4Var.f30230f0;
                    if (pVar == null) {
                        pVar = null;
                    }
                    DpadRecyclerView dpadRecyclerView = pVar.j;
                    int selectedPosition = (dpadRecyclerView != null ? dpadRecyclerView.getSelectedPosition() : -1) + 1;
                    mh.p<jh.j> pVar2 = d4Var.f30230f0;
                    textView.setText(selectedPosition + "/" + (pVar2 != null ? pVar2 : null).f28487h.size());
                }
                return cc.r.f5602a;
            case 8:
                pg.b bVar3 = (pg.b) this.f878b;
                xc.e eVar = (xc.e) obj;
                a.f(107571750895616L, xa.k.f36809a);
                String str = eVar.a().get(1);
                String str2 = eVar.a().get(2);
                cc.n nVar = ag.g0.f588c;
                xa.k.a(107597520699392L);
                return androidx.appcompat.app.s.f(str, " cenc:default_KID=\"", bVar3.f30998f, "\"", str2);
            case 9:
                String str3 = (String) this.f878b;
                cc.j jVar3 = (cc.j) obj;
                String strSubstring = ((String) jVar3.f5588a).substring(str3.length() + (str3.length() != 0 ? xc.n.H((CharSequence) jVar3.f5588a, str3, 0, true, 2) : 0));
                if (xc.n.J(strSubstring)) {
                    return null;
                }
                return xc.o.r0(1, strSubstring);
            case 10:
                ((uh.g) this.f878b).h((ng.c) obj, null);
                return cc.r.f5602a;
            default:
                kotlin.jvm.internal.y yVar = (kotlin.jvm.internal.y) this.f878b;
                String str4 = (String) obj;
                String[] strArr = xa.k.f36809a;
                a.f(67714454388736L, strArr);
                if (yVar.f27029a > 0 && !xc.n.y(str4, a.f(67723044323328L, strArr), false)) {
                    yVar.f27029a--;
                    z11 = true;
                }
                return Boolean.valueOf(z11);
        }
    }
}
