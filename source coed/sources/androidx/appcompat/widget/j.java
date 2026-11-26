package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.util.AttributeSet;
import android.widget.ImageView;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ImageView f2077a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public o0 f2078b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public o0 f2079c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f2080d = 0;

    public j(ImageView imageView) {
        this.f2077a = imageView;
    }

    public final void a() {
        ImageView imageView = this.f2077a;
        Drawable drawable = imageView.getDrawable();
        if (drawable != null) {
            b0.a(drawable);
        }
        if (drawable != null) {
            int i10 = Build.VERSION.SDK_INT;
            if (i10 <= 21 && i10 == 21) {
                if (this.f2079c == null) {
                    this.f2079c = new o0();
                }
                o0 o0Var = this.f2079c;
                o0Var.f2107a = null;
                o0Var.f2110d = false;
                o0Var.f2108b = null;
                o0Var.f2109c = false;
                ColorStateList imageTintList = imageView.getImageTintList();
                if (imageTintList != null) {
                    o0Var.f2110d = true;
                    o0Var.f2107a = imageTintList;
                }
                PorterDuff.Mode imageTintMode = imageView.getImageTintMode();
                if (imageTintMode != null) {
                    o0Var.f2109c = true;
                    o0Var.f2108b = imageTintMode;
                }
                if (o0Var.f2110d || o0Var.f2109c) {
                    f.e(drawable, o0Var, imageView.getDrawableState());
                    return;
                }
            }
            o0 o0Var2 = this.f2078b;
            if (o0Var2 != null) {
                f.e(drawable, o0Var2, imageView.getDrawableState());
            }
        }
    }

    public final void b(AttributeSet attributeSet, int i10) {
        Drawable drawable;
        Drawable drawable2;
        int resourceId;
        ImageView imageView = this.f2077a;
        Context context = imageView.getContext();
        int[] iArr = i.a.f24162f;
        q0 q0VarE = q0.e(context, attributeSet, iArr, i10);
        TypedArray typedArray = q0VarE.f2114b;
        t0.i0.p(imageView, imageView.getContext(), iArr, attributeSet, q0VarE.f2114b, i10);
        try {
            Drawable drawable3 = imageView.getDrawable();
            if (drawable3 == null && (resourceId = typedArray.getResourceId(1, -1)) != -1 && (drawable3 = cc.f.d(resourceId, imageView.getContext())) != null) {
                imageView.setImageDrawable(drawable3);
            }
            if (drawable3 != null) {
                b0.a(drawable3);
            }
            if (typedArray.hasValue(2)) {
                ColorStateList colorStateListA = q0VarE.a(2);
                int i11 = Build.VERSION.SDK_INT;
                imageView.setImageTintList(colorStateListA);
                if (i11 == 21 && (drawable2 = imageView.getDrawable()) != null && imageView.getImageTintList() != null) {
                    if (drawable2.isStateful()) {
                        drawable2.setState(imageView.getDrawableState());
                    }
                    imageView.setImageDrawable(drawable2);
                }
            }
            if (typedArray.hasValue(3)) {
                PorterDuff.Mode modeC = b0.c(typedArray.getInt(3, -1), null);
                int i12 = Build.VERSION.SDK_INT;
                imageView.setImageTintMode(modeC);
                if (i12 == 21 && (drawable = imageView.getDrawable()) != null && imageView.getImageTintList() != null) {
                    if (drawable.isStateful()) {
                        drawable.setState(imageView.getDrawableState());
                    }
                    imageView.setImageDrawable(drawable);
                }
            }
        } finally {
            q0VarE.f();
        }
    }
}
