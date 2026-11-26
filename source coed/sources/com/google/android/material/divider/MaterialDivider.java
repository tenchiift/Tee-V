package com.google.android.material.divider;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.util.AttributeSet;
import android.view.View;
import d9.i;
import i9.c;
import l9.h;
import o9.a;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class MaterialDivider extends View {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h f11755a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f11756b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f11757c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f11758d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11759e;

    public MaterialDivider(Context context, AttributeSet attributeSet) {
        super(a.a(context, attributeSet, R.attr.materialDividerStyle, R.style.Widget_MaterialComponents_MaterialDivider), attributeSet, R.attr.materialDividerStyle);
        Context context2 = getContext();
        this.f11755a = new h();
        TypedArray typedArrayD = i.d(context2, attributeSet, n8.a.f28942s, R.attr.materialDividerStyle, R.style.Widget_MaterialComponents_MaterialDivider, new int[0]);
        this.f11756b = typedArrayD.getDimensionPixelSize(3, getResources().getDimensionPixelSize(R.dimen.material_divider_thickness));
        this.f11758d = typedArrayD.getDimensionPixelOffset(2, 0);
        this.f11759e = typedArrayD.getDimensionPixelOffset(1, 0);
        setDividerColor(c.a(context2, typedArrayD, 0).getDefaultColor());
        typedArrayD.recycle();
    }

    public int getDividerColor() {
        return this.f11757c;
    }

    public int getDividerInsetEnd() {
        return this.f11759e;
    }

    public int getDividerInsetStart() {
        return this.f11758d;
    }

    public int getDividerThickness() {
        return this.f11756b;
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        int width;
        int i10;
        super.onDraw(canvas);
        boolean z10 = getLayoutDirection() == 1;
        int i11 = z10 ? this.f11759e : this.f11758d;
        if (z10) {
            width = getWidth();
            i10 = this.f11758d;
        } else {
            width = getWidth();
            i10 = this.f11759e;
        }
        int i12 = width - i10;
        int bottom = getBottom() - getTop();
        h hVar = this.f11755a;
        hVar.setBounds(i11, 0, i12, bottom);
        hVar.draw(canvas);
    }

    @Override // android.view.View
    public final void onMeasure(int i10, int i11) {
        super.onMeasure(i10, i11);
        int mode = View.MeasureSpec.getMode(i11);
        int measuredHeight = getMeasuredHeight();
        if (mode == Integer.MIN_VALUE || mode == 0) {
            int i12 = this.f11756b;
            if (i12 > 0 && measuredHeight != i12) {
                measuredHeight = i12;
            }
            setMeasuredDimension(getMeasuredWidth(), measuredHeight);
        }
    }

    public void setDividerColor(int i10) {
        if (this.f11757c != i10) {
            this.f11757c = i10;
            this.f11755a.o(ColorStateList.valueOf(i10));
            invalidate();
        }
    }

    public void setDividerColorResource(int i10) {
        setDividerColor(j0.a.b(i10, getContext()));
    }

    public void setDividerInsetEnd(int i10) {
        this.f11759e = i10;
    }

    public void setDividerInsetEndResource(int i10) {
        setDividerInsetEnd(getContext().getResources().getDimensionPixelOffset(i10));
    }

    public void setDividerInsetStart(int i10) {
        this.f11758d = i10;
    }

    public void setDividerInsetStartResource(int i10) {
        setDividerInsetStart(getContext().getResources().getDimensionPixelOffset(i10));
    }

    public void setDividerThickness(int i10) {
        if (this.f11756b != i10) {
            this.f11756b = i10;
            requestLayout();
        }
    }

    public void setDividerThicknessResource(int i10) {
        setDividerThickness(getContext().getResources().getDimensionPixelSize(i10));
    }
}
