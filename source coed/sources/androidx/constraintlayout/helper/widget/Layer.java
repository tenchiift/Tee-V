package androidx.constraintlayout.helper.widget;

import a0.h;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.View;
import androidx.constraintlayout.widget.ConstraintHelper;
import androidx.constraintlayout.widget.ConstraintLayout;
import d0.d;

/* JADX INFO: loaded from: classes.dex */
public class Layer extends ConstraintHelper {
    public float j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f2229k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f2230l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ConstraintLayout f2231m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public float f2232n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f2233o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public float f2234p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public float f2235q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public float f2236r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public float f2237s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public float f2238t;
    public float u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public View[] f2239v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public float f2240w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public float f2241x;

    @Override // androidx.constraintlayout.widget.ConstraintHelper
    public final void f(ConstraintLayout constraintLayout) {
        e(constraintLayout);
    }

    @Override // androidx.constraintlayout.widget.ConstraintHelper
    public final void i(AttributeSet attributeSet) {
        super.i(attributeSet);
        this.f2306e = false;
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, d.f21237b);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i10 = 0; i10 < indexCount; i10++) {
                typedArrayObtainStyledAttributes.getIndex(i10);
            }
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    @Override // androidx.constraintlayout.widget.ConstraintHelper
    public final void k() {
        o();
        this.f2234p = Float.NaN;
        this.f2235q = Float.NaN;
        h hVar = ((ConstraintLayout.a) getLayoutParams()).f2357q0;
        hVar.O(0);
        hVar.L(0);
        n();
        layout(((int) this.f2238t) - getPaddingLeft(), ((int) this.u) - getPaddingTop(), getPaddingRight() + ((int) this.f2236r), getPaddingBottom() + ((int) this.f2237s));
        p();
    }

    @Override // androidx.constraintlayout.widget.ConstraintHelper
    public final void l(ConstraintLayout constraintLayout) {
        this.f2231m = constraintLayout;
        float rotation = getRotation();
        if (rotation != 0.0f) {
            this.f2230l = rotation;
        } else {
            if (Float.isNaN(this.f2230l)) {
                return;
            }
            this.f2230l = rotation;
        }
    }

    public final void n() {
        if (this.f2231m == null) {
            return;
        }
        if (Float.isNaN(this.f2234p) || Float.isNaN(this.f2235q)) {
            if (!Float.isNaN(this.j) && !Float.isNaN(this.f2229k)) {
                this.f2235q = this.f2229k;
                this.f2234p = this.j;
                return;
            }
            View[] viewArrH = h(this.f2231m);
            int left = viewArrH[0].getLeft();
            int top = viewArrH[0].getTop();
            int right = viewArrH[0].getRight();
            int bottom = viewArrH[0].getBottom();
            for (int i10 = 0; i10 < this.f2303b; i10++) {
                View view = viewArrH[i10];
                left = Math.min(left, view.getLeft());
                top = Math.min(top, view.getTop());
                right = Math.max(right, view.getRight());
                bottom = Math.max(bottom, view.getBottom());
            }
            this.f2236r = right;
            this.f2237s = bottom;
            this.f2238t = left;
            this.u = top;
            if (Float.isNaN(this.j)) {
                this.f2234p = (left + right) / 2;
            } else {
                this.f2234p = this.j;
            }
            if (Float.isNaN(this.f2229k)) {
                this.f2235q = (top + bottom) / 2;
            } else {
                this.f2235q = this.f2229k;
            }
        }
    }

    public final void o() {
        int i10;
        if (this.f2231m == null || (i10 = this.f2303b) == 0) {
            return;
        }
        View[] viewArr = this.f2239v;
        if (viewArr == null || viewArr.length != i10) {
            this.f2239v = new View[i10];
        }
        for (int i11 = 0; i11 < this.f2303b; i11++) {
            this.f2239v[i11] = this.f2231m.b(this.f2302a[i11]);
        }
    }

    @Override // androidx.constraintlayout.widget.ConstraintHelper, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.f2231m = (ConstraintLayout) getParent();
        int visibility = getVisibility();
        float elevation = getElevation();
        for (int i10 = 0; i10 < this.f2303b; i10++) {
            View viewB = this.f2231m.b(this.f2302a[i10]);
            if (viewB != null) {
                viewB.setVisibility(visibility);
                if (elevation > 0.0f) {
                    viewB.setTranslationZ(viewB.getTranslationZ() + elevation);
                }
            }
        }
    }

    public final void p() {
        if (this.f2231m == null) {
            return;
        }
        if (this.f2239v == null) {
            o();
        }
        n();
        double radians = Float.isNaN(this.f2230l) ? 0.0d : Math.toRadians(this.f2230l);
        float fSin = (float) Math.sin(radians);
        float fCos = (float) Math.cos(radians);
        float f10 = this.f2232n;
        float f11 = f10 * fCos;
        float f12 = this.f2233o;
        float f13 = (-f12) * fSin;
        float f14 = f10 * fSin;
        float f15 = f12 * fCos;
        for (int i10 = 0; i10 < this.f2303b; i10++) {
            View view = this.f2239v[i10];
            int right = (view.getRight() + view.getLeft()) / 2;
            int bottom = (view.getBottom() + view.getTop()) / 2;
            float f16 = right - this.f2234p;
            float f17 = bottom - this.f2235q;
            float f18 = (((f13 * f17) + (f11 * f16)) - f16) + this.f2240w;
            float f19 = (((f15 * f17) + (f16 * f14)) - f17) + this.f2241x;
            view.setTranslationX(f18);
            view.setTranslationY(f19);
            view.setScaleY(this.f2233o);
            view.setScaleX(this.f2232n);
            if (!Float.isNaN(this.f2230l)) {
                view.setRotation(this.f2230l);
            }
        }
    }

    @Override // android.view.View
    public void setElevation(float f10) {
        super.setElevation(f10);
        d();
    }

    @Override // android.view.View
    public void setPivotX(float f10) {
        this.j = f10;
        p();
    }

    @Override // android.view.View
    public void setPivotY(float f10) {
        this.f2229k = f10;
        p();
    }

    @Override // android.view.View
    public void setRotation(float f10) {
        this.f2230l = f10;
        p();
    }

    @Override // android.view.View
    public void setScaleX(float f10) {
        this.f2232n = f10;
        p();
    }

    @Override // android.view.View
    public void setScaleY(float f10) {
        this.f2233o = f10;
        p();
    }

    @Override // android.view.View
    public void setTranslationX(float f10) {
        this.f2240w = f10;
        p();
    }

    @Override // android.view.View
    public void setTranslationY(float f10) {
        this.f2241x = f10;
        p();
    }

    @Override // android.view.View
    public void setVisibility(int i10) {
        super.setVisibility(i10);
        d();
    }
}
