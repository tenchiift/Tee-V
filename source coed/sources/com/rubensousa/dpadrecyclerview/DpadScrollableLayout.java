package com.rubensousa.dpadrecyclerview;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Interpolator;
import android.widget.LinearLayout;
import za.q;

/* JADX INFO: loaded from: classes3.dex */
public final class DpadScrollableLayout extends LinearLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f21117a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f21118b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f21119c;

    public static final class a extends LinearLayout.LayoutParams {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f21120a;
    }

    public interface b {
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new a(-1, -2);
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    public final LinearLayout.LayoutParams generateDefaultLayoutParams() {
        return new a(-1, -2);
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        Context context = getContext();
        a aVar = new a(context, attributeSet);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, q.f37428b);
        aVar.f21120a = typedArrayObtainStyledAttributes.getBoolean(0, false);
        typedArrayObtainStyledAttributes.recycle();
        return aVar;
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    public final LinearLayout.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        Context context = getContext();
        a aVar = new a(context, attributeSet);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, q.f37428b);
        aVar.f21120a = typedArrayObtainStyledAttributes.getBoolean(0, false);
        typedArrayObtainStyledAttributes.recycle();
        return aVar;
    }

    public final int getHeaderHeight() {
        return this.f21117a;
    }

    @Override // android.view.ViewGroup
    public final void measureChildWithMargins(View view, int i10, int i11, int i12, int i13) {
        a aVar = (a) view.getLayoutParams();
        int childMeasureSpec = ViewGroup.getChildMeasureSpec(i10, getPaddingRight() + getPaddingLeft() + ((LinearLayout.LayoutParams) aVar).leftMargin + ((LinearLayout.LayoutParams) aVar).rightMargin + i11, ((LinearLayout.LayoutParams) aVar).width);
        int paddingBottom = getPaddingBottom() + getPaddingTop() + ((LinearLayout.LayoutParams) aVar).topMargin + ((LinearLayout.LayoutParams) aVar).bottomMargin + i13;
        view.measure(childMeasureSpec, aVar.f21120a ? ViewGroup.getChildMeasureSpec(1073741824, paddingBottom, getMeasuredHeight()) : ViewGroup.getChildMeasureSpec(i12, paddingBottom, ((LinearLayout.LayoutParams) aVar).height));
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        int i14 = this.f21119c ? -this.f21117a : this.f21118b;
        int childCount = getChildCount();
        this.f21118b = i14;
        this.f21119c = false;
        for (int i15 = 0; i15 < childCount; i15++) {
            View childAt = getChildAt(i15);
            if (childAt != null && childAt.getVisibility() != 8) {
                int measuredWidth = childAt.getMeasuredWidth();
                int measuredHeight = childAt.getMeasuredHeight();
                a aVar = (a) childAt.getLayoutParams();
                int paddingLeft = getPaddingLeft() + ((LinearLayout.LayoutParams) aVar).leftMargin;
                int i16 = ((LinearLayout.LayoutParams) aVar).topMargin + i14;
                childAt.layout(paddingLeft, i16, measuredWidth + paddingLeft, i16 + measuredHeight);
                i14 = measuredHeight + ((LinearLayout.LayoutParams) aVar).bottomMargin + i14;
            }
        }
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onMeasure(int i10, int i11) {
        super.onMeasure(i10, View.MeasureSpec.makeMeasureSpec(View.MeasureSpec.getSize(i11), 1073741824));
        int measuredHeight = getMeasuredHeight();
        super.onMeasure(i10, View.MeasureSpec.makeMeasureSpec(View.MeasureSpec.getSize(i11), 0));
        int childCount = getChildCount();
        int measuredHeight2 = 0;
        int measuredHeight3 = 0;
        for (int i12 = 0; i12 < childCount; i12++) {
            View childAt = getChildAt(i12);
            if (childAt != null) {
                if (((a) childAt.getLayoutParams()).f21120a) {
                    measuredHeight2 += measuredHeight;
                } else {
                    measuredHeight3 += childAt.getMeasuredHeight();
                    measuredHeight2 += childAt.getMeasuredHeight();
                }
            }
        }
        setMeasuredDimension(getMeasuredWidth(), measuredHeight2);
        this.f21119c = measuredHeight3 != this.f21117a;
        this.f21117a = measuredHeight3;
    }

    public final void setScrollDurationConfig(b bVar) {
    }

    public final void setScrollInterpolator(Interpolator interpolator) {
    }
}
