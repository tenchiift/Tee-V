package androidx.appcompat.widget;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;
import android.view.Window;
import android.view.WindowInsets;
import android.widget.OverScroller;
import com.huawei.hms.framework.common.NetworkUtil;
import java.util.WeakHashMap;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class ActionBarOverlayLayout extends ViewGroup implements v, t0.q, t0.r {
    public static final int[] C = {R.attr.actionBarSize, android.R.attr.windowContentOverlay};
    public static final t0.x0 D;
    public static final Rect E;
    public final t0.s A;
    public final NoSystemUiLayoutFlagView B;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f1715a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f1716b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ContentFrameLayout f1717c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ActionBarContainer f1718d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public w f1719e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Drawable f1720f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f1721g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f1722h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f1723i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f1724k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f1725l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Rect f1726m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Rect f1727n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final Rect f1728o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final Rect f1729p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public t0.x0 f1730q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public t0.x0 f1731r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public t0.x0 f1732s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public t0.x0 f1733t;
    public d u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public OverScroller f1734v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public ViewPropertyAnimator f1735w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final a f1736x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final b f1737y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final c f1738z;

    public static final class NoSystemUiLayoutFlagView extends View {
        @Override // android.view.View
        public final int getWindowSystemUiVisibility() {
            return 0;
        }
    }

    public class a extends AnimatorListenerAdapter {
        public a() {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public final void onAnimationCancel(Animator animator) {
            ActionBarOverlayLayout actionBarOverlayLayout = ActionBarOverlayLayout.this;
            actionBarOverlayLayout.f1735w = null;
            actionBarOverlayLayout.j = false;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public final void onAnimationEnd(Animator animator) {
            ActionBarOverlayLayout actionBarOverlayLayout = ActionBarOverlayLayout.this;
            actionBarOverlayLayout.f1735w = null;
            actionBarOverlayLayout.j = false;
        }
    }

    public class b implements Runnable {
        public b() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            ActionBarOverlayLayout actionBarOverlayLayout = ActionBarOverlayLayout.this;
            actionBarOverlayLayout.q();
            actionBarOverlayLayout.f1735w = actionBarOverlayLayout.f1718d.animate().translationY(0.0f).setListener(actionBarOverlayLayout.f1736x);
        }
    }

    public class c implements Runnable {
        public c() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            ActionBarOverlayLayout actionBarOverlayLayout = ActionBarOverlayLayout.this;
            actionBarOverlayLayout.q();
            actionBarOverlayLayout.f1735w = actionBarOverlayLayout.f1718d.animate().translationY(-actionBarOverlayLayout.f1718d.getHeight()).setListener(actionBarOverlayLayout.f1736x);
        }
    }

    public interface d {
    }

    public static class e extends ViewGroup.MarginLayoutParams {
    }

    static {
        t0.x0.g cVar;
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 34) {
            cVar = new t0.x0.f();
        } else if (i10 >= 31) {
            cVar = new t0.x0.e();
        } else if (i10 >= 30) {
            cVar = new t0.x0.d();
        } else {
            cVar = i10 >= 29 ? new t0.x0.c() : new t0.x0.b();
        }
        cVar.g(l0.b.c(0, 1, 0, 1));
        D = cVar.b();
        E = new Rect();
    }

    public ActionBarOverlayLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f1716b = 0;
        this.f1726m = new Rect();
        this.f1727n = new Rect();
        this.f1728o = new Rect();
        this.f1729p = new Rect();
        new Rect();
        new Rect();
        new Rect();
        new Rect();
        t0.x0 x0Var = t0.x0.f33985b;
        this.f1730q = x0Var;
        this.f1731r = x0Var;
        this.f1732s = x0Var;
        this.f1733t = x0Var;
        this.f1736x = new a();
        this.f1737y = new b();
        this.f1738z = new c();
        r(context);
        this.A = new t0.s();
        NoSystemUiLayoutFlagView noSystemUiLayoutFlagView = new NoSystemUiLayoutFlagView(context);
        noSystemUiLayoutFlagView.setWillNotDraw(true);
        this.B = noSystemUiLayoutFlagView;
        addView(noSystemUiLayoutFlagView);
    }

    public static boolean p(View view, Rect rect, boolean z10) {
        boolean z11;
        e eVar = (e) view.getLayoutParams();
        int i10 = ((ViewGroup.MarginLayoutParams) eVar).leftMargin;
        int i11 = rect.left;
        if (i10 != i11) {
            ((ViewGroup.MarginLayoutParams) eVar).leftMargin = i11;
            z11 = true;
        } else {
            z11 = false;
        }
        int i12 = ((ViewGroup.MarginLayoutParams) eVar).topMargin;
        int i13 = rect.top;
        if (i12 != i13) {
            ((ViewGroup.MarginLayoutParams) eVar).topMargin = i13;
            z11 = true;
        }
        int i14 = ((ViewGroup.MarginLayoutParams) eVar).rightMargin;
        int i15 = rect.right;
        if (i14 != i15) {
            ((ViewGroup.MarginLayoutParams) eVar).rightMargin = i15;
            z11 = true;
        }
        if (z10) {
            int i16 = ((ViewGroup.MarginLayoutParams) eVar).bottomMargin;
            int i17 = rect.bottom;
            if (i16 != i17) {
                ((ViewGroup.MarginLayoutParams) eVar).bottomMargin = i17;
                return true;
            }
        }
        return z11;
    }

    @Override // androidx.appcompat.widget.v
    public final boolean a() {
        s();
        return this.f1719e.a();
    }

    @Override // androidx.appcompat.widget.v
    public final boolean b() {
        s();
        return this.f1719e.b();
    }

    @Override // androidx.appcompat.widget.v
    public final boolean c() {
        s();
        return this.f1719e.c();
    }

    @Override // android.view.ViewGroup
    public final boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof e;
    }

    @Override // androidx.appcompat.widget.v
    public final void d(Menu menu, androidx.appcompat.view.menu.m.a aVar) {
        s();
        this.f1719e.d(menu, aVar);
    }

    @Override // android.view.View
    public final void draw(Canvas canvas) {
        int translationY;
        super.draw(canvas);
        if (this.f1720f != null) {
            if (this.f1718d.getVisibility() == 0) {
                translationY = (int) (this.f1718d.getTranslationY() + this.f1718d.getBottom() + 0.5f);
            } else {
                translationY = 0;
            }
            this.f1720f.setBounds(0, translationY, getWidth(), this.f1720f.getIntrinsicHeight() + translationY);
            this.f1720f.draw(canvas);
        }
    }

    @Override // androidx.appcompat.widget.v
    public final boolean e() {
        s();
        return this.f1719e.e();
    }

    @Override // androidx.appcompat.widget.v
    public final void f() {
        s();
        this.f1719e.f();
    }

    @Override // android.view.View
    public final boolean fitSystemWindows(Rect rect) {
        return super.fitSystemWindows(rect);
    }

    @Override // androidx.appcompat.widget.v
    public final boolean g() {
        s();
        return this.f1719e.g();
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new e(-1, -1);
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new e(getContext(), attributeSet);
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return new e(layoutParams);
    }

    public int getActionBarHideOffset() {
        ActionBarContainer actionBarContainer = this.f1718d;
        if (actionBarContainer != null) {
            return -((int) actionBarContainer.getTranslationY());
        }
        return 0;
    }

    @Override // android.view.ViewGroup
    public int getNestedScrollAxes() {
        t0.s sVar = this.A;
        return sVar.f33950b | sVar.f33949a;
    }

    public CharSequence getTitle() {
        s();
        return this.f1719e.getTitle();
    }

    @Override // androidx.appcompat.widget.v
    public final void h(int i10) {
        s();
        if (i10 == 2) {
            this.f1719e.m();
        } else if (i10 == 5) {
            this.f1719e.t();
        } else {
            if (i10 != 109) {
                return;
            }
            setOverlayMode(true);
        }
    }

    @Override // t0.q
    public final void i(int i10, View view) {
        if (i10 == 0) {
            onStopNestedScroll(view);
        }
    }

    @Override // t0.q
    public final void j(View view, View view2, int i10, int i11) {
        if (i11 == 0) {
            onNestedScrollAccepted(view, view2, i10);
        }
    }

    @Override // t0.q
    public final void k(View view, int i10, int i11, int[] iArr, int i12) {
    }

    @Override // androidx.appcompat.widget.v
    public final void l() {
        s();
        this.f1719e.o();
    }

    @Override // t0.r
    public final void m(View view, int i10, int i11, int i12, int i13, int i14, int[] iArr) {
        n(view, i10, i11, i12, i13, i14);
    }

    @Override // t0.q
    public final void n(View view, int i10, int i11, int i12, int i13, int i14) {
        if (i14 == 0) {
            onNestedScroll(view, i10, i11, i12, i13);
        }
    }

    @Override // t0.q
    public final boolean o(View view, View view2, int i10, int i11) {
        return i11 == 0 && onStartNestedScroll(view, view2, i10);
    }

    @Override // android.view.View
    public final WindowInsets onApplyWindowInsets(WindowInsets windowInsets) {
        s();
        t0.x0 x0VarG = t0.x0.g(this, windowInsets);
        boolean zP = p(this.f1718d, new Rect(x0VarG.b(), x0VarG.d(), x0VarG.c(), x0VarG.a()), false);
        WeakHashMap<View, t0.p0> weakHashMap = t0.i0.f33904a;
        Rect rect = this.f1726m;
        t0.i0.d.b(this, x0VarG, rect);
        int i10 = rect.left;
        int i11 = rect.top;
        int i12 = rect.right;
        int i13 = rect.bottom;
        t0.x0.o oVar = x0VarG.f33986a;
        t0.x0 x0VarM = oVar.m(i10, i11, i12, i13);
        this.f1730q = x0VarM;
        boolean z10 = true;
        if (!this.f1731r.equals(x0VarM)) {
            this.f1731r = this.f1730q;
            zP = true;
        }
        Rect rect2 = this.f1727n;
        if (rect2.equals(rect)) {
            z10 = zP;
        } else {
            rect2.set(rect);
        }
        if (z10) {
            requestLayout();
        }
        return oVar.a().f33986a.c().f33986a.b().f();
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        r(getContext());
        WeakHashMap<View, t0.p0> weakHashMap = t0.i0.f33904a;
        t0.i0.c.c(this);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        q();
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        int childCount = getChildCount();
        int paddingLeft = getPaddingLeft();
        int paddingTop = getPaddingTop();
        for (int i14 = 0; i14 < childCount; i14++) {
            View childAt = getChildAt(i14);
            if (childAt.getVisibility() != 8) {
                e eVar = (e) childAt.getLayoutParams();
                int measuredWidth = childAt.getMeasuredWidth();
                int measuredHeight = childAt.getMeasuredHeight();
                int i15 = ((ViewGroup.MarginLayoutParams) eVar).leftMargin + paddingLeft;
                int i16 = ((ViewGroup.MarginLayoutParams) eVar).topMargin + paddingTop;
                childAt.layout(i15, i16, measuredWidth + i15, measuredHeight + i16);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:22:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:24:0x00cf  */
    /* JADX WARN: Code duplicated, block: B:25:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:27:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:28:0x00df  */
    /* JADX WARN: Code duplicated, block: B:30:0x00e3  */
    /* JADX WARN: Code duplicated, block: B:31:0x00e9  */
    /* JADX WARN: Code duplicated, block: B:33:0x00ed  */
    /* JADX WARN: Code duplicated, block: B:34:0x00f3  */
    @Override // android.view.View
    public final void onMeasure(int i10, int i11) {
        int measuredHeight;
        t0.x0 x0Var;
        int i12;
        t0.x0.g bVar;
        s();
        measureChildWithMargins(this.f1718d, i10, 0, i11, 0);
        e eVar = (e) this.f1718d.getLayoutParams();
        int iMax = Math.max(0, this.f1718d.getMeasuredWidth() + ((ViewGroup.MarginLayoutParams) eVar).leftMargin + ((ViewGroup.MarginLayoutParams) eVar).rightMargin);
        int iMax2 = Math.max(0, this.f1718d.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) eVar).topMargin + ((ViewGroup.MarginLayoutParams) eVar).bottomMargin);
        int iCombineMeasuredStates = View.combineMeasuredStates(0, this.f1718d.getMeasuredState());
        WeakHashMap<View, t0.p0> weakHashMap = t0.i0.f33904a;
        boolean z10 = (getWindowSystemUiVisibility() & 256) != 0;
        if (z10) {
            measuredHeight = this.f1715a;
            if (this.f1722h && this.f1718d.getTabContainer() != null) {
                measuredHeight += this.f1715a;
            }
        } else {
            measuredHeight = this.f1718d.getVisibility() != 8 ? this.f1718d.getMeasuredHeight() : 0;
        }
        Rect rect = this.f1726m;
        Rect rect2 = this.f1728o;
        rect2.set(rect);
        this.f1732s = this.f1730q;
        if (this.f1721g || z10) {
            l0.b bVarC = l0.b.c(this.f1732s.b(), this.f1732s.d() + measuredHeight, this.f1732s.c(), this.f1732s.a());
            x0Var = this.f1732s;
            i12 = Build.VERSION.SDK_INT;
            if (i12 >= 34) {
                bVar = new t0.x0.f(x0Var);
            } else if (i12 >= 31) {
                bVar = new t0.x0.e(x0Var);
            } else if (i12 >= 30) {
                bVar = new t0.x0.d(x0Var);
            } else if (i12 >= 29) {
                bVar = new t0.x0.c(x0Var);
            } else {
                bVar = new t0.x0.b(x0Var);
            }
            bVar.g(bVarC);
            this.f1732s = bVar.b();
        } else {
            NoSystemUiLayoutFlagView noSystemUiLayoutFlagView = this.B;
            t0.x0 x0Var2 = D;
            Rect rect3 = this.f1729p;
            t0.i0.d.b(noSystemUiLayoutFlagView, x0Var2, rect3);
            if (rect3.equals(E)) {
                l0.b bVarC2 = l0.b.c(this.f1732s.b(), this.f1732s.d() + measuredHeight, this.f1732s.c(), this.f1732s.a());
                x0Var = this.f1732s;
                i12 = Build.VERSION.SDK_INT;
                if (i12 >= 34) {
                    bVar = new t0.x0.f(x0Var);
                } else if (i12 >= 31) {
                    bVar = new t0.x0.e(x0Var);
                } else if (i12 >= 30) {
                    bVar = new t0.x0.d(x0Var);
                } else if (i12 >= 29) {
                    bVar = new t0.x0.c(x0Var);
                } else {
                    bVar = new t0.x0.b(x0Var);
                }
                bVar.g(bVarC2);
                this.f1732s = bVar.b();
            } else {
                rect2.top += measuredHeight;
                rect2.bottom = rect2.bottom;
                this.f1732s = this.f1732s.f33986a.m(0, measuredHeight, 0, 0);
            }
        }
        p(this.f1717c, rect2, true);
        if (!this.f1733t.equals(this.f1732s)) {
            t0.x0 x0Var3 = this.f1732s;
            this.f1733t = x0Var3;
            t0.i0.b(this.f1717c, x0Var3);
        }
        measureChildWithMargins(this.f1717c, i10, 0, i11, 0);
        e eVar2 = (e) this.f1717c.getLayoutParams();
        int iMax3 = Math.max(iMax, this.f1717c.getMeasuredWidth() + ((ViewGroup.MarginLayoutParams) eVar2).leftMargin + ((ViewGroup.MarginLayoutParams) eVar2).rightMargin);
        int iMax4 = Math.max(iMax2, this.f1717c.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) eVar2).topMargin + ((ViewGroup.MarginLayoutParams) eVar2).bottomMargin);
        int iCombineMeasuredStates2 = View.combineMeasuredStates(iCombineMeasuredStates, this.f1717c.getMeasuredState());
        setMeasuredDimension(View.resolveSizeAndState(Math.max(getPaddingRight() + getPaddingLeft() + iMax3, getSuggestedMinimumWidth()), i10, iCombineMeasuredStates2), View.resolveSizeAndState(Math.max(getPaddingBottom() + getPaddingTop() + iMax4, getSuggestedMinimumHeight()), i11, iCombineMeasuredStates2 << 16));
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean onNestedFling(View view, float f10, float f11, boolean z10) {
        if (!this.f1723i || !z10) {
            return false;
        }
        this.f1734v.fling(0, 0, 0, (int) f11, 0, 0, Integer.MIN_VALUE, NetworkUtil.UNAVAILABLE);
        if (this.f1734v.getFinalY() > this.f1718d.getHeight()) {
            q();
            this.f1738z.run();
        } else {
            q();
            this.f1737y.run();
        }
        this.j = true;
        return true;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean onNestedPreFling(View view, float f10, float f11) {
        return false;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onNestedPreScroll(View view, int i10, int i11, int[] iArr) {
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onNestedScroll(View view, int i10, int i11, int i12, int i13) {
        int i14 = this.f1724k + i11;
        this.f1724k = i14;
        setActionBarHideOffset(i14);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onNestedScrollAccepted(View view, View view2, int i10) {
        androidx.appcompat.app.c0 c0Var;
        n.g gVar;
        this.A.f33949a = i10;
        this.f1724k = getActionBarHideOffset();
        q();
        d dVar = this.u;
        if (dVar == null || (gVar = (c0Var = (androidx.appcompat.app.c0) dVar).f1398s) == null) {
            return;
        }
        gVar.a();
        c0Var.f1398s = null;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean onStartNestedScroll(View view, View view2, int i10) {
        if ((i10 & 2) == 0 || this.f1718d.getVisibility() != 0) {
            return false;
        }
        return this.f1723i;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onStopNestedScroll(View view) {
        if (!this.f1723i || this.j) {
            return;
        }
        if (this.f1724k <= this.f1718d.getHeight()) {
            q();
            postDelayed(this.f1737y, 600L);
        } else {
            q();
            postDelayed(this.f1738z, 600L);
        }
    }

    @Override // android.view.View
    @Deprecated
    public final void onWindowSystemUiVisibilityChanged(int i10) {
        super.onWindowSystemUiVisibilityChanged(i10);
        s();
        int i11 = this.f1725l ^ i10;
        this.f1725l = i10;
        boolean z10 = (i10 & 4) == 0;
        boolean z11 = (i10 & 256) != 0;
        d dVar = this.u;
        if (dVar != null) {
            androidx.appcompat.app.c0 c0Var = (androidx.appcompat.app.c0) dVar;
            c0Var.f1394o = !z11;
            if (z10 || !z11) {
                if (c0Var.f1395p) {
                    c0Var.f1395p = false;
                    c0Var.w(true);
                }
            } else if (!c0Var.f1395p) {
                c0Var.f1395p = true;
                c0Var.w(true);
            }
        }
        if ((i11 & 256) == 0 || this.u == null) {
            return;
        }
        WeakHashMap<View, t0.p0> weakHashMap = t0.i0.f33904a;
        t0.i0.c.c(this);
    }

    @Override // android.view.View
    public final void onWindowVisibilityChanged(int i10) {
        super.onWindowVisibilityChanged(i10);
        this.f1716b = i10;
        d dVar = this.u;
        if (dVar != null) {
            ((androidx.appcompat.app.c0) dVar).f1393n = i10;
        }
    }

    public final void q() {
        removeCallbacks(this.f1737y);
        removeCallbacks(this.f1738z);
        ViewPropertyAnimator viewPropertyAnimator = this.f1735w;
        if (viewPropertyAnimator != null) {
            viewPropertyAnimator.cancel();
        }
    }

    public final void r(Context context) {
        TypedArray typedArrayObtainStyledAttributes = getContext().getTheme().obtainStyledAttributes(C);
        this.f1715a = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, 0);
        Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(1);
        this.f1720f = drawable;
        setWillNotDraw(drawable == null);
        typedArrayObtainStyledAttributes.recycle();
        this.f1734v = new OverScroller(context);
    }

    public final void s() {
        w wrapper;
        if (this.f1717c == null) {
            this.f1717c = (ContentFrameLayout) findViewById(R.id.action_bar_activity_content);
            this.f1718d = (ActionBarContainer) findViewById(R.id.action_bar_container);
            KeyEvent.Callback callbackFindViewById = findViewById(R.id.action_bar);
            if (callbackFindViewById instanceof w) {
                wrapper = (w) callbackFindViewById;
            } else {
                if (!(callbackFindViewById instanceof Toolbar)) {
                    throw new IllegalStateException("Can't make a decor toolbar out of ".concat(callbackFindViewById.getClass().getSimpleName()));
                }
                wrapper = ((Toolbar) callbackFindViewById).getWrapper();
            }
            this.f1719e = wrapper;
        }
    }

    public void setActionBarHideOffset(int i10) {
        q();
        this.f1718d.setTranslationY(-Math.max(0, Math.min(i10, this.f1718d.getHeight())));
    }

    public void setActionBarVisibilityCallback(d dVar) {
        this.u = dVar;
        if (getWindowToken() != null) {
            ((androidx.appcompat.app.c0) this.u).f1393n = this.f1716b;
            int i10 = this.f1725l;
            if (i10 != 0) {
                onWindowSystemUiVisibilityChanged(i10);
                WeakHashMap<View, t0.p0> weakHashMap = t0.i0.f33904a;
                t0.i0.c.c(this);
            }
        }
    }

    public void setHasNonEmbeddedTabs(boolean z10) {
        this.f1722h = z10;
    }

    public void setHideOnContentScrollEnabled(boolean z10) {
        if (z10 != this.f1723i) {
            this.f1723i = z10;
            if (z10) {
                return;
            }
            q();
            setActionBarHideOffset(0);
        }
    }

    public void setIcon(int i10) {
        s();
        this.f1719e.setIcon(i10);
    }

    public void setIcon(Drawable drawable) {
        s();
        this.f1719e.setIcon(drawable);
    }

    public void setLogo(int i10) {
        s();
        this.f1719e.q(i10);
    }

    public void setOverlayMode(boolean z10) {
        this.f1721g = z10;
    }

    public void setShowingForActionMode(boolean z10) {
    }

    public void setUiOptions(int i10) {
    }

    @Override // androidx.appcompat.widget.v
    public void setWindowCallback(Window.Callback callback) {
        s();
        this.f1719e.setWindowCallback(callback);
    }

    @Override // androidx.appcompat.widget.v
    public void setWindowTitle(CharSequence charSequence) {
        s();
        this.f1719e.setWindowTitle(charSequence);
    }

    @Override // android.view.ViewGroup
    public final boolean shouldDelayChildPressedState() {
        return false;
    }
}
