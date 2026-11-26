package m9;

import android.view.View;
import android.view.ViewGroup;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.sidesheet.SideSheetBehavior;

/* JADX INFO: loaded from: classes.dex */
public final class b extends d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SideSheetBehavior<? extends View> f28267a;

    public b(SideSheetBehavior<? extends View> sideSheetBehavior) {
        this.f28267a = sideSheetBehavior;
    }

    @Override // m9.d
    public final int a(ViewGroup.MarginLayoutParams marginLayoutParams) {
        return marginLayoutParams.rightMargin;
    }

    @Override // m9.d
    public final float b(int i10) {
        float f10 = this.f28267a.f11946m;
        return (f10 - i10) / (f10 - c());
    }

    @Override // m9.d
    public final int c() {
        SideSheetBehavior<? extends View> sideSheetBehavior = this.f28267a;
        return Math.max(0, (sideSheetBehavior.f11946m - sideSheetBehavior.f11945l) - sideSheetBehavior.f11948o);
    }

    @Override // m9.d
    public final int d() {
        return this.f28267a.f11946m;
    }

    @Override // m9.d
    public final int e() {
        return this.f28267a.f11946m;
    }

    @Override // m9.d
    public final int f() {
        return c();
    }

    @Override // m9.d
    public final <V extends View> int g(V v3) {
        return v3.getLeft() - this.f28267a.f11948o;
    }

    @Override // m9.d
    public final int h(CoordinatorLayout coordinatorLayout) {
        return coordinatorLayout.getRight();
    }

    @Override // m9.d
    public final int i() {
        return 0;
    }

    @Override // m9.d
    public final boolean j(float f10) {
        return f10 < 0.0f;
    }

    @Override // m9.d
    public final boolean k(View view) {
        return view.getLeft() > (c() + this.f28267a.f11946m) / 2;
    }

    @Override // m9.d
    public final boolean l(float f10, float f11) {
        return Math.abs(f10) > Math.abs(f11) && Math.abs(f10) > ((float) 500);
    }

    @Override // m9.d
    public final boolean m(View view, float f10) {
        float right = view.getRight();
        SideSheetBehavior<? extends View> sideSheetBehavior = this.f28267a;
        float fAbs = Math.abs((f10 * sideSheetBehavior.f11944k) + right);
        sideSheetBehavior.getClass();
        return fAbs > 0.5f;
    }

    @Override // m9.d
    public final void n(ViewGroup.MarginLayoutParams marginLayoutParams, int i10, int i11) {
        int i12 = this.f28267a.f11946m;
        if (i10 <= i12) {
            marginLayoutParams.rightMargin = i12 - i10;
        }
    }
}
