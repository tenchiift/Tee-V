package oh;

import android.app.Activity;
import android.view.View;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class x1 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30696a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30697b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30698c;

    public /* synthetic */ x1(int i10, Object obj, Object obj2) {
        this.f30696a = i10;
        this.f30697b = obj;
        this.f30698c = obj2;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i10 = this.f30696a;
        Object obj = this.f30698c;
        Object obj2 = this.f30697b;
        switch (i10) {
            case 0:
                jh.j jVar = (jh.j) obj2;
                p1 p1Var = (p1) obj;
                if (!kotlin.jvm.internal.l.a(jVar, p1Var.Y) && !kotlin.jvm.internal.l.a(jVar, p1Var.Z)) {
                    ag.g0.d(new jh.w(jVar, p1Var, new sh.x(p1Var.d()), 4));
                    break;
                }
                break;
            case 1:
                c1.b((ng.e) obj2, (Activity) obj, null, null, null, 28);
                break;
            default:
                sh.r2 r2Var = (sh.r2) obj2;
                sh.r2.c cVar = (sh.r2.c) obj;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                new sh.a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.search_bar), false, new hh.p(6, cVar, r2Var), 2).q(r2Var.f33215a, null, new ag.j(2, cVar, r2Var));
                break;
        }
    }
}
