package oh;

import android.view.View;
import java.util.Arrays;
import studio.scillarium.ottnavigator.ui.views.StackedIconView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class s1 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30602a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30603b;

    public /* synthetic */ s1(Object obj, int i10) {
        this.f30602a = i10;
        this.f30603b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i10 = this.f30602a;
        Object obj = this.f30603b;
        switch (i10) {
            case 0:
                p1 p1Var = (p1) obj;
                new kg.z0(false, new og.p(5), null, null, null, null, null, null, null, null, null, null, null, Arrays.asList(new kg.z0(false, new og.y(1), null, null, new r1(0), null, null, null, kg.f3.f26631r, new og.z(2), null, null, null, null, new ah.k4(p1Var, 6), null, false, null, false, false, false, false, 8371437), new kg.z0(false, new kg.h2(28), null, null, new og.t(1), null, null, null, null, null, null, null, null, null, null, new mg.c(p1Var, 2), false, null, false, false, false, false, 8355821)), null, null, false, null, false, false, false, false, 8380413).a(p1Var.K(), null);
                break;
            case 1:
                int i11 = StackedIconView.f33841e;
                ((pc.a) obj).invoke();
                break;
            default:
                sh.b0 b0Var = (sh.b0) obj;
                b0Var.f32703b -= b0Var.f32704c;
                b0Var.d();
                break;
        }
    }
}
