package com.google.android.material.badge;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.text.TextPaint;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.FrameLayout;
import d9.g;
import d9.i;
import i9.d;
import java.lang.ref.WeakReference;
import java.text.NumberFormat;
import l9.h;
import l9.k;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class a extends Drawable implements g.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WeakReference<Context> f11361a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h f11362b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g f11363c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Rect f11364d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final BadgeState f11365e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f11366f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f11367g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f11368h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f11369i;
    public float j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f11370k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public WeakReference<View> f11371l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public WeakReference<FrameLayout> f11372m;

    public a(Context context) {
        d dVar;
        WeakReference<Context> weakReference = new WeakReference<>(context);
        this.f11361a = weakReference;
        i.c(context, i.f21652b, "Theme.MaterialComponents");
        this.f11364d = new Rect();
        g gVar = new g(this);
        this.f11363c = gVar;
        Paint.Align align = Paint.Align.CENTER;
        TextPaint textPaint = gVar.f21643a;
        textPaint.setTextAlign(align);
        BadgeState badgeState = new BadgeState(context);
        this.f11365e = badgeState;
        boolean zG = g();
        BadgeState.State state = badgeState.f11327b;
        h hVar = new h(k.a(context, zG ? state.f11343g.intValue() : state.f11341e.intValue(), g() ? state.f11344h.intValue() : state.f11342f.intValue()).a());
        this.f11362b = hVar;
        i();
        Context context2 = weakReference.get();
        if (context2 != null && gVar.f21649g != (dVar = new d(context2, state.f11340d.intValue()))) {
            gVar.c(dVar, context2);
            textPaint.setColor(state.f11339c.intValue());
            invalidateSelf();
            k();
            invalidateSelf();
        }
        int i10 = state.f11347l;
        if (i10 != -2) {
            this.f11368h = ((int) Math.pow(10.0d, ((double) i10) - 1.0d)) - 1;
        } else {
            this.f11368h = state.f11348m;
        }
        gVar.f21647e = true;
        k();
        invalidateSelf();
        gVar.f21647e = true;
        i();
        k();
        invalidateSelf();
        textPaint.setAlpha(getAlpha());
        invalidateSelf();
        ColorStateList colorStateListValueOf = ColorStateList.valueOf(state.f11338b.intValue());
        if (hVar.f27530b.f27558d != colorStateListValueOf) {
            hVar.o(colorStateListValueOf);
            invalidateSelf();
        }
        textPaint.setColor(state.f11339c.intValue());
        invalidateSelf();
        WeakReference<View> weakReference2 = this.f11371l;
        if (weakReference2 != null && weakReference2.get() != null) {
            View view = this.f11371l.get();
            WeakReference<FrameLayout> weakReference3 = this.f11372m;
            j(view, weakReference3 != null ? weakReference3.get() : null);
        }
        k();
        setVisible(state.f11355t.booleanValue(), false);
    }

    @Override // d9.g.b
    public final void a() {
        invalidateSelf();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void b(View view, View view2) {
        float y8;
        float x2;
        ViewParent parent;
        boolean z10;
        FrameLayout frameLayoutE = e();
        if (frameLayoutE == null) {
            float y9 = view.getY();
            x2 = view.getX();
            parent = view.getParent();
            y8 = y9;
        } else {
            y8 = 0.0f;
            x2 = 0.0f;
            parent = frameLayoutE;
        }
        while (true) {
            z10 = parent instanceof View;
            if (!z10 || parent == view2) {
                break;
            }
            ViewParent parent2 = parent.getParent();
            if (!(parent2 instanceof ViewGroup) || ((ViewGroup) parent2).getClipChildren()) {
                break;
            }
            View view3 = (View) parent;
            y8 += view3.getY();
            x2 += view3.getX();
            parent = parent.getParent();
        }
        if (z10) {
            float f10 = (this.f11367g - this.f11370k) + y8;
            float f11 = (this.f11366f - this.j) + x2;
            View view4 = (View) parent;
            float height = ((this.f11367g + this.f11370k) - view4.getHeight()) + y8;
            float width = ((this.f11366f + this.j) - view4.getWidth()) + x2;
            if (f10 < 0.0f) {
                this.f11367g = Math.abs(f10) + this.f11367g;
            }
            if (f11 < 0.0f) {
                this.f11366f = Math.abs(f11) + this.f11366f;
            }
            if (height > 0.0f) {
                this.f11367g -= Math.abs(height);
            }
            if (width > 0.0f) {
                this.f11366f -= Math.abs(width);
            }
        }
    }

    public final String c() {
        BadgeState badgeState = this.f11365e;
        BadgeState.State state = badgeState.f11327b;
        BadgeState.State state2 = badgeState.f11327b;
        String str = state.j;
        WeakReference<Context> weakReference = this.f11361a;
        if (str == null) {
            if (!h()) {
                return null;
            }
            int i10 = this.f11368h;
            if (i10 == -2 || f() <= i10) {
                return NumberFormat.getInstance(state2.f11349n).format(f());
            }
            Context context = weakReference.get();
            return context == null ? "" : String.format(state2.f11349n, context.getString(R.string.mtrl_exceed_max_badge_number_suffix), Integer.valueOf(i10), "+");
        }
        int i11 = state.f11347l;
        if (i11 == -2 || str == null || str.length() <= i11) {
            return str;
        }
        Context context2 = weakReference.get();
        if (context2 == null) {
            return "";
        }
        return String.format(context2.getString(R.string.m3_exceed_max_badge_text_suffix), str.substring(0, i11 - 1), "…");
    }

    public final CharSequence d() {
        Context context;
        if (!isVisible()) {
            return null;
        }
        BadgeState badgeState = this.f11365e;
        BadgeState.State state = badgeState.f11327b;
        BadgeState.State state2 = badgeState.f11327b;
        if (state.j != null) {
            CharSequence charSequence = state.f11350o;
            return charSequence != null ? charSequence : badgeState.f11327b.j;
        }
        if (!h()) {
            return state2.f11351p;
        }
        if (state2.f11352q == 0 || (context = this.f11361a.get()) == null) {
            return null;
        }
        int i10 = this.f11368h;
        return (i10 == -2 || f() <= i10) ? context.getResources().getQuantityString(state2.f11352q, f(), Integer.valueOf(f())) : context.getString(state2.f11353r, Integer.valueOf(i10));
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        String strC;
        if (getBounds().isEmpty() || getAlpha() == 0 || !isVisible()) {
            return;
        }
        this.f11362b.draw(canvas);
        if (!g() || (strC = c()) == null) {
            return;
        }
        Rect rect = new Rect();
        g gVar = this.f11363c;
        gVar.f21643a.getTextBounds(strC, 0, strC.length(), rect);
        float fExactCenterY = this.f11367g - rect.exactCenterY();
        canvas.drawText(strC, this.f11366f, rect.bottom <= 0 ? (int) fExactCenterY : Math.round(fExactCenterY), gVar.f21643a);
    }

    public final FrameLayout e() {
        WeakReference<FrameLayout> weakReference = this.f11372m;
        if (weakReference != null) {
            return weakReference.get();
        }
        return null;
    }

    public final int f() {
        int i10 = this.f11365e.f11327b.f11346k;
        if (i10 != -1) {
            return i10;
        }
        return 0;
    }

    public final boolean g() {
        return this.f11365e.f11327b.j != null || h();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getAlpha() {
        return this.f11365e.f11327b.f11345i;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicHeight() {
        return this.f11364d.height();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicWidth() {
        return this.f11364d.width();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        return -3;
    }

    public final boolean h() {
        BadgeState.State state = this.f11365e.f11327b;
        return state.j == null && state.f11346k != -1;
    }

    public final void i() {
        Context context = this.f11361a.get();
        if (context == null) {
            return;
        }
        boolean zG = g();
        BadgeState badgeState = this.f11365e;
        this.f11362b.setShapeAppearanceModel(k.a(context, zG ? badgeState.f11327b.f11343g.intValue() : badgeState.f11327b.f11341e.intValue(), g() ? badgeState.f11327b.f11344h.intValue() : badgeState.f11327b.f11342f.intValue()).a());
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean isStateful() {
        return false;
    }

    public final void j(View view, FrameLayout frameLayout) {
        this.f11371l = new WeakReference<>(view);
        this.f11372m = new WeakReference<>(frameLayout);
        ViewGroup viewGroup = (ViewGroup) view.getParent();
        viewGroup.setClipChildren(false);
        viewGroup.setClipToPadding(false);
        k();
        invalidateSelf();
    }

    /* JADX WARN: Code duplicated, block: B:45:0x0112 A[PHI: r13
      0x0112: PHI (r13v2 int) = (r13v1 int), (r13v8 int) binds: [B:41:0x00de, B:43:0x00ec] A[DONT_GENERATE, DONT_INLINE]] */
    public final void k() {
        float f10;
        float f11;
        float f12;
        float f13;
        float f14;
        float f15;
        float f16;
        float f17;
        WeakReference<Context> weakReference = this.f11361a;
        Context context = weakReference.get();
        WeakReference<View> weakReference2 = this.f11371l;
        View view = weakReference2 != null ? weakReference2.get() : null;
        if (context == null || view == null) {
            return;
        }
        Rect rect = new Rect();
        Rect rect2 = this.f11364d;
        rect.set(rect2);
        Rect rect3 = new Rect();
        view.getDrawingRect(rect3);
        WeakReference<FrameLayout> weakReference3 = this.f11372m;
        FrameLayout frameLayout = weakReference3 != null ? weakReference3.get() : null;
        if (frameLayout != null) {
            frameLayout.offsetDescendantRectToMyCoords(view, rect3);
        }
        boolean zG = g();
        BadgeState badgeState = this.f11365e;
        float f18 = zG ? badgeState.f11329d : badgeState.f11328c;
        this.f11369i = f18;
        if (f18 != -1.0f) {
            this.j = f18;
            this.f11370k = f18;
        } else {
            this.j = Math.round((g() ? badgeState.f11332g : badgeState.f11330e) / 2.0f);
            this.f11370k = Math.round((g() ? badgeState.f11333h : badgeState.f11331f) / 2.0f);
        }
        if (g()) {
            String strC = c();
            float f19 = this.j;
            g gVar = this.f11363c;
            this.j = Math.max(f19, (gVar.a(strC) / 2.0f) + badgeState.f11327b.u.intValue());
            float f20 = this.f11370k;
            if (gVar.f21647e) {
                gVar.b(strC);
                f17 = gVar.f21646d;
            } else {
                f17 = gVar.f21646d;
            }
            float fMax = Math.max(f20, (f17 / 2.0f) + badgeState.f11327b.f11356v.intValue());
            this.f11370k = fMax;
            this.j = Math.max(this.j, fMax);
        }
        BadgeState.State state = badgeState.f11327b;
        BadgeState.State state2 = badgeState.f11327b;
        int i10 = badgeState.f11335k;
        int iIntValue = state.f11358x.intValue();
        if (g()) {
            iIntValue = state.f11360z.intValue();
            Context context2 = weakReference.get();
            if (context2 != null) {
                f10 = -1.0f;
                iIntValue = o8.a.c(iIntValue, o8.a.b(0.0f, 1.0f, 0.3f, 1.0f, context2.getResources().getConfiguration().fontScale - 1.0f), iIntValue - state.C.intValue());
            } else {
                f10 = -1.0f;
            }
        } else {
            f10 = -1.0f;
        }
        if (i10 == 0) {
            iIntValue -= Math.round(this.f11370k);
        }
        int iIntValue2 = state.B.intValue() + iIntValue;
        int iIntValue3 = state2.f11354s.intValue();
        if (iIntValue3 == 8388691 || iIntValue3 == 8388693) {
            this.f11367g = rect3.bottom - iIntValue2;
        } else {
            this.f11367g = rect3.top + iIntValue2;
        }
        int iIntValue4 = g() ? state.f11359y.intValue() : state2.f11357w.intValue();
        if (i10 == 1) {
            iIntValue4 += g() ? badgeState.j : badgeState.f11334i;
        }
        int iIntValue5 = state.A.intValue() + iIntValue4;
        int iIntValue6 = state2.f11354s.intValue();
        if (iIntValue6 == 8388659 || iIntValue6 == 8388691) {
            if (badgeState.f11336l == 0) {
                if (view.getLayoutDirection() == 0) {
                    f11 = rect3.left + this.j;
                    f12 = (this.f11370k * 2.0f) - iIntValue5;
                    f13 = f11 - f12;
                } else {
                    f13 = (rect3.right - this.j) + ((this.f11370k * 2.0f) - iIntValue5);
                }
            } else if (view.getLayoutDirection() == 0) {
                f13 = (rect3.left - this.j) + iIntValue5;
            } else {
                f11 = rect3.right + this.j;
                f12 = iIntValue5;
                f13 = f11 - f12;
            }
            this.f11366f = f13;
        } else {
            if (badgeState.f11336l == 0) {
                if (view.getLayoutDirection() == 0) {
                    f14 = rect3.right + this.j;
                    f15 = iIntValue5;
                    f16 = f14 - f15;
                } else {
                    f16 = (rect3.left - this.j) + iIntValue5;
                }
            } else if (view.getLayoutDirection() == 0) {
                f16 = (rect3.right - this.j) + ((this.f11370k * 2.0f) - iIntValue5);
            } else {
                f14 = rect3.left + this.j;
                f15 = (this.f11370k * 2.0f) - iIntValue5;
                f16 = f14 - f15;
            }
            this.f11366f = f16;
        }
        if (state.D.booleanValue()) {
            ViewParent viewParentE = e();
            if (viewParentE == null) {
                viewParentE = view.getParent();
            }
            if ((viewParentE instanceof View) && (viewParentE.getParent() instanceof View)) {
                b(view, (View) viewParentE.getParent());
            }
        } else {
            b(view, null);
        }
        float f21 = this.f11366f;
        float f22 = this.f11367g;
        float f23 = this.j;
        float f24 = this.f11370k;
        rect2.set((int) (f21 - f23), (int) (f22 - f24), (int) (f21 + f23), (int) (f22 + f24));
        float f25 = this.f11369i;
        h hVar = this.f11362b;
        if (f25 != f10) {
            k.a aVarG = hVar.f27530b.f27555a.g();
            aVarG.f27588e = new l9.a(f25);
            aVarG.f27589f = new l9.a(f25);
            aVarG.f27590g = new l9.a(f25);
            aVarG.f27591h = new l9.a(f25);
            hVar.setShapeAppearanceModel(aVarG.a());
        }
        if (rect.equals(rect2)) {
            return;
        }
        hVar.setBounds(rect2);
    }

    @Override // android.graphics.drawable.Drawable, d9.g.b
    public final boolean onStateChange(int[] iArr) {
        return super.onStateChange(iArr);
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i10) {
        BadgeState badgeState = this.f11365e;
        badgeState.f11326a.f11345i = i10;
        badgeState.f11327b.f11345i = i10;
        this.f11363c.f21643a.setAlpha(getAlpha());
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
    }
}
