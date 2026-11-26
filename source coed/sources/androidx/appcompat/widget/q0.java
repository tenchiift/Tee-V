package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.TypedValue;

/* JADX INFO: loaded from: classes.dex */
public final class q0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f2113a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final TypedArray f2114b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public TypedValue f2115c;

    public q0(Context context, TypedArray typedArray) {
        this.f2113a = context;
        this.f2114b = typedArray;
    }

    public static q0 e(Context context, AttributeSet attributeSet, int[] iArr, int i10) {
        return new q0(context, context.obtainStyledAttributes(attributeSet, iArr, i10, 0));
    }

    public final ColorStateList a(int i10) {
        int resourceId;
        ColorStateList colorStateListC;
        TypedArray typedArray = this.f2114b;
        return (!typedArray.hasValue(i10) || (resourceId = typedArray.getResourceId(i10, 0)) == 0 || (colorStateListC = j0.a.c(resourceId, this.f2113a)) == null) ? typedArray.getColorStateList(i10) : colorStateListC;
    }

    public final Drawable b(int i10) {
        int resourceId;
        TypedArray typedArray = this.f2114b;
        return (!typedArray.hasValue(i10) || (resourceId = typedArray.getResourceId(i10, 0)) == 0) ? typedArray.getDrawable(i10) : cc.f.d(resourceId, this.f2113a);
    }

    public final Drawable c(int i10) {
        int resourceId;
        Drawable drawableG;
        if (!this.f2114b.hasValue(i10) || (resourceId = this.f2114b.getResourceId(i10, 0)) == 0) {
            return null;
        }
        f fVarA = f.a();
        Context context = this.f2113a;
        synchronized (fVarA) {
            drawableG = fVarA.f2028a.g(context, true, resourceId);
        }
        return drawableG;
    }

    public final Typeface d(int i10, int i11, s.a aVar) {
        int resourceId = this.f2114b.getResourceId(i10, 0);
        if (resourceId == 0) {
            return null;
        }
        if (this.f2115c == null) {
            this.f2115c = new TypedValue();
        }
        TypedValue typedValue = this.f2115c;
        ThreadLocal<TypedValue> threadLocal = k0.h.f26118a;
        Context context = this.f2113a;
        if (context.isRestricted()) {
            return null;
        }
        return k0.h.c(context, resourceId, typedValue, i11, aVar, true, false);
    }

    public final void f() {
        this.f2114b.recycle();
    }
}
