package q8;

import android.view.View;
import com.google.android.material.behavior.SwipeDismissBehavior;
import t0.i0;

/* JADX INFO: loaded from: classes.dex */
public final class j implements u0.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ SwipeDismissBehavior f31466a;

    public j(SwipeDismissBehavior swipeDismissBehavior) {
        this.f31466a = swipeDismissBehavior;
    }

    @Override // u0.d
    public final boolean b(View view) {
        SwipeDismissBehavior swipeDismissBehavior = this.f31466a;
        if (!swipeDismissBehavior.s(view)) {
            return false;
        }
        boolean z10 = view.getLayoutDirection() == 1;
        int i10 = swipeDismissBehavior.f11398e;
        i0.k((!(i10 == 0 && z10) && (i10 != 1 || z10)) ? view.getWidth() : -view.getWidth(), view);
        view.setAlpha(0.0f);
        com.google.android.material.snackbar.e eVar = swipeDismissBehavior.f11395b;
        if (eVar != null) {
            eVar.a(view);
        }
        return true;
    }
}
