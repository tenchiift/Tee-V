package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.util.AttributeSet;
import android.view.View;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f1993a;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public o0 f1996d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public o0 f1997e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public o0 f1998f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f1995c = -1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final f f1994b = f.a();

    public c(View view) {
        this.f1993a = view;
    }

    public final void a() {
        View view = this.f1993a;
        Drawable background = view.getBackground();
        if (background != null) {
            int i10 = Build.VERSION.SDK_INT;
            if (i10 <= 21 ? i10 == 21 : this.f1996d != null) {
                if (this.f1998f == null) {
                    this.f1998f = new o0();
                }
                o0 o0Var = this.f1998f;
                o0Var.f2107a = null;
                o0Var.f2110d = false;
                o0Var.f2108b = null;
                o0Var.f2109c = false;
                WeakHashMap<View, t0.p0> weakHashMap = t0.i0.f33904a;
                ColorStateList colorStateListC = t0.i0.d.c(view);
                if (colorStateListC != null) {
                    o0Var.f2110d = true;
                    o0Var.f2107a = colorStateListC;
                }
                PorterDuff.Mode modeD = t0.i0.d.d(view);
                if (modeD != null) {
                    o0Var.f2109c = true;
                    o0Var.f2108b = modeD;
                }
                if (o0Var.f2110d || o0Var.f2109c) {
                    f.e(background, o0Var, view.getDrawableState());
                    return;
                }
            }
            o0 o0Var2 = this.f1997e;
            if (o0Var2 != null) {
                f.e(background, o0Var2, view.getDrawableState());
                return;
            }
            o0 o0Var3 = this.f1996d;
            if (o0Var3 != null) {
                f.e(background, o0Var3, view.getDrawableState());
            }
        }
    }

    public final ColorStateList b() {
        o0 o0Var = this.f1997e;
        if (o0Var != null) {
            return o0Var.f2107a;
        }
        return null;
    }

    public final PorterDuff.Mode c() {
        o0 o0Var = this.f1997e;
        if (o0Var != null) {
            return o0Var.f2108b;
        }
        return null;
    }

    public final void d(AttributeSet attributeSet, int i10) {
        ColorStateList colorStateListI;
        View view = this.f1993a;
        Context context = view.getContext();
        int[] iArr = i.a.f24180z;
        q0 q0VarE = q0.e(context, attributeSet, iArr, i10);
        TypedArray typedArray = q0VarE.f2114b;
        View view2 = this.f1993a;
        t0.i0.p(view2, view2.getContext(), iArr, attributeSet, q0VarE.f2114b, i10);
        try {
            if (typedArray.hasValue(0)) {
                this.f1995c = typedArray.getResourceId(0, -1);
                f fVar = this.f1994b;
                Context context2 = view.getContext();
                int i11 = this.f1995c;
                synchronized (fVar) {
                    colorStateListI = fVar.f2028a.i(i11, context2);
                }
                if (colorStateListI != null) {
                    g(colorStateListI);
                }
            }
            if (typedArray.hasValue(1)) {
                t0.i0.s(view, q0VarE.a(1));
            }
            if (typedArray.hasValue(2)) {
                PorterDuff.Mode modeC = b0.c(typedArray.getInt(2, -1), null);
                int i12 = Build.VERSION.SDK_INT;
                t0.i0.d.j(view, modeC);
                if (i12 == 21) {
                    Drawable background = view.getBackground();
                    boolean z10 = (t0.i0.d.c(view) == null && t0.i0.d.d(view) == null) ? false : true;
                    if (background != null && z10) {
                        if (background.isStateful()) {
                            background.setState(view.getDrawableState());
                        }
                        view.setBackground(background);
                    }
                }
            }
            q0VarE.f();
        } catch (Throwable th2) {
            q0VarE.f();
            throw th2;
        }
    }

    public final void e() {
        this.f1995c = -1;
        g(null);
        a();
    }

    public final void f(int i10) {
        ColorStateList colorStateListI;
        this.f1995c = i10;
        f fVar = this.f1994b;
        if (fVar != null) {
            Context context = this.f1993a.getContext();
            synchronized (fVar) {
                colorStateListI = fVar.f2028a.i(i10, context);
            }
        } else {
            colorStateListI = null;
        }
        g(colorStateListI);
        a();
    }

    public final void g(ColorStateList colorStateList) {
        if (colorStateList != null) {
            if (this.f1996d == null) {
                this.f1996d = new o0();
            }
            o0 o0Var = this.f1996d;
            o0Var.f2107a = colorStateList;
            o0Var.f2110d = true;
        } else {
            this.f1996d = null;
        }
        a();
    }

    public final void h(ColorStateList colorStateList) {
        if (this.f1997e == null) {
            this.f1997e = new o0();
        }
        o0 o0Var = this.f1997e;
        o0Var.f2107a = colorStateList;
        o0Var.f2110d = true;
        a();
    }

    public final void i(PorterDuff.Mode mode) {
        if (this.f1997e == null) {
            this.f1997e = new o0();
        }
        o0 o0Var = this.f1997e;
        o0Var.f2108b = mode;
        o0Var.f2109c = true;
        a();
    }
}
