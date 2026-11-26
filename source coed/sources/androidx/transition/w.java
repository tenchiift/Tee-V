package androidx.transition;

import android.graphics.Matrix;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class w extends v {
    @Override // androidx.transition.s
    public final float a(View view) {
        return view.getTransitionAlpha();
    }

    @Override // androidx.transition.u, androidx.transition.s
    public final void b(View view, int i10, int i11, int i12, int i13) {
        view.setLeftTopRightBottom(i10, i11, i12, i13);
    }

    @Override // androidx.transition.s
    public final void c(View view, float f10) {
        view.setTransitionAlpha(f10);
    }

    @Override // androidx.transition.v, androidx.transition.s
    public final void d(View view, int i10) {
        view.setTransitionVisibility(i10);
    }

    @Override // androidx.transition.t
    public final void e(View view, Matrix matrix) {
        view.transformMatrixToGlobal(matrix);
    }

    @Override // androidx.transition.t
    public final void f(View view, Matrix matrix) {
        view.transformMatrixToLocal(matrix);
    }
}
