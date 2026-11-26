package sh;

import android.view.View;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class n3 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f33052a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ p3 f33053b;

    public /* synthetic */ n3(p3 p3Var, int i10) {
        this.f33052a = i10;
        this.f33053b = p3Var;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        switch (this.f33052a) {
            case 0:
                ShowDescriptionView showDescriptionView = this.f33053b.f33092g;
                if (showDescriptionView != null) {
                    ShowDescriptionView.b(showDescriptionView, obj, null, 10);
                }
                return cc.r.f5602a;
            default:
                return new p3.j(this.f33053b, (View) obj);
        }
    }
}
