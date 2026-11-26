package sh;

import android.app.Activity;
import android.app.Dialog;
import android.view.View;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class g0 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f32789a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f32790b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f32791c;

    public /* synthetic */ g0(int i10, Object obj, Object obj2) {
        this.f32789a = i10;
        this.f32790b = obj;
        this.f32791c = obj2;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i10 = this.f32789a;
        Object obj = this.f32791c;
        Object obj2 = this.f32790b;
        switch (i10) {
            case 0:
                ((Dialog) obj2).dismiss();
                nh.l lVar = ((i0) obj).f32898a.f29189a.H;
                if (lVar == null) {
                    lVar = null;
                }
                lVar.e(kg.e3.M, null);
                break;
            case 1:
                r2 r2Var = (r2) obj2;
                Activity activity = r2Var.f33215a;
                r2.c cVar = (r2.c) obj;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                if (!studio.scillarium.ottnavigator.b.a.a().l()) {
                    boolean z10 = vh.m1.f35931a;
                    a3.c.e(R.string.feature_requires_premium, activity, null);
                } else {
                    new q4(activity, new ah.m3(6, r2Var, cVar));
                }
                break;
            case 2:
                p3.h((p3) obj2, (ng.c) obj, null, null, null, 30);
                break;
            default:
                uh.g gVar = (uh.g) obj;
                ng.e eVar = ((uh.b) obj2).f34796f;
                if (eVar != null) {
                    gVar.g(gVar.f34825f.f34805b, eVar);
                }
                break;
        }
    }
}
