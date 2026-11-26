package m9;

import android.view.View;
import android.view.ViewGroup;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.sidesheet.SideSheetBehavior;

/* JADX INFO: loaded from: classes.dex */
public final class a extends d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SideSheetBehavior<? extends View> f28266a;

    public a(SideSheetBehavior<? extends View> sideSheetBehavior) {
        this.f28266a = sideSheetBehavior;
    }

    @Override // m9.d
    public final int a(ViewGroup.MarginLayoutParams marginLayoutParams) {
        return marginLayoutParams.leftMargin;
    }

    @Override // m9.d
    public final float b(int i10) {
        float fD = d();
        return (i10 - fD) / (c() - fD);
    }

    @Override // m9.d
    public final int c() {
        SideSheetBehavior<? extends View> sideSheetBehavior = this.f28266a;
        return Math.max(0, sideSheetBehavior.f11947n + sideSheetBehavior.f11948o);
    }

    @Override // m9.d
    public final int d() {
        SideSheetBehavior<? extends View> sideSheetBehavior = this.f28266a;
        return (-sideSheetBehavior.f11945l) - sideSheetBehavior.f11948o;
    }

    @Override // m9.d
    public final int e() {
        return this.f28266a.f11948o;
    }

    @Override // m9.d
    public final int f() {
        return -this.f28266a.f11945l;
    }

    @Override // m9.d
    public final <V extends View> int g(V v3) {
        return v3.getRight() + this.f28266a.f11948o;
    }

    @Override // m9.d
    public final int h(CoordinatorLayout coordinatorLayout) {
        return coordinatorLayout.getLeft();
    }

    @Override // m9.d
    public final int i() {
        return 1;
    }

    @Override // m9.d
    public final boolean j(float f10) {
        return f10 > 0.0f;
    }

    @Override // m9.d
    public final boolean k(View view) {
        return view.getRight() < (c() - d()) / 2;
    }

    @Override // m9.d
    public final boolean l(float f10, float f11) {
        return Math.abs(f10) > Math.abs(f11) && Math.abs(f10) > ((float) 500);
    }

    @Override // m9.d
    public final boolean m(View view, float f10) {
        float left = view.getLeft();
        SideSheetBehavior<? extends View> sideSheetBehavior = this.f28266a;
        float fAbs = Math.abs((f10 * sideSheetBehavior.f11944k) + left);
        sideSheetBehavior.getClass();
        return fAbs > 0.5f;
    }

    @Override // m9.d
    public final void n(ViewGroup.MarginLayoutParams marginLayoutParams, int i10, int i11) {
        if (i10 <= this.f28266a.f11946m) {
            marginLayoutParams.leftMargin = i11;
        }
    }
}
