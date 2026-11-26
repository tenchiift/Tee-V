package androidx.recyclerview.widget;

import android.graphics.Rect;
import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: loaded from: classes.dex */
public final class r extends t {
    @Override // androidx.recyclerview.widget.t
    public final int b(View view) {
        RecyclerView.p pVar = (RecyclerView.p) view.getLayoutParams();
        this.f4062a.getClass();
        return RecyclerView.o.E(view) + ((ViewGroup.MarginLayoutParams) pVar).rightMargin;
    }

    @Override // androidx.recyclerview.widget.t
    public final int c(View view) {
        RecyclerView.p pVar = (RecyclerView.p) view.getLayoutParams();
        this.f4062a.getClass();
        return RecyclerView.o.D(view) + ((ViewGroup.MarginLayoutParams) pVar).leftMargin + ((ViewGroup.MarginLayoutParams) pVar).rightMargin;
    }

    @Override // androidx.recyclerview.widget.t
    public final int d(View view) {
        RecyclerView.p pVar = (RecyclerView.p) view.getLayoutParams();
        this.f4062a.getClass();
        return RecyclerView.o.C(view) + ((ViewGroup.MarginLayoutParams) pVar).topMargin + ((ViewGroup.MarginLayoutParams) pVar).bottomMargin;
    }

    @Override // androidx.recyclerview.widget.t
    public final int e(View view) {
        RecyclerView.p pVar = (RecyclerView.p) view.getLayoutParams();
        this.f4062a.getClass();
        return RecyclerView.o.B(view) - ((ViewGroup.MarginLayoutParams) pVar).leftMargin;
    }

    @Override // androidx.recyclerview.widget.t
    public final int f() {
        return this.f4062a.f3790n;
    }

    @Override // androidx.recyclerview.widget.t
    public final int g() {
        RecyclerView.o oVar = this.f4062a;
        return oVar.f3790n - oVar.J();
    }

    @Override // androidx.recyclerview.widget.t
    public final int h() {
        return this.f4062a.J();
    }

    @Override // androidx.recyclerview.widget.t
    public final int i() {
        return this.f4062a.f3788l;
    }

    @Override // androidx.recyclerview.widget.t
    public final int j() {
        return this.f4062a.f3789m;
    }

    @Override // androidx.recyclerview.widget.t
    public final int k() {
        return this.f4062a.I();
    }

    @Override // androidx.recyclerview.widget.t
    public final int l() {
        RecyclerView.o oVar = this.f4062a;
        return (oVar.f3790n - oVar.I()) - oVar.J();
    }

    @Override // androidx.recyclerview.widget.t
    public final int m(View view) {
        RecyclerView.o oVar = this.f4062a;
        Rect rect = this.f4064c;
        oVar.O(rect, view);
        return rect.right;
    }

    @Override // androidx.recyclerview.widget.t
    public final int n(View view) {
        RecyclerView.o oVar = this.f4062a;
        Rect rect = this.f4064c;
        oVar.O(rect, view);
        return rect.left;
    }

    @Override // androidx.recyclerview.widget.t
    public final void o(int i10) {
        this.f4062a.W(i10);
    }
}
