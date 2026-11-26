package oh;

import android.app.Activity;
import android.view.View;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class u1 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30646a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30647b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30648c;

    public /* synthetic */ u1(int i10, Object obj, Object obj2) {
        this.f30646a = i10;
        this.f30647b = obj;
        this.f30648c = obj2;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i10 = this.f30646a;
        int i11 = 0;
        Object obj = this.f30648c;
        Object obj2 = this.f30647b;
        switch (i10) {
            case 0:
                jh.j jVar = (jh.j) obj2;
                p1 p1Var = (p1) obj;
                if (!kotlin.jvm.internal.l.a(jVar, p1Var.Y) && !kotlin.jvm.internal.l.a(jVar, p1Var.Z)) {
                    p1Var.W(jVar, false);
                    p1.U(p1Var, 11);
                    break;
                }
                break;
            default:
                sh.r2 r2Var = (sh.r2) obj2;
                Activity activity = r2Var.f33215a;
                sh.r2.c cVar = (sh.r2.c) obj;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                if (!studio.scillarium.ottnavigator.b.a.a().l()) {
                    boolean z10 = vh.m1.f35931a;
                    a3.c.e(R.string.feature_requires_premium, activity, null);
                } else {
                    sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_recent_channels), (pc.a) null, 6);
                    ArrayList arrayListL0 = dc.s.l0(dc.u.f21755a, r2Var.f33226m);
                    int size = arrayListL0.size();
                    while (i11 < size) {
                        Object obj3 = arrayListL0.get(i11);
                        i11++;
                        String str = (String) obj3;
                        sh.h.d(hVar, str, null, null, false, false, null, null, null, null, null, null, false, null, null, false, new kg.h0(r2Var, str, cVar, 2), 65534);
                    }
                    hVar.g(activity);
                }
                break;
        }
    }
}
