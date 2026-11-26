package n7;

import com.google.android.gms.cast.framework.media.widget.ExpandedControllerActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class h implements k7.d.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ExpandedControllerActivity f28923a;

    public /* synthetic */ h(ExpandedControllerActivity expandedControllerActivity) {
        this.f28923a = expandedControllerActivity;
    }

    @Override // k7.d.b
    public final void a() {
        int i10 = ExpandedControllerActivity.V;
        this.f28923a.p();
    }

    @Override // k7.d.b
    public final void b() {
        int i10 = ExpandedControllerActivity.V;
        this.f28923a.o();
    }

    @Override // k7.d.b
    public final void d() {
    }

    @Override // k7.d.b
    public final void e() {
        ExpandedControllerActivity expandedControllerActivity = this.f28923a;
        expandedControllerActivity.B.setText(expandedControllerActivity.getResources().getString(R.string.cast_expanded_controller_loading));
    }

    @Override // k7.d.b
    public final void l() {
    }

    @Override // k7.d.b
    public final void n() {
        int i10 = ExpandedControllerActivity.V;
        ExpandedControllerActivity expandedControllerActivity = this.f28923a;
        k7.d dVarK = expandedControllerActivity.k();
        if (dVarK == null || !dVarK.j()) {
            if (expandedControllerActivity.R) {
                return;
            }
            expandedControllerActivity.finish();
        } else {
            expandedControllerActivity.R = false;
            expandedControllerActivity.n();
            expandedControllerActivity.p();
        }
    }
}
