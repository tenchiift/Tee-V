package n7;

import android.view.View;
import com.google.android.gms.cast.framework.media.widget.ExpandedControllerActivity;

/* JADX INFO: loaded from: classes.dex */
public final class f implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ExpandedControllerActivity f28920a;

    public f(ExpandedControllerActivity expandedControllerActivity) {
        this.f28920a = expandedControllerActivity;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        k7.d dVarK;
        ExpandedControllerActivity expandedControllerActivity = this.f28920a;
        if (!expandedControllerActivity.M.isClickable() || (dVarK = expandedControllerActivity.k()) == null) {
            return;
        }
        t7.g.b("Must be called from the main thread.");
        if (dVarK.A()) {
            k7.d.B(new k7.h(dVarK));
        } else {
            k7.d.u();
        }
    }
}
