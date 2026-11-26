package t0;

import android.view.View;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class p0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WeakReference<View> f33948a;

    public p0(View view) {
        this.f33948a = new WeakReference<>(view);
    }

    public final void a(float f10) {
        View view = this.f33948a.get();
        if (view != null) {
            view.animate().alpha(f10);
        }
    }

    public final void b() {
        View view = this.f33948a.get();
        if (view != null) {
            view.animate().cancel();
        }
    }

    public final void c(long j) {
        View view = this.f33948a.get();
        if (view != null) {
            view.animate().setDuration(j);
        }
    }

    public final void d(q0 q0Var) {
        View view = this.f33948a.get();
        if (view != null) {
            if (q0Var != null) {
                view.animate().setListener(new androidx.transition.h(q0Var, view));
            } else {
                view.animate().setListener(null);
            }
        }
    }

    public final void e(float f10) {
        View view = this.f33948a.get();
        if (view != null) {
            view.animate().translationY(f10);
        }
    }
}
