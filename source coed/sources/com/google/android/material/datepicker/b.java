package com.google.android.material.datepicker;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Paint;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f11666a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a f11667b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a f11668c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final a f11669d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a f11670e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final a f11671f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final a f11672g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Paint f11673h;

    public b(Context context) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(i9.b.c(context, R.attr.materialCalendarStyle, g.class.getCanonicalName()).data, n8.a.f28939p);
        this.f11666a = a.a(typedArrayObtainStyledAttributes.getResourceId(4, 0), context);
        this.f11672g = a.a(typedArrayObtainStyledAttributes.getResourceId(2, 0), context);
        this.f11667b = a.a(typedArrayObtainStyledAttributes.getResourceId(3, 0), context);
        this.f11668c = a.a(typedArrayObtainStyledAttributes.getResourceId(5, 0), context);
        ColorStateList colorStateListA = i9.c.a(context, typedArrayObtainStyledAttributes, 7);
        this.f11669d = a.a(typedArrayObtainStyledAttributes.getResourceId(9, 0), context);
        this.f11670e = a.a(typedArrayObtainStyledAttributes.getResourceId(8, 0), context);
        this.f11671f = a.a(typedArrayObtainStyledAttributes.getResourceId(10, 0), context);
        Paint paint = new Paint();
        this.f11673h = paint;
        paint.setColor(colorStateListA.getDefaultColor());
        typedArrayObtainStyledAttributes.recycle();
    }
}
