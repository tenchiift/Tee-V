package com.google.android.material.chip;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.ColorFilter;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.graphics.drawable.ShapeDrawable;
import android.graphics.drawable.shapes.OvalShape;
import android.text.SpannableStringBuilder;
import android.text.TextUtils;
import android.util.AttributeSet;
import d9.g;
import d9.m;
import i9.d;
import java.lang.ref.WeakReference;
import java.util.Arrays;
import l9.h;
import l9.k;
import o8.b;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class a extends h implements Drawable.Callback, g.b {
    public static final int[] P0 = {R.attr.state_enabled};
    public static final ShapeDrawable Q0 = new ShapeDrawable(new OvalShape());
    public int A0;
    public boolean B0;
    public int C0;
    public int D0;
    public ColorFilter E0;
    public PorterDuffColorFilter F0;
    public ColorStateList G0;
    public ColorStateList H;
    public PorterDuff.Mode H0;
    public ColorStateList I;
    public int[] I0;
    public float J;
    public ColorStateList J0;
    public float K;
    public WeakReference<InterfaceC0093a> K0;
    public ColorStateList L;
    public TextUtils.TruncateAt L0;
    public float M;
    public boolean M0;
    public ColorStateList N;
    public int N0;
    public CharSequence O;
    public boolean O0;
    public boolean P;
    public Drawable Q;
    public ColorStateList R;
    public float S;
    public boolean T;
    public boolean U;
    public Drawable V;
    public RippleDrawable W;
    public ColorStateList X;
    public float Y;
    public SpannableStringBuilder Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public boolean f11615a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public boolean f11616b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public Drawable f11617c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public ColorStateList f11618d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public b f11619e0;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public b f11620f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public float f11621g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public float f11622h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public float f11623i0;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public float f11624j0;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public float f11625k0;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public float f11626l0;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public float f11627m0;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public float f11628n0;
    public final Context o0;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public final Paint f11629p0;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public final Paint.FontMetrics f11630q0;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public final RectF f11631r0;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public final PointF f11632s0;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public final Path f11633t0;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public final g f11634u0;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public int f11635v0;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public int f11636w0;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public int f11637x0;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public int f11638y0;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public int f11639z0;

    /* JADX INFO: renamed from: com.google.android.material.chip.a$a, reason: collision with other inner class name */
    public interface InterfaceC0093a {
        void a();
    }

    public a(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, studio.scillarium.ottnavigator.R.attr.chipStyle, studio.scillarium.ottnavigator.R.style.Widget_MaterialComponents_Chip_Action);
        this.K = -1.0f;
        this.f11629p0 = new Paint(1);
        this.f11630q0 = new Paint.FontMetrics();
        this.f11631r0 = new RectF();
        this.f11632s0 = new PointF();
        this.f11633t0 = new Path();
        this.D0 = SnappyFramed.STREAM_IDENTIFIER_FLAG;
        this.H0 = PorterDuff.Mode.SRC_IN;
        this.K0 = new WeakReference<>(null);
        l(context);
        this.o0 = context;
        g gVar = new g(this);
        this.f11634u0 = gVar;
        this.O = "";
        gVar.f21643a.density = context.getResources().getDisplayMetrics().density;
        int[] iArr = P0;
        setState(iArr);
        S(iArr);
        this.M0 = true;
        Q0.setTint(-1);
    }

    public static boolean A(Drawable drawable) {
        return drawable != null && drawable.isStateful();
    }

    public static void b0(Drawable drawable) {
        if (drawable != null) {
            drawable.setCallback(null);
        }
    }

    public static boolean z(ColorStateList colorStateList) {
        return colorStateList != null && colorStateList.isStateful();
    }

    public final void B() {
        InterfaceC0093a interfaceC0093a = this.K0.get();
        if (interfaceC0093a != null) {
            interfaceC0093a.a();
        }
    }

    /* JADX WARN: Code duplicated, block: B:54:0x00a0  */
    public final boolean C(int[] iArr, int[] iArr2) {
        int colorForState;
        boolean z10;
        boolean z11;
        ColorStateList colorStateList;
        boolean zOnStateChange = super.onStateChange(iArr);
        ColorStateList colorStateList2 = this.H;
        int iD = d(colorStateList2 != null ? colorStateList2.getColorForState(iArr, this.f11635v0) : 0);
        boolean state = true;
        if (this.f11635v0 != iD) {
            this.f11635v0 = iD;
            zOnStateChange = true;
        }
        ColorStateList colorStateList3 = this.I;
        int iD2 = d(colorStateList3 != null ? colorStateList3.getColorForState(iArr, this.f11636w0) : 0);
        if (this.f11636w0 != iD2) {
            this.f11636w0 = iD2;
            zOnStateChange = true;
        }
        int iG = l0.a.g(iD2, iD);
        if ((this.f11637x0 != iG) | (this.f27530b.f27558d == null)) {
            this.f11637x0 = iG;
            o(ColorStateList.valueOf(iG));
            zOnStateChange = true;
        }
        ColorStateList colorStateList4 = this.L;
        int colorForState2 = colorStateList4 != null ? colorStateList4.getColorForState(iArr, this.f11638y0) : 0;
        if (this.f11638y0 != colorForState2) {
            this.f11638y0 = colorForState2;
            zOnStateChange = true;
        }
        if (this.J0 != null) {
            int[] iArr3 = j9.a.f25622a;
            boolean z12 = false;
            boolean z13 = false;
            for (int i10 : iArr) {
                if (i10 == 16842910) {
                    z12 = true;
                } else if (i10 == 16842908 || i10 == 16842919 || i10 == 16843623) {
                    z13 = true;
                }
            }
            if (z12 && z13) {
                colorForState = this.J0.getColorForState(iArr, this.f11639z0);
            } else {
                colorForState = 0;
            }
        } else {
            colorForState = 0;
        }
        if (this.f11639z0 != colorForState) {
            this.f11639z0 = colorForState;
        }
        d dVar = this.f11634u0.f21649g;
        int colorForState3 = (dVar == null || (colorStateList = dVar.f24493k) == null) ? 0 : colorStateList.getColorForState(iArr, this.A0);
        if (this.A0 != colorForState3) {
            this.A0 = colorForState3;
            zOnStateChange = true;
        }
        int[] state2 = getState();
        if (state2 == null) {
            z10 = false;
            break;
        }
        int length = state2.length;
        int i11 = 0;
        while (true) {
            if (i11 < length) {
                if (state2[i11] == 16842912) {
                    if (this.f11615a0) {
                        z10 = true;
                        break;
                    }
                } else {
                    i11++;
                }
            }
            z10 = false;
            break;
        }
        if (this.B0 == z10 || this.f11617c0 == null) {
            z11 = false;
        } else {
            float fW = w();
            this.B0 = z10;
            if (fW != w()) {
                zOnStateChange = true;
                z11 = true;
            } else {
                zOnStateChange = true;
                z11 = false;
            }
        }
        ColorStateList colorStateList5 = this.G0;
        int colorForState4 = colorStateList5 != null ? colorStateList5.getColorForState(iArr, this.C0) : 0;
        if (this.C0 != colorForState4) {
            this.C0 = colorForState4;
            ColorStateList colorStateList6 = this.G0;
            PorterDuff.Mode mode = this.H0;
            this.F0 = (colorStateList6 == null || mode == null) ? null : new PorterDuffColorFilter(colorStateList6.getColorForState(getState(), 0), mode);
        } else {
            state = zOnStateChange;
        }
        if (A(this.Q)) {
            state |= this.Q.setState(iArr);
        }
        if (A(this.f11617c0)) {
            state |= this.f11617c0.setState(iArr);
        }
        if (A(this.V)) {
            int[] iArr4 = new int[iArr.length + iArr2.length];
            System.arraycopy(iArr, 0, iArr4, 0, iArr.length);
            System.arraycopy(iArr2, 0, iArr4, iArr.length, iArr2.length);
            state |= this.V.setState(iArr4);
        }
        if (A(this.W)) {
            state |= this.W.setState(iArr2);
        }
        if (state) {
            invalidateSelf();
        }
        if (z11) {
            B();
        }
        return state;
    }

    public final void D(boolean z10) {
        if (this.f11615a0 != z10) {
            this.f11615a0 = z10;
            float fW = w();
            if (!z10 && this.B0) {
                this.B0 = false;
            }
            float fW2 = w();
            invalidateSelf();
            if (fW != fW2) {
                B();
            }
        }
    }

    public final void E(Drawable drawable) {
        if (this.f11617c0 != drawable) {
            float fW = w();
            this.f11617c0 = drawable;
            float fW2 = w();
            b0(this.f11617c0);
            u(this.f11617c0);
            invalidateSelf();
            if (fW != fW2) {
                B();
            }
        }
    }

    public final void F(ColorStateList colorStateList) {
        Drawable drawable;
        if (this.f11618d0 != colorStateList) {
            this.f11618d0 = colorStateList;
            if (this.f11616b0 && (drawable = this.f11617c0) != null && this.f11615a0) {
                drawable.setTintList(colorStateList);
            }
            onStateChange(getState());
        }
    }

    public final void G(boolean z10) {
        if (this.f11616b0 != z10) {
            boolean zY = Y();
            this.f11616b0 = z10;
            boolean zY2 = Y();
            if (zY != zY2) {
                if (zY2) {
                    u(this.f11617c0);
                } else {
                    b0(this.f11617c0);
                }
                invalidateSelf();
                B();
            }
        }
    }

    @Deprecated
    public final void H(float f10) {
        if (this.K != f10) {
            this.K = f10;
            k.a aVarG = this.f27530b.f27555a.g();
            aVarG.f27588e = new l9.a(f10);
            aVarG.f27589f = new l9.a(f10);
            aVarG.f27590g = new l9.a(f10);
            aVarG.f27591h = new l9.a(f10);
            setShapeAppearanceModel(aVarG.a());
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1 */
    /* JADX WARN: Type inference failed for: r0v2, types: [android.graphics.drawable.Drawable] */
    /* JADX WARN: Type inference failed for: r0v7 */
    /* JADX WARN: Type inference failed for: r0v8 */
    public final void I(Drawable drawable) {
        ?? A;
        Object obj = this.Q;
        if (obj == null) {
            A = 0;
        } else if (obj instanceof m0.d) {
            A = obj;
            A = ((m0.d) obj).a();
        }
        if (A != drawable) {
            float fW = w();
            this.Q = drawable != null ? m0.a.g(drawable).mutate() : null;
            float fW2 = w();
            b0(A);
            if (Z()) {
                u(this.Q);
            }
            invalidateSelf();
            if (fW != fW2) {
                B();
            }
        }
    }

    public final void J(float f10) {
        if (this.S != f10) {
            float fW = w();
            this.S = f10;
            float fW2 = w();
            invalidateSelf();
            if (fW != fW2) {
                B();
            }
        }
    }

    public final void K(ColorStateList colorStateList) {
        this.T = true;
        if (this.R != colorStateList) {
            this.R = colorStateList;
            if (Z()) {
                this.Q.setTintList(colorStateList);
            }
            onStateChange(getState());
        }
    }

    public final void L(boolean z10) {
        if (this.P != z10) {
            boolean Z = Z();
            this.P = z10;
            boolean Z2 = Z();
            if (Z != Z2) {
                if (Z2) {
                    u(this.Q);
                } else {
                    b0(this.Q);
                }
                invalidateSelf();
                B();
            }
        }
    }

    public final void M(ColorStateList colorStateList) {
        if (this.L != colorStateList) {
            this.L = colorStateList;
            if (this.O0) {
                h.c cVar = this.f27530b;
                if (cVar.f27559e != colorStateList) {
                    cVar.f27559e = colorStateList;
                    onStateChange(getState());
                }
            }
            onStateChange(getState());
        }
    }

    public final void N(float f10) {
        if (this.M != f10) {
            this.M = f10;
            this.f11629p0.setStrokeWidth(f10);
            if (this.O0) {
                this.f27530b.f27564k = f10;
                invalidateSelf();
            }
            invalidateSelf();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1 */
    /* JADX WARN: Type inference failed for: r0v2, types: [android.graphics.drawable.Drawable] */
    /* JADX WARN: Type inference failed for: r0v7 */
    /* JADX WARN: Type inference failed for: r0v8 */
    public final void O(Drawable drawable) {
        ?? A;
        Object obj = this.V;
        if (obj == null) {
            A = 0;
        } else if (obj instanceof m0.d) {
            A = obj;
            A = ((m0.d) obj).a();
        }
        if (A != drawable) {
            float fX = x();
            this.V = drawable != null ? m0.a.g(drawable).mutate() : null;
            this.W = new RippleDrawable(j9.a.c(this.N), this.V, Q0);
            float fX2 = x();
            b0(A);
            if (a0()) {
                u(this.V);
            }
            invalidateSelf();
            if (fX != fX2) {
                B();
            }
        }
    }

    public final void P(float f10) {
        if (this.f11627m0 != f10) {
            this.f11627m0 = f10;
            invalidateSelf();
            if (a0()) {
                B();
            }
        }
    }

    public final void Q(float f10) {
        if (this.Y != f10) {
            this.Y = f10;
            invalidateSelf();
            if (a0()) {
                B();
            }
        }
    }

    public final void R(float f10) {
        if (this.f11626l0 != f10) {
            this.f11626l0 = f10;
            invalidateSelf();
            if (a0()) {
                B();
            }
        }
    }

    public final boolean S(int[] iArr) {
        if (Arrays.equals(this.I0, iArr)) {
            return false;
        }
        this.I0 = iArr;
        if (a0()) {
            return C(getState(), iArr);
        }
        return false;
    }

    public final void T(ColorStateList colorStateList) {
        if (this.X != colorStateList) {
            this.X = colorStateList;
            if (a0()) {
                this.V.setTintList(colorStateList);
            }
            onStateChange(getState());
        }
    }

    public final void U(boolean z10) {
        if (this.U != z10) {
            boolean zA0 = a0();
            this.U = z10;
            boolean zA1 = a0();
            if (zA0 != zA1) {
                if (zA1) {
                    u(this.V);
                } else {
                    b0(this.V);
                }
                invalidateSelf();
                B();
            }
        }
    }

    public final void V(float f10) {
        if (this.f11623i0 != f10) {
            float fW = w();
            this.f11623i0 = f10;
            float fW2 = w();
            invalidateSelf();
            if (fW != fW2) {
                B();
            }
        }
    }

    public final void W(float f10) {
        if (this.f11622h0 != f10) {
            float fW = w();
            this.f11622h0 = f10;
            float fW2 = w();
            invalidateSelf();
            if (fW != fW2) {
                B();
            }
        }
    }

    public final void X(ColorStateList colorStateList) {
        if (this.N != colorStateList) {
            this.N = colorStateList;
            this.J0 = null;
            onStateChange(getState());
        }
    }

    public final boolean Y() {
        return this.f11616b0 && this.f11617c0 != null && this.B0;
    }

    public final boolean Z() {
        return this.P && this.Q != null;
    }

    @Override // d9.g.b
    public final void a() {
        B();
        invalidateSelf();
    }

    public final boolean a0() {
        return this.U && this.V != null;
    }

    /*  JADX ERROR: Type inference failed
        jadx.core.utils.exceptions.JadxOverflowException: Type inference error: updates count limit reached with updateSeq = 7361. Try increasing type updates limit count.
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:79)
        */
    @Override // l9.h, android.graphics.drawable.Drawable
    public final void draw(android.graphics.Canvas r23) {
        /*
            Method dump skipped, instruction units count: 736
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.google.android.material.chip.a.draw(android.graphics.Canvas):void");
    }

    @Override // l9.h, android.graphics.drawable.Drawable
    public final int getAlpha() {
        return this.D0;
    }

    @Override // android.graphics.drawable.Drawable
    public final ColorFilter getColorFilter() {
        return this.E0;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicHeight() {
        return (int) this.J;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicWidth() {
        return Math.min(Math.round(x() + this.f11634u0.a(this.O.toString()) + w() + this.f11621g0 + this.f11624j0 + this.f11625k0 + this.f11628n0), this.N0);
    }

    @Override // l9.h, android.graphics.drawable.Drawable
    public final int getOpacity() {
        return -3;
    }

    @Override // l9.h, android.graphics.drawable.Drawable
    public final void getOutline(Outline outline) {
        Outline outline2;
        if (this.O0) {
            super.getOutline(outline);
            return;
        }
        Rect bounds = getBounds();
        if (bounds.isEmpty()) {
            outline2 = outline;
            outline2.setRoundRect(0, 0, getIntrinsicWidth(), (int) this.J, this.K);
        } else {
            outline.setRoundRect(bounds, this.K);
            outline2 = outline;
        }
        outline2.setAlpha(this.D0 / 255.0f);
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public final void invalidateDrawable(Drawable drawable) {
        Drawable.Callback callback = getCallback();
        if (callback != null) {
            callback.invalidateDrawable(this);
        }
    }

    @Override // l9.h, android.graphics.drawable.Drawable
    public final boolean isStateful() {
        ColorStateList colorStateList;
        if (z(this.H) || z(this.I) || z(this.L)) {
            return true;
        }
        d dVar = this.f11634u0.f21649g;
        if (dVar == null || (colorStateList = dVar.f24493k) == null || !colorStateList.isStateful()) {
            return (this.f11616b0 && this.f11617c0 != null && this.f11615a0) || A(this.Q) || A(this.f11617c0) || z(this.G0);
        }
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean onLayoutDirectionChanged(int i10) {
        boolean zOnLayoutDirectionChanged = super.onLayoutDirectionChanged(i10);
        if (Z()) {
            zOnLayoutDirectionChanged |= m0.a.c(this.Q, i10);
        }
        if (Y()) {
            zOnLayoutDirectionChanged |= m0.a.c(this.f11617c0, i10);
        }
        if (a0()) {
            zOnLayoutDirectionChanged |= m0.a.c(this.V, i10);
        }
        if (!zOnLayoutDirectionChanged) {
            return true;
        }
        invalidateSelf();
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean onLevelChange(int i10) {
        boolean zOnLevelChange = super.onLevelChange(i10);
        if (Z()) {
            zOnLevelChange |= this.Q.setLevel(i10);
        }
        if (Y()) {
            zOnLevelChange |= this.f11617c0.setLevel(i10);
        }
        if (a0()) {
            zOnLevelChange |= this.V.setLevel(i10);
        }
        if (zOnLevelChange) {
            invalidateSelf();
        }
        return zOnLevelChange;
    }

    @Override // l9.h, android.graphics.drawable.Drawable, d9.g.b
    public final boolean onStateChange(int[] iArr) {
        if (this.O0) {
            super.onStateChange(iArr);
        }
        return C(iArr, this.I0);
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public final void scheduleDrawable(Drawable drawable, Runnable runnable, long j) {
        Drawable.Callback callback = getCallback();
        if (callback != null) {
            callback.scheduleDrawable(this, runnable, j);
        }
    }

    @Override // l9.h, android.graphics.drawable.Drawable
    public final void setAlpha(int i10) {
        if (this.D0 != i10) {
            this.D0 = i10;
            invalidateSelf();
        }
    }

    @Override // l9.h, android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
        if (this.E0 != colorFilter) {
            this.E0 = colorFilter;
            invalidateSelf();
        }
    }

    @Override // l9.h, android.graphics.drawable.Drawable
    public final void setTintList(ColorStateList colorStateList) {
        if (this.G0 != colorStateList) {
            this.G0 = colorStateList;
            onStateChange(getState());
        }
    }

    @Override // l9.h, android.graphics.drawable.Drawable
    public final void setTintMode(PorterDuff.Mode mode) {
        if (this.H0 != mode) {
            this.H0 = mode;
            ColorStateList colorStateList = this.G0;
            this.F0 = (colorStateList == null || mode == null) ? null : new PorterDuffColorFilter(colorStateList.getColorForState(getState(), 0), mode);
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean setVisible(boolean z10, boolean z11) {
        boolean visible = super.setVisible(z10, z11);
        if (Z()) {
            visible |= this.Q.setVisible(z10, z11);
        }
        if (Y()) {
            visible |= this.f11617c0.setVisible(z10, z11);
        }
        if (a0()) {
            visible |= this.V.setVisible(z10, z11);
        }
        if (visible) {
            invalidateSelf();
        }
        return visible;
    }

    public final void u(Drawable drawable) {
        if (drawable == null) {
            return;
        }
        drawable.setCallback(this);
        m0.a.c(drawable, m0.a.b(this));
        drawable.setLevel(getLevel());
        drawable.setVisible(isVisible(), false);
        if (drawable == this.V) {
            if (drawable.isStateful()) {
                drawable.setState(this.I0);
            }
            drawable.setTintList(this.X);
            return;
        }
        Drawable drawable2 = this.Q;
        if (drawable == drawable2 && this.T) {
            drawable2.setTintList(this.R);
        }
        if (drawable.isStateful()) {
            drawable.setState(getState());
        }
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public final void unscheduleDrawable(Drawable drawable, Runnable runnable) {
        Drawable.Callback callback = getCallback();
        if (callback != null) {
            callback.unscheduleDrawable(this, runnable);
        }
    }

    public final void v(Rect rect, RectF rectF) {
        rectF.setEmpty();
        if (Z() || Y()) {
            float f10 = this.f11621g0 + this.f11622h0;
            Drawable drawable = this.B0 ? this.f11617c0 : this.Q;
            float intrinsicWidth = this.S;
            if (intrinsicWidth <= 0.0f && drawable != null) {
                intrinsicWidth = drawable.getIntrinsicWidth();
            }
            if (m0.a.b(this) == 0) {
                float f11 = rect.left + f10;
                rectF.left = f11;
                rectF.right = f11 + intrinsicWidth;
            } else {
                float f12 = rect.right - f10;
                rectF.right = f12;
                rectF.left = f12 - intrinsicWidth;
            }
            Drawable drawable2 = this.B0 ? this.f11617c0 : this.Q;
            float fCeil = this.S;
            if (fCeil <= 0.0f && drawable2 != null) {
                fCeil = (float) Math.ceil(m.a(24, this.o0));
                if (drawable2.getIntrinsicHeight() <= fCeil) {
                    fCeil = drawable2.getIntrinsicHeight();
                }
            }
            float fExactCenterY = rect.exactCenterY() - (fCeil / 2.0f);
            rectF.top = fExactCenterY;
            rectF.bottom = fExactCenterY + fCeil;
        }
    }

    public final float w() {
        if (!Z() && !Y()) {
            return 0.0f;
        }
        float f10 = this.f11622h0;
        Drawable drawable = this.B0 ? this.f11617c0 : this.Q;
        float intrinsicWidth = this.S;
        if (intrinsicWidth <= 0.0f && drawable != null) {
            intrinsicWidth = drawable.getIntrinsicWidth();
        }
        return intrinsicWidth + f10 + this.f11623i0;
    }

    public final float x() {
        if (a0()) {
            return this.f11626l0 + this.Y + this.f11627m0;
        }
        return 0.0f;
    }

    public final float y() {
        if (!this.O0) {
            return this.K;
        }
        float[] fArr = this.C;
        return fArr != null ? fArr[3] : this.f27530b.f27555a.f27577e.a(h());
    }
}
