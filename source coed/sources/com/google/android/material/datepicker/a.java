package com.google.android.material.datepicker;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.RippleDrawable;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Rect f11660a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ColorStateList f11661b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ColorStateList f11662c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ColorStateList f11663d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f11664e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final l9.k f11665f;

    public a(ColorStateList colorStateList, ColorStateList colorStateList2, ColorStateList colorStateList3, int i10, l9.k kVar, Rect rect) {
        cd.f.g(rect.left);
        cd.f.g(rect.top);
        cd.f.g(rect.right);
        cd.f.g(rect.bottom);
        this.f11660a = rect;
        this.f11661b = colorStateList2;
        this.f11662c = colorStateList;
        this.f11663d = colorStateList3;
        this.f11664e = i10;
        this.f11665f = kVar;
    }

    public static a a(int i10, Context context) {
        cd.f.f("Cannot create a CalendarItemStyle with a styleResId of 0", i10 != 0);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(i10, n8.a.f28940q);
        Rect rect = new Rect(typedArrayObtainStyledAttributes.getDimensionPixelOffset(0, 0), typedArrayObtainStyledAttributes.getDimensionPixelOffset(2, 0), typedArrayObtainStyledAttributes.getDimensionPixelOffset(1, 0), typedArrayObtainStyledAttributes.getDimensionPixelOffset(3, 0));
        ColorStateList colorStateListA = i9.c.a(context, typedArrayObtainStyledAttributes, 4);
        ColorStateList colorStateListA2 = i9.c.a(context, typedArrayObtainStyledAttributes, 9);
        ColorStateList colorStateListA3 = i9.c.a(context, typedArrayObtainStyledAttributes, 7);
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(8, 0);
        l9.k kVarA = l9.k.a(context, typedArrayObtainStyledAttributes.getResourceId(5, 0), typedArrayObtainStyledAttributes.getResourceId(6, 0)).a();
        typedArrayObtainStyledAttributes.recycle();
        return new a(colorStateListA, colorStateListA2, colorStateListA3, dimensionPixelSize, kVarA, rect);
    }

    public final void b(TextView textView) {
        l9.h hVar = new l9.h();
        l9.h hVar2 = new l9.h();
        l9.k kVar = this.f11665f;
        hVar.setShapeAppearanceModel(kVar);
        hVar2.setShapeAppearanceModel(kVar);
        hVar.o(this.f11662c);
        hVar.f27530b.f27564k = this.f11664e;
        hVar.invalidateSelf();
        l9.h.c cVar = hVar.f27530b;
        ColorStateList colorStateList = cVar.f27559e;
        ColorStateList colorStateList2 = this.f11663d;
        if (colorStateList != colorStateList2) {
            cVar.f27559e = colorStateList2;
            hVar.onStateChange(hVar.getState());
        }
        ColorStateList colorStateList3 = this.f11661b;
        textView.setTextColor(colorStateList3);
        RippleDrawable rippleDrawable = new RippleDrawable(colorStateList3.withAlpha(30), hVar, hVar2);
        Rect rect = this.f11660a;
        textView.setBackground(new InsetDrawable((Drawable) rippleDrawable, rect.left, rect.top, rect.right, rect.bottom));
    }
}
