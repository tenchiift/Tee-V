package com.google.android.material.carousel;

import ah.o;
import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import androidx.appcompat.view.menu.r;
import androidx.recyclerview.widget.RecyclerView;
import com.huawei.hms.framework.common.NetworkUtil;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import studio.scillarium.ottnavigator.R;
import u8.d;
import u8.e;
import u8.f;
import u8.g;
import u8.h;
import u8.i;

/* JADX INFO: loaded from: classes.dex */
public class CarouselLayoutManager extends RecyclerView.o implements RecyclerView.y.b {
    public int A;
    public int B;
    public final int C;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f11523p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f11524q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f11525r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final a f11526s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final i f11527t;
    public c u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public com.google.android.material.carousel.b f11528v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public int f11529w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public HashMap f11530x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public f f11531y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final View.OnLayoutChangeListener f11532z;

    public static class a extends RecyclerView.n {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Paint f11533a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public List<com.google.android.material.carousel.b.C0092b> f11534b;

        public a() {
            Paint paint = new Paint();
            this.f11533a = paint;
            this.f11534b = DesugarCollections.unmodifiableList(new ArrayList());
            paint.setStrokeWidth(5.0f);
            paint.setColor(-65281);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.n
        public final void e(Canvas canvas, RecyclerView recyclerView) {
            Canvas canvas2;
            float dimension = recyclerView.getResources().getDimension(R.dimen.m3_carousel_debug_keyline_width);
            Paint paint = this.f11533a;
            paint.setStrokeWidth(dimension);
            for (com.google.android.material.carousel.b.C0092b c0092b : this.f11534b) {
                paint.setColor(l0.a.c(-65281, c0092b.f11557c, -16776961));
                if (((CarouselLayoutManager) recyclerView.getLayoutManager()).c1()) {
                    canvas2 = canvas;
                    canvas2.drawLine(c0092b.f11556b, ((CarouselLayoutManager) recyclerView.getLayoutManager()).f11531y.g(), c0092b.f11556b, ((CarouselLayoutManager) recyclerView.getLayoutManager()).f11531y.c(), paint);
                } else {
                    float fD = ((CarouselLayoutManager) recyclerView.getLayoutManager()).f11531y.d();
                    float f10 = c0092b.f11556b;
                    float fE = ((CarouselLayoutManager) recyclerView.getLayoutManager()).f11531y.e();
                    float f11 = c0092b.f11556b;
                    canvas2 = canvas;
                    canvas2.drawLine(fD, f10, fE, f11, paint);
                }
                canvas = canvas2;
            }
        }
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final com.google.android.material.carousel.b.C0092b f11535a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final com.google.android.material.carousel.b.C0092b f11536b;

        public b(com.google.android.material.carousel.b.C0092b c0092b, com.google.android.material.carousel.b.C0092b c0092b2) {
            if (c0092b.f11555a > c0092b2.f11555a) {
                throw new IllegalArgumentException();
            }
            this.f11535a = c0092b;
            this.f11536b = c0092b2;
        }
    }

    public CarouselLayoutManager() {
        i iVar = new i();
        this.f11526s = new a();
        this.f11529w = 0;
        this.f11532z = new View.OnLayoutChangeListener() { // from class: u8.b
            @Override // android.view.View.OnLayoutChangeListener
            public final void onLayoutChange(View view, int i10, int i11, int i12, int i13, int i14, int i15, int i16, int i17) {
                if (i12 - i10 == i16 - i14 && i13 - i11 == i17 - i15) {
                    return;
                }
                view.post(new o(this.f34711a, 8));
            }
        };
        this.B = -1;
        this.C = 0;
        this.f11527t = iVar;
        h1();
        j1(0);
    }

    @SuppressLint({"UnknownNullness"})
    public CarouselLayoutManager(Context context, AttributeSet attributeSet, int i10, int i11) {
        this.f11526s = new a();
        this.f11529w = 0;
        this.f11532z = new View.OnLayoutChangeListener() { // from class: u8.b
            @Override // android.view.View.OnLayoutChangeListener
            public final void onLayoutChange(View view, int i12, int i13, int i14, int i15, int i16, int i17, int i18, int i19) {
                if (i14 - i12 == i18 - i16 && i15 - i13 == i19 - i17) {
                    return;
                }
                view.post(new o(this.f34711a, 8));
            }
        };
        this.B = -1;
        this.C = 0;
        this.f11527t = new i();
        h1();
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, n8.a.f28928d);
            this.C = typedArrayObtainStyledAttributes.getInt(0, 0);
            h1();
            j1(typedArrayObtainStyledAttributes.getInt(0, 0));
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public static b b1(List<com.google.android.material.carousel.b.C0092b> list, float f10, boolean z10) {
        float f11 = Float.MAX_VALUE;
        float f12 = Float.MAX_VALUE;
        float f13 = Float.MAX_VALUE;
        float f14 = -3.4028235E38f;
        int i10 = -1;
        int i11 = -1;
        int i12 = -1;
        int i13 = -1;
        for (int i14 = 0; i14 < list.size(); i14++) {
            com.google.android.material.carousel.b.C0092b c0092b = list.get(i14);
            float f15 = z10 ? c0092b.f11556b : c0092b.f11555a;
            float fAbs = Math.abs(f15 - f10);
            if (f15 <= f10 && fAbs <= f11) {
                i10 = i14;
                f11 = fAbs;
            }
            if (f15 > f10 && fAbs <= f12) {
                i12 = i14;
                f12 = fAbs;
            }
            if (f15 <= f13) {
                i11 = i14;
                f13 = f15;
            }
            if (f15 > f14) {
                i13 = i14;
                f14 = f15;
            }
        }
        if (i10 == -1) {
            i10 = i11;
        }
        if (i12 == -1) {
            i12 = i13;
        }
        return new b(list.get(i10), list.get(i12));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void A(Rect rect, View view) {
        super.A(rect, view);
        float fCenterY = rect.centerY();
        if (c1()) {
            fCenterY = rect.centerX();
        }
        b bVarB1 = b1(this.f11528v.f11542c, fCenterY, true);
        com.google.android.material.carousel.b.C0092b c0092b = bVarB1.f11535a;
        float f10 = c0092b.f11558d;
        com.google.android.material.carousel.b.C0092b c0092b2 = bVarB1.f11536b;
        float fB = o8.a.b(f10, c0092b2.f11558d, c0092b.f11556b, c0092b2.f11556b, fCenterY);
        float fWidth = c1() ? (rect.width() - fB) / 2.0f : 0.0f;
        float fHeight = c1() ? 0.0f : (rect.height() - fB) / 2.0f;
        rect.set((int) (rect.left + fWidth), (int) (rect.top + fHeight), (int) (rect.right - fWidth), (int) (rect.bottom - fHeight));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int B0(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        if (c1()) {
            return i1(i10, vVar, zVar);
        }
        return 0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void C0(int i10) {
        this.B = i10;
        if (this.u == null) {
            return;
        }
        this.f11523p = Z0(i10, Y0(i10));
        this.f11529w = androidx.appcompat.widget.i.h(i10, 0, Math.max(0, G() - 1));
        l1(this.u);
        A0();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int D0(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        if (f()) {
            return i1(i10, vVar, zVar);
        }
        return 0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void M0(RecyclerView recyclerView, int i10) {
        u8.c cVar = new u8.c(this, recyclerView.getContext());
        cVar.f3818a = i10;
        N0(cVar);
    }

    public final float P0(float f10, float f11) {
        return d1() ? f10 - f11 : f10 + f11;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean Q() {
        return true;
    }

    public final void Q0(RecyclerView.v vVar, int i10, int i11) {
        if (i10 < 0 || i10 >= G()) {
            return;
        }
        float fU0 = U0(i10);
        View viewD = vVar.d(i10);
        V(viewD);
        float fP0 = P0(fU0, this.f11528v.f11540a / 2.0f);
        b bVarB1 = b1(this.f11528v.f11542c, fP0, false);
        float fT0 = T0(fP0, bVarB1);
        float f10 = this.f11528v.f11540a / 2.0f;
        b(viewD, i11, false);
        V(viewD);
        this.f11531y.h(viewD, (int) (fT0 - f10), (int) (fT0 + f10));
        k1(viewD, fP0, bVarB1);
    }

    public final void R0(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        float fU0 = U0(i10);
        while (i10 < zVar.b()) {
            float fP0 = P0(fU0, this.f11528v.f11540a / 2.0f);
            b bVarB1 = b1(this.f11528v.f11542c, fP0, false);
            float fT0 = T0(fP0, bVarB1);
            if (e1(fT0, bVarB1)) {
                return;
            }
            fU0 = P0(fU0, this.f11528v.f11540a);
            if (!f1(fT0, bVarB1)) {
                View viewD = vVar.d(i10);
                float f10 = this.f11528v.f11540a / 2.0f;
                b(viewD, -1, false);
                V(viewD);
                this.f11531y.h(viewD, (int) (fT0 - f10), (int) (fT0 + f10));
                k1(viewD, fP0, bVarB1);
            }
            i10++;
        }
    }

    public final void S0(RecyclerView.v vVar, int i10) {
        float fU0 = U0(i10);
        while (i10 >= 0) {
            float fP0 = P0(fU0, this.f11528v.f11540a / 2.0f);
            b bVarB1 = b1(this.f11528v.f11542c, fP0, false);
            float fT0 = T0(fP0, bVarB1);
            if (f1(fT0, bVarB1)) {
                return;
            }
            float f10 = this.f11528v.f11540a;
            fU0 = d1() ? fU0 + f10 : fU0 - f10;
            if (!e1(fT0, bVarB1)) {
                View viewD = vVar.d(i10);
                float f11 = this.f11528v.f11540a / 2.0f;
                b(viewD, 0, false);
                V(viewD);
                this.f11531y.h(viewD, (int) (fT0 - f11), (int) (fT0 + f11));
                k1(viewD, fP0, bVarB1);
            }
            i10--;
        }
    }

    public final float T0(float f10, b bVar) {
        com.google.android.material.carousel.b.C0092b c0092b = bVar.f11535a;
        float f11 = c0092b.f11556b;
        com.google.android.material.carousel.b.C0092b c0092b2 = bVar.f11536b;
        float f12 = c0092b2.f11556b;
        float f13 = c0092b.f11555a;
        float f14 = c0092b2.f11555a;
        float fB = o8.a.b(f11, f12, f13, f14, f10);
        if (c0092b2 != this.f11528v.b() && c0092b != this.f11528v.d()) {
            return fB;
        }
        return r.d(1.0f, c0092b2.f11557c, f10 - f14, fB);
    }

    public final float U0(int i10) {
        return P0(this.f11531y.f() - this.f11523p, this.f11528v.f11540a * i10);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void V(View view) {
        if (!(view instanceof h)) {
            throw new IllegalStateException("All children of a RecyclerView using CarouselLayoutManager must use MaskableFrameLayout as their root ViewGroup.");
        }
        RecyclerView.p pVar = (RecyclerView.p) view.getLayoutParams();
        Rect rect = new Rect();
        d(rect, view);
        int i10 = rect.left + rect.right;
        int i11 = rect.top + rect.bottom;
        c cVar = this.u;
        view.measure(RecyclerView.o.x(this.f3790n, this.f3788l, J() + I() + ((ViewGroup.MarginLayoutParams) pVar).leftMargin + ((ViewGroup.MarginLayoutParams) pVar).rightMargin + i10, (int) ((cVar == null || this.f11531y.f34715a != 0) ? ((ViewGroup.MarginLayoutParams) pVar).width : cVar.f11563a.f11540a), c1()), RecyclerView.o.x(this.f3791o, this.f3789m, H() + K() + ((ViewGroup.MarginLayoutParams) pVar).topMargin + ((ViewGroup.MarginLayoutParams) pVar).bottomMargin + i11, (int) ((cVar == null || this.f11531y.f34715a != 1) ? ((ViewGroup.MarginLayoutParams) pVar).height : cVar.f11563a.f11540a), f()));
    }

    public final void V0(RecyclerView.v vVar, RecyclerView.z zVar) {
        while (w() > 0) {
            View viewV = v(0);
            float fX0 = X0(viewV);
            if (!f1(fX0, b1(this.f11528v.f11542c, fX0, true))) {
                break;
            } else {
                x0(viewV, vVar);
            }
        }
        while (w() - 1 >= 0) {
            View viewV2 = v(w() - 1);
            float fX1 = X0(viewV2);
            if (!e1(fX1, b1(this.f11528v.f11542c, fX1, true))) {
                break;
            } else {
                x0(viewV2, vVar);
            }
        }
        if (w() == 0) {
            S0(vVar, this.f11529w - 1);
            R0(this.f11529w, vVar, zVar);
        } else {
            int iL = RecyclerView.o.L(v(0));
            int iL2 = RecyclerView.o.L(v(w() - 1));
            S0(vVar, iL - 1);
            R0(iL2 + 1, vVar, zVar);
        }
    }

    public final int W0() {
        return c1() ? this.f3790n : this.f3791o;
    }

    public final float X0(View view) {
        Rect rect = new Rect();
        super.A(rect, view);
        return c1() ? rect.centerX() : rect.centerY();
    }

    public final com.google.android.material.carousel.b Y0(int i10) {
        com.google.android.material.carousel.b bVar;
        HashMap map = this.f11530x;
        return (map == null || (bVar = (com.google.android.material.carousel.b) map.get(Integer.valueOf(androidx.appcompat.widget.i.h(i10, 0, Math.max(0, G() + (-1)))))) == null) ? this.u.f11563a : bVar;
    }

    public final int Z0(int i10, com.google.android.material.carousel.b bVar) {
        if (!d1()) {
            return (int) ((bVar.f11540a / 2.0f) + ((i10 * bVar.f11540a) - bVar.a().f11555a));
        }
        float fW0 = W0() - bVar.c().f11555a;
        float f10 = bVar.f11540a;
        return (int) ((fW0 - (i10 * f10)) - (f10 / 2.0f));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.y.b
    public final PointF a(int i10) {
        if (this.u == null) {
            return null;
        }
        int iZ0 = Z0(i10, Y0(i10)) - this.f11523p;
        return c1() ? new PointF(iZ0, 0.0f) : new PointF(0.0f, iZ0);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void a0(RecyclerView recyclerView) {
        Context context = recyclerView.getContext();
        i iVar = this.f11527t;
        float dimension = iVar.f34716a;
        if (dimension <= 0.0f) {
            dimension = context.getResources().getDimension(R.dimen.m3_carousel_small_item_size_min);
        }
        iVar.f34716a = dimension;
        float dimension2 = iVar.f34717b;
        if (dimension2 <= 0.0f) {
            dimension2 = context.getResources().getDimension(R.dimen.m3_carousel_small_item_size_max);
        }
        iVar.f34717b = dimension2;
        h1();
        recyclerView.addOnLayoutChangeListener(this.f11532z);
    }

    public final int a1(int i10, com.google.android.material.carousel.b bVar) {
        int i11 = NetworkUtil.UNAVAILABLE;
        for (com.google.android.material.carousel.b.C0092b c0092b : bVar.f11542c.subList(bVar.f11543d, bVar.f11544e + 1)) {
            float f10 = bVar.f11540a;
            float f11 = (f10 / 2.0f) + (i10 * f10);
            int iW0 = (d1() ? (int) ((W0() - c0092b.f11555a) - f11) : (int) (f11 - c0092b.f11555a)) - this.f11523p;
            if (Math.abs(i11) > Math.abs(iW0)) {
                i11 = iW0;
            }
        }
        return i11;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void b0(RecyclerView recyclerView, RecyclerView.v vVar) {
        recyclerView.removeOnLayoutChangeListener(this.f11532z);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0025  */
    /* JADX WARN: Code duplicated, block: B:19:0x002a  */
    /* JADX WARN: Code duplicated, block: B:23:0x0034  */
    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final View c0(View view, int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        byte b10;
        if (w() == 0) {
            return null;
        }
        int i11 = this.f11531y.f34715a;
        if (i10 == 1) {
            b10 = -1;
        } else if (i10 == 2) {
            b10 = 1;
        } else if (i10 != 17) {
            if (i10 != 33) {
                if (i10 != 66) {
                    if (i10 == 130 && i11 == 1) {
                        b10 = 1;
                    } else {
                        b10 = -2147483648;
                    }
                } else if (i11 != 0) {
                    b10 = -2147483648;
                } else if (d1()) {
                    b10 = -1;
                } else {
                    b10 = 1;
                }
            } else if (i11 == 1) {
                b10 = -1;
            } else {
                b10 = -2147483648;
            }
        } else if (i11 != 0) {
            b10 = -2147483648;
        } else if (d1()) {
            b10 = 1;
        } else {
            b10 = -1;
        }
        if (b10 == -2147483648) {
            return null;
        }
        if (b10 == -1) {
            if (RecyclerView.o.L(view) == 0) {
                return null;
            }
            Q0(vVar, RecyclerView.o.L(v(0)) - 1, 0);
            return v(d1() ? w() - 1 : 0);
        }
        if (RecyclerView.o.L(view) == G() - 1) {
            return null;
        }
        Q0(vVar, RecyclerView.o.L(v(w() - 1)) + 1, -1);
        return v(d1() ? 0 : w() - 1);
    }

    public final boolean c1() {
        return this.f11531y.f34715a == 0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void d0(AccessibilityEvent accessibilityEvent) {
        super.d0(accessibilityEvent);
        if (w() > 0) {
            accessibilityEvent.setFromIndex(RecyclerView.o.L(v(0)));
            accessibilityEvent.setToIndex(RecyclerView.o.L(v(w() - 1)));
        }
    }

    public final boolean d1() {
        return c1() && this.f3779b.getLayoutDirection() == 1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean e() {
        return c1();
    }

    public final boolean e1(float f10, b bVar) {
        com.google.android.material.carousel.b.C0092b c0092b = bVar.f11535a;
        float f11 = c0092b.f11558d;
        com.google.android.material.carousel.b.C0092b c0092b2 = bVar.f11536b;
        float fB = o8.a.b(f11, c0092b2.f11558d, c0092b.f11556b, c0092b2.f11556b, f10) / 2.0f;
        float f12 = d1() ? f10 + fB : f10 - fB;
        if (d1()) {
            return f12 < 0.0f;
        }
        return f12 > ((float) W0());
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean f() {
        return !c1();
    }

    public final boolean f1(float f10, b bVar) {
        com.google.android.material.carousel.b.C0092b c0092b = bVar.f11535a;
        float f11 = c0092b.f11558d;
        com.google.android.material.carousel.b.C0092b c0092b2 = bVar.f11536b;
        float fP0 = P0(f10, o8.a.b(f11, c0092b2.f11558d, c0092b.f11556b, c0092b2.f11556b, f10) / 2.0f);
        if (d1()) {
            return fP0 > ((float) W0());
        }
        return fP0 < 0.0f;
    }

    /* JADX WARN: Code duplicated, block: B:153:0x048f  */
    /* JADX WARN: Code duplicated, block: B:154:0x0492  */
    /* JADX WARN: Code duplicated, block: B:159:0x049a  */
    /* JADX WARN: Code duplicated, block: B:160:0x04a4  */
    /* JADX WARN: Code duplicated, block: B:165:0x04db  */
    /* JADX WARN: Code duplicated, block: B:167:0x04df  */
    /* JADX WARN: Code duplicated, block: B:169:0x0507  */
    /* JADX WARN: Code duplicated, block: B:172:0x0523  */
    /* JADX WARN: Code duplicated, block: B:175:0x0531 A[LOOP:14: B:170:0x051d->B:175:0x0531, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:178:0x053d  */
    /* JADX WARN: Code duplicated, block: B:181:0x055a  */
    /* JADX WARN: Code duplicated, block: B:210:0x05de  */
    /* JADX WARN: Code duplicated, block: B:211:0x05e1  */
    /* JADX WARN: Code duplicated, block: B:216:0x05e9  */
    /* JADX WARN: Code duplicated, block: B:217:0x05f3  */
    /* JADX WARN: Code duplicated, block: B:222:0x062a  */
    /* JADX WARN: Code duplicated, block: B:224:0x062e  */
    /* JADX WARN: Code duplicated, block: B:226:0x0656  */
    /* JADX WARN: Code duplicated, block: B:228:0x0664  */
    /* JADX WARN: Code duplicated, block: B:231:0x0677 A[LOOP:12: B:227:0x0662->B:231:0x0677, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:234:0x0685  */
    /* JADX WARN: Code duplicated, block: B:237:0x06a3  */
    /* JADX WARN: Code duplicated, block: B:240:0x06ad  */
    /* JADX WARN: Code duplicated, block: B:272:0x067c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:273:0x0674 A[EDGE_INSN: B:273:0x0674->B:230:0x0674 BREAK  A[LOOP:12: B:227:0x0662->B:231:0x0677], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:276:0x0564 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:278:0x0534 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:279:0x052f A[SYNTHETIC] */
    public final void g1(RecyclerView.v vVar) {
        int[] iArr;
        int[] iArr2;
        com.google.android.material.carousel.b bVarD;
        int i10;
        int i11;
        int i12;
        int i13;
        float f10;
        float f11;
        int i14;
        com.google.android.material.carousel.b bVar;
        int i15;
        int size;
        int i16;
        boolean z10;
        float f12;
        List<com.google.android.material.carousel.b.C0092b> list;
        int i17;
        int i18;
        float f13;
        int i19;
        float f14;
        int i20;
        com.google.android.material.carousel.b bVar2;
        int i21;
        List<com.google.android.material.carousel.b.C0092b> list2;
        int i22;
        float f15;
        int i23;
        com.google.android.material.carousel.b.C0092b c0092b;
        com.google.android.material.carousel.b.C0092b c0092b2;
        int i24;
        int i25;
        float f16;
        View viewD = vVar.d(0);
        V(viewD);
        i iVar = this.f11527t;
        iVar.getClass();
        int i26 = this.f3791o;
        if (c1()) {
            i26 = this.f3790n;
        }
        RecyclerView.p pVar = (RecyclerView.p) viewD.getLayoutParams();
        float f17 = ((ViewGroup.MarginLayoutParams) pVar).topMargin + ((ViewGroup.MarginLayoutParams) pVar).bottomMargin;
        float measuredHeight = viewD.getMeasuredHeight();
        if (c1()) {
            f17 = ((ViewGroup.MarginLayoutParams) pVar).leftMargin + ((ViewGroup.MarginLayoutParams) pVar).rightMargin;
            measuredHeight = viewD.getMeasuredWidth();
        }
        float f18 = iVar.f34716a + f17;
        float fMax = Math.max(iVar.f34717b + f17, f18);
        float f19 = i26;
        float fMin = Math.min(measuredHeight + f17, f19);
        float fG = androidx.appcompat.widget.i.g((measuredHeight / 3.0f) + f17, f18 + f17, fMax + f17);
        float f20 = (fMin + fG) / 2.0f;
        float f21 = f18 * 2.0f;
        int[] iArr3 = f19 <= f21 ? new int[]{0} : i.f34718d;
        int i27 = this.C;
        int[] iArr4 = i.f34719e;
        if (i27 == 1) {
            int length = iArr3.length;
            iArr = new int[length];
            for (int i28 = 0; i28 < length; i28++) {
                iArr[i28] = iArr3[i28] * 2;
            }
            int[] iArr5 = new int[2];
            for (int i29 = 0; i29 < 2; i29++) {
                iArr5[i29] = iArr4[i29] * 2;
            }
            iArr2 = iArr5;
        } else {
            iArr = iArr3;
            iArr2 = iArr4;
        }
        int length2 = iArr2.length;
        int i30 = Integer.MIN_VALUE;
        int i31 = 0;
        while (i31 < length2) {
            int i32 = length2;
            int i33 = iArr2[i31];
            if (i33 > i30) {
                i30 = i33;
            }
            i31++;
            length2 = i32;
        }
        float f22 = f19 - (i30 * f20);
        int length3 = iArr.length;
        int i34 = 0;
        int i35 = Integer.MIN_VALUE;
        while (i34 < length3) {
            int i36 = i34;
            int i37 = iArr[i36];
            if (i37 > i35) {
                i35 = i37;
            }
            i34 = i36 + 1;
        }
        int iMax = (int) Math.max(1.0d, Math.floor((f22 - (i35 * fMax)) / fMin));
        int iCeil = (int) Math.ceil(f19 / fMin);
        int i38 = (iCeil - iMax) + 1;
        int[] iArr6 = new int[i38];
        for (int i39 = 0; i39 < i38; i39++) {
            iArr6[i39] = iCeil - i39;
        }
        u8.a aVarA = u8.a.a(f19, fG, f18, fMax, iArr, f20, iArr2, fMin, iArr6);
        int i40 = aVarA.f34705c;
        int i41 = aVarA.f34709g;
        iVar.f34720c = i40 + aVarA.f34706d + i41;
        int iG = G();
        int i42 = aVarA.f34705c;
        int i43 = aVarA.f34706d;
        int i44 = ((i42 + i43) + i41) - iG;
        boolean z11 = i44 > 0 && (i42 > 0 || i43 > 1);
        while (i44 > 0) {
            int i45 = aVarA.f34705c;
            if (i45 > 0) {
                aVarA.f34705c = i45 - 1;
            } else {
                int i46 = aVarA.f34706d;
                if (i46 > 1) {
                    aVarA.f34706d = i46 - 1;
                }
            }
            i44--;
        }
        int i47 = aVarA.f34706d;
        if (i47 == 0 && aVarA.f34705c == 0 && f19 > f21) {
            aVarA.f34705c = 1;
            z11 = true;
        }
        if (z11) {
            aVarA = u8.a.a(f19, fG, f18, fMax, new int[]{aVarA.f34705c}, f20, new int[]{i47}, fMin, new int[]{i41});
        }
        Context context = viewD.getContext();
        if (this.C == 1) {
            float fMin2 = Math.min(context.getResources().getDimension(R.dimen.m3_carousel_gone_size) + f17, aVarA.f34708f);
            float f23 = fMin2 / 2.0f;
            float f24 = 0.0f - f23;
            float fB = com.google.android.material.carousel.a.b(0.0f, aVarA.f34704b, aVarA.f34705c);
            float fC = com.google.android.material.carousel.a.c(0.0f, com.google.android.material.carousel.a.a(fB, aVarA.f34704b, (int) Math.floor(aVarA.f34705c / 2.0f)), aVarA.f34704b, aVarA.f34705c);
            float fB2 = com.google.android.material.carousel.a.b(fC, aVarA.f34707e, aVarA.f34706d);
            float fC2 = com.google.android.material.carousel.a.c(fC, com.google.android.material.carousel.a.a(fB2, aVarA.f34707e, (int) Math.floor(aVarA.f34706d / 2.0f)), aVarA.f34707e, aVarA.f34706d);
            float f25 = aVarA.f34708f;
            int i48 = aVarA.f34709g;
            float fB3 = com.google.android.material.carousel.a.b(fC2, f25, i48);
            float fC3 = com.google.android.material.carousel.a.c(fC2, com.google.android.material.carousel.a.a(fB3, aVarA.f34708f, i48), aVarA.f34708f, i48);
            float fB4 = com.google.android.material.carousel.a.b(fC3, aVarA.f34707e, aVarA.f34706d);
            float fB5 = com.google.android.material.carousel.a.b(com.google.android.material.carousel.a.c(fC3, com.google.android.material.carousel.a.a(fB4, aVarA.f34707e, (int) Math.ceil(aVarA.f34706d / 2.0f)), aVarA.f34707e, aVarA.f34706d), aVarA.f34704b, aVarA.f34705c);
            float f26 = f19 + f23;
            float fA = g.a(fMin2, aVarA.f34708f, f17);
            float fA2 = g.a(aVarA.f34704b, aVarA.f34708f, f17);
            float fA3 = g.a(aVarA.f34707e, aVarA.f34708f, f17);
            com.google.android.material.carousel.b.a aVar = new com.google.android.material.carousel.b.a(i26, aVarA.f34708f);
            aVar.a(f24, fA, fMin2, false, true);
            int i49 = aVarA.f34705c;
            if (i49 > 0) {
                aVar.c(fB, fA2, aVarA.f34704b, (int) Math.floor(i49 / 2.0f), false);
            }
            int i50 = aVarA.f34706d;
            if (i50 > 0) {
                aVar.c(fB2, fA3, aVarA.f34707e, (int) Math.floor(i50 / 2.0f), false);
                f16 = fA3;
            } else {
                f16 = fA3;
            }
            aVar.c(fB3, 0.0f, aVarA.f34708f, aVarA.f34709g, true);
            int i51 = aVarA.f34706d;
            if (i51 > 0) {
                aVar.c(fB4, f16, aVarA.f34707e, (int) Math.ceil(i51 / 2.0f), false);
            }
            int i52 = aVarA.f34705c;
            if (i52 > 0) {
                aVar.c(fB5, fA2, aVarA.f34704b, (int) Math.ceil(i52 / 2.0f), false);
            }
            aVar.a(f26, fA, fMin2, false, true);
            bVarD = aVar.d();
        } else {
            float fMin3 = Math.min(context.getResources().getDimension(R.dimen.m3_carousel_gone_size) + f17, aVarA.f34708f);
            float f27 = fMin3 / 2.0f;
            float f28 = 0.0f - f27;
            float f29 = aVarA.f34708f;
            int i53 = aVarA.f34709g;
            float fB6 = com.google.android.material.carousel.a.b(0.0f, f29, i53);
            float fC4 = com.google.android.material.carousel.a.c(0.0f, com.google.android.material.carousel.a.a(fB6, aVarA.f34708f, i53), aVarA.f34708f, i53);
            float fB7 = com.google.android.material.carousel.a.b(fC4, aVarA.f34707e, aVarA.f34706d);
            float fB8 = com.google.android.material.carousel.a.b(com.google.android.material.carousel.a.c(fC4, fB7, aVarA.f34707e, aVarA.f34706d), aVarA.f34704b, aVarA.f34705c);
            float f30 = f19 + f27;
            float fA4 = g.a(fMin3, aVarA.f34708f, f17);
            float fA5 = g.a(aVarA.f34704b, aVarA.f34708f, f17);
            float fA6 = g.a(aVarA.f34707e, aVarA.f34708f, f17);
            com.google.android.material.carousel.b.a aVar2 = new com.google.android.material.carousel.b.a(i26, aVarA.f34708f);
            aVar2.a(f28, fA4, fMin3, false, true);
            aVar2.c(fB6, 0.0f, aVarA.f34708f, aVarA.f34709g, true);
            if (aVarA.f34706d > 0) {
                aVar2.a(fB7, fA6, aVarA.f34707e, false, false);
            }
            int i54 = aVarA.f34705c;
            if (i54 > 0) {
                aVar2.c(fB8, fA5, aVarA.f34704b, i54, false);
            }
            aVar2.a(f30, fA4, fMin3, false, true);
            bVarD = aVar2.d();
        }
        if (d1()) {
            int iW0 = W0();
            com.google.android.material.carousel.b.a aVar3 = new com.google.android.material.carousel.b.a(iW0, bVarD.f11540a);
            float f31 = (iW0 - bVarD.d().f11556b) - (bVarD.d().f11558d / 2.0f);
            List<com.google.android.material.carousel.b.C0092b> list3 = bVarD.f11542c;
            int size2 = list3.size() - 1;
            while (size2 >= 0) {
                com.google.android.material.carousel.b.C0092b c0092b3 = list3.get(size2);
                float f32 = c0092b3.f11558d;
                aVar3.a((f32 / 2.0f) + f31, c0092b3.f11557c, f32, size2 >= bVarD.f11543d && size2 <= bVarD.f11544e, c0092b3.f11559e);
                f31 += c0092b3.f11558d;
                size2--;
            }
            bVarD = aVar3.d();
        }
        com.google.android.material.carousel.b bVar3 = bVarD;
        List<com.google.android.material.carousel.b.C0092b> list4 = bVar3.f11542c;
        if (w() > 0) {
            RecyclerView.p pVar2 = (RecyclerView.p) v(0).getLayoutParams();
            if (this.f11531y.f34715a == 0) {
                i24 = ((ViewGroup.MarginLayoutParams) pVar2).leftMargin;
                i25 = ((ViewGroup.MarginLayoutParams) pVar2).rightMargin;
            } else {
                i24 = ((ViewGroup.MarginLayoutParams) pVar2).topMargin;
                i25 = ((ViewGroup.MarginLayoutParams) pVar2).bottomMargin;
            }
            i10 = i25 + i24;
        } else {
            i10 = 0;
        }
        float f33 = i10;
        RecyclerView recyclerView = this.f3779b;
        float fK = recyclerView != null && recyclerView.f3720h ? 0 : this.f11531y.f34715a == 1 ? K() : I();
        RecyclerView recyclerView2 = this.f3779b;
        float fH = recyclerView2 != null && recyclerView2.f3720h ? 0 : this.f11531y.f34715a == 1 ? H() : J();
        this.f11527t.getClass();
        ArrayList arrayList = new ArrayList();
        arrayList.add(bVar3);
        int i55 = 0;
        while (true) {
            i11 = bVar3.f11544e;
            i12 = bVar3.f11543d;
            if (i55 >= list4.size()) {
                i55 = -1;
                break;
            } else if (!list4.get(i55).f11559e) {
                break;
            } else {
                i55++;
            }
        }
        int i56 = c1() ? this.f3790n : this.f3791o;
        if (bVar3.a().f11556b - (bVar3.a().f11558d / 2.0f) >= 0.0f) {
            com.google.android.material.carousel.b.C0092b c0092bA = bVar3.a();
            int i57 = 0;
            while (true) {
                if (i57 >= list4.size()) {
                    c0092b2 = null;
                    break;
                }
                c0092b2 = list4.get(i57);
                if (!c0092b2.f11559e) {
                    break;
                } else {
                    i57++;
                }
            }
            if (c0092bA == c0092b2) {
                if (fK > 0.0f) {
                    arrayList.add(c.f(bVar3, fK, i56, true, f33));
                }
            } else if (i55 == -1) {
                i13 = i12 - i55;
                f10 = bVar3.b().f11556b - (bVar3.b().f11558d / 2.0f);
                if (i13 <= 0 || bVar3.a().f11560f <= 0.0f) {
                    f11 = 0.0f;
                    i14 = 0;
                    while (i14 < i13) {
                        int i58 = i55;
                        bVar = (com.google.android.material.carousel.b) a9.b.b(1, arrayList);
                        i15 = i13;
                        int i59 = i58 + i14;
                        size = list4.size() - 1;
                        f11 += list4.get(i59).f11560f;
                        i16 = i59 - 1;
                        if (i16 >= 0) {
                            f12 = list4.get(i16).f11557c;
                            int i60 = bVar.f11544e;
                            list = bVar.f11542c;
                            i17 = i60;
                            while (true) {
                                if (i17 >= list.size()) {
                                    int size3 = list.size();
                                    z10 = true;
                                    i17 = size3 - 1;
                                    break;
                                } else {
                                    if (f12 == list.get(i17).f11557c) {
                                        z10 = true;
                                        break;
                                    }
                                    i17++;
                                }
                            }
                            size = i17 - 1;
                        } else {
                            z10 = true;
                        }
                        com.google.android.material.carousel.b bVarE = c.e(bVar, i58, size, f10 + f11, (i12 - i14) - 1, (i11 - i14) - 1, i56);
                        if (i14 != i15 - 1 && fK > 0.0f) {
                            bVarE = c.f(bVarE, fK, i56, z10, f33);
                        }
                        arrayList.add(bVarE);
                        i14++;
                        i55 = i58;
                        i13 = i15;
                        f10 = f10;
                    }
                } else {
                    arrayList.add(c.e(bVar3, 0, 0, f10 + bVar3.a().f11560f + fK, bVar3.f11543d, bVar3.f11544e, i56));
                }
            } else if (fK > 0.0f) {
                arrayList.add(c.f(bVar3, fK, i56, true, f33));
            }
        } else if (i55 == -1) {
            i13 = i12 - i55;
            f10 = bVar3.b().f11556b - (bVar3.b().f11558d / 2.0f);
            if (i13 <= 0) {
                f11 = 0.0f;
                i14 = 0;
                while (i14 < i13) {
                    int i510 = i55;
                    bVar = (com.google.android.material.carousel.b) a9.b.b(1, arrayList);
                    i15 = i13;
                    int i511 = i510 + i14;
                    size = list4.size() - 1;
                    f11 += list4.get(i511).f11560f;
                    i16 = i511 - 1;
                    if (i16 >= 0) {
                        f12 = list4.get(i16).f11557c;
                        int i61 = bVar.f11544e;
                        list = bVar.f11542c;
                        i17 = i61;
                        while (true) {
                            if (i17 >= list.size()) {
                                int size4 = list.size();
                                z10 = true;
                                i17 = size4 - 1;
                                break;
                            } else {
                                if (f12 == list.get(i17).f11557c) {
                                    z10 = true;
                                    break;
                                }
                                i17++;
                            }
                        }
                        size = i17 - 1;
                    } else {
                        z10 = true;
                    }
                    com.google.android.material.carousel.b bVarE2 = c.e(bVar, i510, size, f10 + f11, (i12 - i14) - 1, (i11 - i14) - 1, i56);
                    if (i14 != i15 - 1) {
                    }
                    arrayList.add(bVarE2);
                    i14++;
                    i55 = i510;
                    i13 = i15;
                    f10 = f10;
                }
            } else {
                f11 = 0.0f;
                i14 = 0;
                while (i14 < i13) {
                    int i512 = i55;
                    bVar = (com.google.android.material.carousel.b) a9.b.b(1, arrayList);
                    i15 = i13;
                    int i513 = i512 + i14;
                    size = list4.size() - 1;
                    f11 += list4.get(i513).f11560f;
                    i16 = i513 - 1;
                    if (i16 >= 0) {
                        f12 = list4.get(i16).f11557c;
                        int i62 = bVar.f11544e;
                        list = bVar.f11542c;
                        i17 = i62;
                        while (true) {
                            if (i17 >= list.size()) {
                                int size5 = list.size();
                                z10 = true;
                                i17 = size5 - 1;
                                break;
                            } else {
                                if (f12 == list.get(i17).f11557c) {
                                    z10 = true;
                                    break;
                                }
                                i17++;
                            }
                        }
                        size = i17 - 1;
                    } else {
                        z10 = true;
                    }
                    com.google.android.material.carousel.b bVarE3 = c.e(bVar, i512, size, f10 + f11, (i12 - i14) - 1, (i11 - i14) - 1, i56);
                    if (i14 != i15 - 1) {
                    }
                    arrayList.add(bVarE3);
                    i14++;
                    i55 = i512;
                    i13 = i15;
                    f10 = f10;
                }
            }
        } else if (fK > 0.0f) {
            arrayList.add(c.f(bVar3, fK, i56, true, f33));
        }
        ArrayList arrayList2 = new ArrayList();
        arrayList2.add(bVar3);
        int size6 = list4.size() - 1;
        while (true) {
            if (size6 < 0) {
                size6 = -1;
                break;
            } else if (!list4.get(size6).f11559e) {
                break;
            } else {
                size6--;
            }
        }
        int i63 = c1() ? this.f3790n : this.f3791o;
        int i64 = this.f3791o;
        if (c1()) {
            i64 = this.f3790n;
        }
        if ((bVar3.c().f11558d / 2.0f) + bVar3.c().f11556b <= i64) {
            com.google.android.material.carousel.b.C0092b c0092bC = bVar3.c();
            int size7 = list4.size() - 1;
            while (true) {
                if (size7 < 0) {
                    c0092b = null;
                    break;
                }
                c0092b = list4.get(size7);
                if (!c0092b.f11559e) {
                    break;
                } else {
                    size7--;
                }
            }
            if (c0092bC == c0092b) {
                if (fH > 0.0f) {
                    arrayList2.add(c.f(bVar3, fH, i63, false, f33));
                }
            } else if (size6 == -1) {
                i18 = size6 - i11;
                f13 = bVar3.b().f11556b - (bVar3.b().f11558d / 2.0f);
                if (i18 <= 0 || bVar3.c().f11560f <= 0.0f) {
                    i19 = 0;
                    f14 = 0.0f;
                    while (i19 < i18) {
                        i20 = i18;
                        bVar2 = (com.google.android.material.carousel.b) a9.b.b(1, arrayList2);
                        float f34 = f13;
                        int i65 = size6 - i19;
                        f14 += list4.get(i65).f11560f;
                        i21 = i65 + 1;
                        int i66 = size6;
                        if (i21 < list4.size()) {
                            f15 = list4.get(i21).f11557c;
                            i23 = bVar2.f11543d - 1;
                            while (true) {
                                if (i23 < 0) {
                                    list2 = list4;
                                    i23 = 0;
                                    break;
                                } else {
                                    list2 = list4;
                                    if (f15 == bVar2.f11542c.get(i23).f11557c) {
                                        break;
                                    }
                                    i23--;
                                    list4 = list2;
                                }
                            }
                            i22 = i23 + 1;
                        } else {
                            list2 = list4;
                            i22 = 0;
                        }
                        com.google.android.material.carousel.b bVarE4 = c.e(bVar2, i66, i22, f34 - f14, i12 + i19 + 1, i11 + i19 + 1, i63);
                        if (i19 != i20 - 1 && fH > 0.0f) {
                            bVarE4 = c.f(bVarE4, fH, i63, false, f33);
                        }
                        arrayList2.add(bVarE4);
                        i19++;
                        i18 = i20;
                        size6 = i66;
                        f13 = f34;
                        list4 = list2;
                    }
                } else {
                    arrayList2.add(c.e(bVar3, 0, 0, (f13 - bVar3.c().f11560f) - fH, bVar3.f11543d, bVar3.f11544e, i63));
                }
            } else if (fH > 0.0f) {
                arrayList2.add(c.f(bVar3, fH, i63, false, f33));
            }
        } else if (size6 == -1) {
            i18 = size6 - i11;
            f13 = bVar3.b().f11556b - (bVar3.b().f11558d / 2.0f);
            if (i18 <= 0) {
                i19 = 0;
                f14 = 0.0f;
                while (i19 < i18) {
                    i20 = i18;
                    bVar2 = (com.google.android.material.carousel.b) a9.b.b(1, arrayList2);
                    float f35 = f13;
                    int i67 = size6 - i19;
                    f14 += list4.get(i67).f11560f;
                    i21 = i67 + 1;
                    int i68 = size6;
                    if (i21 < list4.size()) {
                        f15 = list4.get(i21).f11557c;
                        i23 = bVar2.f11543d - 1;
                        while (true) {
                            if (i23 < 0) {
                                list2 = list4;
                                i23 = 0;
                                break;
                            }
                            list2 = list4;
                            if (f15 == bVar2.f11542c.get(i23).f11557c) {
                                break;
                                break;
                            } else {
                                i23--;
                                list4 = list2;
                            }
                        }
                        i22 = i23 + 1;
                    } else {
                        list2 = list4;
                        i22 = 0;
                    }
                    com.google.android.material.carousel.b bVarE5 = c.e(bVar2, i68, i22, f35 - f14, i12 + i19 + 1, i11 + i19 + 1, i63);
                    if (i19 != i20 - 1) {
                    }
                    arrayList2.add(bVarE5);
                    i19++;
                    i18 = i20;
                    size6 = i68;
                    f13 = f35;
                    list4 = list2;
                }
            } else {
                i19 = 0;
                f14 = 0.0f;
                while (i19 < i18) {
                    i20 = i18;
                    bVar2 = (com.google.android.material.carousel.b) a9.b.b(1, arrayList2);
                    float f36 = f13;
                    int i69 = size6 - i19;
                    f14 += list4.get(i69).f11560f;
                    i21 = i69 + 1;
                    int i610 = size6;
                    if (i21 < list4.size()) {
                        f15 = list4.get(i21).f11557c;
                        i23 = bVar2.f11543d - 1;
                        while (true) {
                            if (i23 < 0) {
                                list2 = list4;
                                i23 = 0;
                                break;
                            }
                            list2 = list4;
                            if (f15 == bVar2.f11542c.get(i23).f11557c) {
                                break;
                                break;
                            } else {
                                i23--;
                                list4 = list2;
                            }
                        }
                        i22 = i23 + 1;
                    } else {
                        list2 = list4;
                        i22 = 0;
                    }
                    com.google.android.material.carousel.b bVarE6 = c.e(bVar2, i610, i22, f36 - f14, i12 + i19 + 1, i11 + i19 + 1, i63);
                    if (i19 != i20 - 1) {
                    }
                    arrayList2.add(bVarE6);
                    i19++;
                    i18 = i20;
                    size6 = i610;
                    f13 = f36;
                    list4 = list2;
                }
            }
        } else if (fH > 0.0f) {
            arrayList2.add(c.f(bVar3, fH, i63, false, f33));
        }
        this.u = new c(bVar3, arrayList, arrayList2);
    }

    public final void h1() {
        this.u = null;
        A0();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void i0(int i10, int i11) {
        m1();
    }

    public final int i1(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        if (w() != 0 && i10 != 0) {
            if (this.u == null) {
                g1(vVar);
            }
            int iG = G();
            c cVar = this.u;
            if (iG > (d1() ? cVar.a() : cVar.c()).f11541b) {
                int i11 = this.f11523p;
                int i12 = this.f11524q;
                int i13 = this.f11525r;
                int i14 = i11 + i10;
                if (i14 < i12) {
                    i10 = i12 - i11;
                } else if (i14 > i13) {
                    i10 = i13 - i11;
                }
                this.f11523p = i11 + i10;
                l1(this.u);
                float f10 = this.f11528v.f11540a / 2.0f;
                float fU0 = U0(RecyclerView.o.L(v(0)));
                Rect rect = new Rect();
                float f11 = d1() ? this.f11528v.c().f11556b : this.f11528v.a().f11556b;
                float f12 = Float.MAX_VALUE;
                for (int i15 = 0; i15 < w(); i15++) {
                    View viewV = v(i15);
                    float fP0 = P0(fU0, f10);
                    b bVarB1 = b1(this.f11528v.f11542c, fP0, false);
                    float fT0 = T0(fP0, bVarB1);
                    super.A(rect, viewV);
                    k1(viewV, fP0, bVarB1);
                    this.f11531y.j(viewV, rect, f10, fT0);
                    float fAbs = Math.abs(f11 - fT0);
                    if (fAbs < f12) {
                        this.B = RecyclerView.o.L(viewV);
                        f12 = fAbs;
                    }
                    fU0 = P0(fU0, this.f11528v.f11540a);
                }
                V0(vVar, zVar);
                return i10;
            }
        }
        return 0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void j0() {
        m1();
    }

    public final void j1(int i10) {
        f eVar;
        if (i10 != 0 && i10 != 1) {
            throw new IllegalArgumentException(r.f(i10, "invalid orientation:"));
        }
        c(null);
        f fVar = this.f11531y;
        if (fVar == null || i10 != fVar.f34715a) {
            if (i10 == 0) {
                eVar = new e(this);
            } else {
                if (i10 != 1) {
                    throw new IllegalArgumentException("invalid orientation");
                }
                eVar = new d(this);
            }
            this.f11531y = eVar;
            h1();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int k(RecyclerView.z zVar) {
        if (w() == 0 || this.u == null || G() <= 1) {
            return 0;
        }
        return (int) (this.f3790n * (this.u.f11563a.f11540a / m(zVar)));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void k1(View view, float f10, b bVar) {
        if (view instanceof h) {
            com.google.android.material.carousel.b.C0092b c0092b = bVar.f11535a;
            float f11 = c0092b.f11557c;
            com.google.android.material.carousel.b.C0092b c0092b2 = bVar.f11536b;
            float fB = o8.a.b(f11, c0092b2.f11557c, c0092b.f11555a, c0092b2.f11555a, f10);
            float height = view.getHeight();
            float width = view.getWidth();
            RectF rectFB = this.f11531y.b(height, width, o8.a.b(0.0f, height / 2.0f, 0.0f, 1.0f, fB), o8.a.b(0.0f, width / 2.0f, 0.0f, 1.0f, fB));
            float fT0 = T0(f10, bVar);
            RectF rectF = new RectF(fT0 - (rectFB.width() / 2.0f), fT0 - (rectFB.height() / 2.0f), (rectFB.width() / 2.0f) + fT0, (rectFB.height() / 2.0f) + fT0);
            RectF rectF2 = new RectF(this.f11531y.d(), this.f11531y.g(), this.f11531y.e(), this.f11531y.c());
            this.f11527t.getClass();
            this.f11531y.a(rectFB, rectF, rectF2);
            this.f11531y.i(rectFB, rectF, rectF2);
            ((h) view).setMaskRectF(rectFB);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int l(RecyclerView.z zVar) {
        return this.f11523p;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void l0(int i10, int i11) {
        m1();
    }

    public final void l1(c cVar) {
        int i10 = this.f11525r;
        int i11 = this.f11524q;
        if (i10 <= i11) {
            this.f11528v = d1() ? cVar.a() : cVar.c();
        } else {
            this.f11528v = cVar.b(this.f11523p, i11, i10);
        }
        List<com.google.android.material.carousel.b.C0092b> list = this.f11528v.f11542c;
        a aVar = this.f11526s;
        aVar.getClass();
        aVar.f11534b = DesugarCollections.unmodifiableList(list);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int m(RecyclerView.z zVar) {
        return this.f11525r - this.f11524q;
    }

    public final void m1() {
        int iG = G();
        int i10 = this.A;
        if (iG == i10 || this.u == null) {
            return;
        }
        i iVar = this.f11527t;
        if ((i10 < iVar.f34720c && G() >= iVar.f34720c) || (i10 >= iVar.f34720c && G() < iVar.f34720c)) {
            h1();
        }
        this.A = iG;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int n(RecyclerView.z zVar) {
        if (w() == 0 || this.u == null || G() <= 1) {
            return 0;
        }
        return (int) (this.f3791o * (this.u.f11563a.f11540a / p(zVar)));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void n0(RecyclerView.v vVar, RecyclerView.z zVar) {
        if (zVar.b() <= 0 || W0() <= 0.0f) {
            v0(vVar);
            this.f11529w = 0;
            return;
        }
        boolean zD1 = d1();
        c cVar = this.u;
        int i10 = 1;
        boolean z10 = cVar == null;
        if (z10 || cVar.f11563a.f11545f != W0()) {
            g1(vVar);
        }
        c cVar2 = this.u;
        boolean zD2 = d1();
        com.google.android.material.carousel.b bVarA = zD2 ? cVar2.a() : cVar2.c();
        float f10 = (zD2 ? bVarA.c() : bVarA.a()).f11555a;
        float f11 = bVarA.f11540a / 2.0f;
        int iF = (int) (this.f11531y.f() - (d1() ? f10 + f11 : f10 - f11));
        c cVar3 = this.u;
        boolean zD3 = d1();
        com.google.android.material.carousel.b bVarC = zD3 ? cVar3.c() : cVar3.a();
        com.google.android.material.carousel.b.C0092b c0092bA = zD3 ? bVarC.a() : bVarC.c();
        int iB = (int) ((((zD3 ? -1 : 1) * c0092bA.f11558d) / 2.0f) + ((((zVar.b() - 1) * bVarC.f11540a) * (zD3 ? -1.0f : 1.0f)) - (c0092bA.f11555a - this.f11531y.f())));
        int iMin = zD3 ? Math.min(0, iB) : Math.max(0, iB);
        this.f11524q = zD1 ? iMin : iF;
        if (zD1) {
            iMin = iF;
        }
        this.f11525r = iMin;
        if (z10) {
            this.f11523p = iF;
            c cVar4 = this.u;
            int iG = G();
            int i11 = this.f11524q;
            int i12 = this.f11525r;
            boolean zD4 = d1();
            List<com.google.android.material.carousel.b> list = cVar4.f11564b;
            List<com.google.android.material.carousel.b> list2 = cVar4.f11565c;
            float f12 = cVar4.f11563a.f11540a;
            HashMap map = new HashMap();
            int i13 = 0;
            int i14 = 0;
            while (i13 < iG) {
                int i15 = zD4 ? (iG - i13) - i10 : i13;
                if (i15 * f12 * (zD4 ? -1 : 1) > i12 - cVar4.f11569g || i13 >= iG - list2.size()) {
                    map.put(Integer.valueOf(i15), list2.get(androidx.appcompat.widget.i.h(i14, 0, list2.size() - 1)));
                    i14++;
                }
                i13++;
                i10 = 1;
            }
            int i16 = 0;
            for (int i17 = iG - 1; i17 >= 0; i17--) {
                int i18 = zD4 ? (iG - i17) - 1 : i17;
                if (i18 * f12 * (zD4 ? -1 : 1) < i11 + cVar4.f11568f || i17 < list.size()) {
                    map.put(Integer.valueOf(i18), list.get(androidx.appcompat.widget.i.h(i16, 0, list.size() - 1)));
                    i16++;
                }
            }
            this.f11530x = map;
            int i19 = this.B;
            if (i19 != -1) {
                this.f11523p = Z0(i19, Y0(i19));
            }
        }
        int i20 = this.f11523p;
        int i21 = this.f11524q;
        int i22 = this.f11525r;
        this.f11523p = (i20 < i21 ? i21 - i20 : i20 > i22 ? i22 - i20 : 0) + i20;
        this.f11529w = androidx.appcompat.widget.i.h(this.f11529w, 0, zVar.b());
        l1(this.u);
        q(vVar);
        V0(vVar, zVar);
        this.A = G();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int o(RecyclerView.z zVar) {
        return this.f11523p;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final void o0(RecyclerView.z zVar) {
        if (w() == 0) {
            this.f11529w = 0;
        } else {
            this.f11529w = RecyclerView.o.L(v(0));
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final int p(RecyclerView.z zVar) {
        return this.f11525r - this.f11524q;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final RecyclerView.p s() {
        return new RecyclerView.p(-2, -2);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.o
    public final boolean z0(RecyclerView recyclerView, View view, Rect rect, boolean z10, boolean z11) {
        int iA1;
        if (this.u == null || (iA1 = a1(RecyclerView.o.L(view), Y0(RecyclerView.o.L(view)))) == 0) {
            return false;
        }
        int i10 = this.f11523p;
        int i11 = this.f11524q;
        int i12 = this.f11525r;
        int i13 = i10 + iA1;
        if (i13 < i11) {
            iA1 = i11 - i10;
        } else if (i13 > i12) {
            iA1 = i12 - i10;
        }
        int iA2 = a1(RecyclerView.o.L(view), this.u.b(i10 + iA1, i11, i12));
        if (c1()) {
            recyclerView.scrollBy(iA2, 0);
            return true;
        }
        recyclerView.scrollBy(0, iA2);
        return true;
    }
}
