package com.google.android.material.snackbar;

import android.accessibilityservice.AccessibilityServiceInfo;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Point;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.AttributeSet;
import android.util.Log;
import android.view.Display;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityManager;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.animation.LinearInterpolator;
import android.widget.FrameLayout;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.behavior.SwipeDismissBehavior;
import com.google.android.material.snackbar.BaseTransientBottomBar;
import d9.i;
import d9.m;
import d9.n;
import java.util.List;
import java.util.WeakHashMap;
import l9.h;
import l9.k;
import studio.scillarium.ottnavigator.R;
import t0.i0;
import t0.p0;
import t0.t;
import t0.x0;

/* JADX INFO: loaded from: classes.dex */
public abstract class BaseTransientBottomBar<B extends BaseTransientBottomBar<B>> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f12004a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f12005b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f12006c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final TimeInterpolator f12007d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TimeInterpolator f12008e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final TimeInterpolator f12009f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ViewGroup f12010g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Context f12011h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final SnackbarBaseLayout f12012i;
    public final n9.e j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f12013k;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f12015m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f12016n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f12017o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f12018p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f12019q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f12020r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final AccessibilityManager f12021s;
    public static final l1.b u = o8.a.f29733b;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final LinearInterpolator f11999v = o8.a.f29732a;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public static final l1.c f12000w = o8.a.f29735d;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final int[] f12002y = {R.attr.snackbarStyle};

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final String f12003z = BaseTransientBottomBar.class.getSimpleName();

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final Handler f12001x = new Handler(Looper.getMainLooper(), new a());

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final b f12014l = new b();

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final e f12022t = new e();

    public static class Behavior extends SwipeDismissBehavior<View> {
        public final f j;

        public Behavior() {
            f fVar = new f();
            this.f11400g = Math.min(Math.max(0.0f, 0.1f), 1.0f);
            this.f11401h = Math.min(Math.max(0.0f, 0.6f), 1.0f);
            this.f11398e = 0;
            this.j = fVar;
        }

        @Override // com.google.android.material.behavior.SwipeDismissBehavior, androidx.coordinatorlayout.widget.CoordinatorLayout.c
        public final boolean g(CoordinatorLayout coordinatorLayout, View view, MotionEvent motionEvent) {
            f fVar = this.j;
            fVar.getClass();
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked != 0) {
                if (actionMasked == 1 || actionMasked == 3) {
                    g.b().e(fVar.f12038a);
                }
            } else if (coordinatorLayout.l(view, (int) motionEvent.getX(), (int) motionEvent.getY())) {
                g.b().d(fVar.f12038a);
            }
            return super.g(coordinatorLayout, view, motionEvent);
        }

        @Override // com.google.android.material.behavior.SwipeDismissBehavior
        public final boolean s(View view) {
            this.j.getClass();
            return view instanceof SnackbarBaseLayout;
        }
    }

    public static class SnackbarBaseLayout extends FrameLayout {

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public static final a f12023l = new a();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public BaseTransientBottomBar<?> f12024a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final k f12025b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f12026c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final float f12027d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final float f12028e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final int f12029f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final int f12030g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public ColorStateList f12031h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public PorterDuff.Mode f12032i;
        public Rect j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public boolean f12033k;

        public class a implements View.OnTouchListener {
            @Override // android.view.View.OnTouchListener
            @SuppressLint({"ClickableViewAccessibility"})
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return true;
            }
        }

        public SnackbarBaseLayout(Context context, AttributeSet attributeSet) {
            Drawable drawable;
            Drawable drawableG;
            super(o9.a.a(context, attributeSet, 0, 0), attributeSet);
            Context context2 = getContext();
            TypedArray typedArrayObtainStyledAttributes = context2.obtainStyledAttributes(attributeSet, n8.a.D);
            if (typedArrayObtainStyledAttributes.hasValue(6)) {
                setElevation(typedArrayObtainStyledAttributes.getDimensionPixelSize(6, 0));
            }
            this.f12026c = typedArrayObtainStyledAttributes.getInt(2, 0);
            if (typedArrayObtainStyledAttributes.hasValue(8) || typedArrayObtainStyledAttributes.hasValue(9)) {
                this.f12025b = k.c(context2, attributeSet, 0, 0).a();
            }
            this.f12027d = typedArrayObtainStyledAttributes.getFloat(3, 1.0f);
            setBackgroundTintList(i9.c.a(context2, typedArrayObtainStyledAttributes, 4));
            setBackgroundTintMode(m.b(typedArrayObtainStyledAttributes.getInt(5, -1), PorterDuff.Mode.SRC_IN));
            this.f12028e = typedArrayObtainStyledAttributes.getFloat(1, 1.0f);
            this.f12029f = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, -1);
            this.f12030g = typedArrayObtainStyledAttributes.getDimensionPixelSize(7, -1);
            typedArrayObtainStyledAttributes.recycle();
            setOnTouchListener(f12023l);
            setFocusable(true);
            if (getBackground() == null) {
                int iG = ah.a.g(ah.a.d(R.attr.colorSurface, this), getBackgroundOverlayColorAlpha(), ah.a.d(R.attr.colorOnSurface, this));
                k kVar = this.f12025b;
                if (kVar != null) {
                    l1.b bVar = BaseTransientBottomBar.u;
                    h hVar = new h(kVar);
                    hVar.o(ColorStateList.valueOf(iG));
                    drawable = hVar;
                } else {
                    Resources resources = getResources();
                    l1.b bVar2 = BaseTransientBottomBar.u;
                    float dimension = resources.getDimension(R.dimen.mtrl_snackbar_background_corner_radius);
                    GradientDrawable gradientDrawable = new GradientDrawable();
                    gradientDrawable.setShape(0);
                    gradientDrawable.setCornerRadius(dimension);
                    gradientDrawable.setColor(iG);
                    drawable = gradientDrawable;
                }
                if (this.f12031h != null) {
                    drawableG = m0.a.g(drawable);
                    drawableG.setTintList(this.f12031h);
                } else {
                    drawableG = m0.a.g(drawable);
                }
                setBackground(drawableG);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setBaseTransientBottomBar(BaseTransientBottomBar<?> baseTransientBottomBar) {
            this.f12024a = baseTransientBottomBar;
        }

        public float getActionTextColorAlpha() {
            return this.f12028e;
        }

        public int getAnimationMode() {
            return this.f12026c;
        }

        public float getBackgroundOverlayColorAlpha() {
            return this.f12027d;
        }

        public int getMaxInlineActionWidth() {
            return this.f12030g;
        }

        public int getMaxWidth() {
            return this.f12029f;
        }

        @Override // android.view.ViewGroup, android.view.View
        public final void onAttachedToWindow() {
            super.onAttachedToWindow();
            BaseTransientBottomBar<?> baseTransientBottomBar = this.f12024a;
            if (baseTransientBottomBar != null) {
                baseTransientBottomBar.c();
            }
            requestApplyInsets();
        }

        @Override // android.view.ViewGroup, android.view.View
        public final void onDetachedFromWindow() {
            boolean z10;
            super.onDetachedFromWindow();
            BaseTransientBottomBar<?> baseTransientBottomBar = this.f12024a;
            if (baseTransientBottomBar != null) {
                g gVarB = g.b();
                e eVar = baseTransientBottomBar.f12022t;
                synchronized (gVarB.f12050a) {
                    z10 = true;
                    if (!gVarB.c(eVar)) {
                        g.c cVar = gVarB.f12053d;
                        if (!(cVar != null && cVar.f12055a.get() == eVar)) {
                            z10 = false;
                        }
                    }
                }
                if (z10) {
                    BaseTransientBottomBar.f12001x.post(new n9.d(baseTransientBottomBar));
                }
            }
        }

        @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
        public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
            super.onLayout(z10, i10, i11, i12, i13);
            BaseTransientBottomBar<?> baseTransientBottomBar = this.f12024a;
            if (baseTransientBottomBar == null || !baseTransientBottomBar.f12020r) {
                return;
            }
            baseTransientBottomBar.f();
            baseTransientBottomBar.f12020r = false;
        }

        @Override // android.widget.FrameLayout, android.view.View
        public void onMeasure(int i10, int i11) {
            super.onMeasure(i10, i11);
            int i12 = this.f12029f;
            if (i12 <= 0 || getMeasuredWidth() <= i12) {
                return;
            }
            super.onMeasure(View.MeasureSpec.makeMeasureSpec(i12, 1073741824), i11);
        }

        public void setAnimationMode(int i10) {
            this.f12026c = i10;
        }

        @Override // android.view.View
        public void setBackground(Drawable drawable) {
            setBackgroundDrawable(drawable);
        }

        @Override // android.view.View
        public void setBackgroundDrawable(Drawable drawable) {
            if (drawable != null && this.f12031h != null) {
                drawable = m0.a.g(drawable.mutate());
                drawable.setTintList(this.f12031h);
                drawable.setTintMode(this.f12032i);
            }
            super.setBackgroundDrawable(drawable);
        }

        @Override // android.view.View
        public void setBackgroundTintList(ColorStateList colorStateList) {
            this.f12031h = colorStateList;
            if (getBackground() != null) {
                Drawable drawableG = m0.a.g(getBackground().mutate());
                drawableG.setTintList(colorStateList);
                drawableG.setTintMode(this.f12032i);
                if (drawableG != getBackground()) {
                    super.setBackgroundDrawable(drawableG);
                }
            }
        }

        @Override // android.view.View
        public void setBackgroundTintMode(PorterDuff.Mode mode) {
            this.f12032i = mode;
            if (getBackground() != null) {
                Drawable drawableG = m0.a.g(getBackground().mutate());
                drawableG.setTintMode(mode);
                if (drawableG != getBackground()) {
                    super.setBackgroundDrawable(drawableG);
                }
            }
        }

        @Override // android.view.View
        public void setLayoutParams(ViewGroup.LayoutParams layoutParams) {
            super.setLayoutParams(layoutParams);
            if (this.f12033k || !(layoutParams instanceof ViewGroup.MarginLayoutParams)) {
                return;
            }
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
            this.j = new Rect(marginLayoutParams.leftMargin, marginLayoutParams.topMargin, marginLayoutParams.rightMargin, marginLayoutParams.bottomMargin);
            BaseTransientBottomBar<?> baseTransientBottomBar = this.f12024a;
            if (baseTransientBottomBar != null) {
                l1.b bVar = BaseTransientBottomBar.u;
                baseTransientBottomBar.g();
            }
        }

        @Override // android.view.View
        public void setOnClickListener(View.OnClickListener onClickListener) {
            setOnTouchListener(onClickListener != null ? null : f12023l);
            super.setOnClickListener(onClickListener);
        }
    }

    public class a implements Handler.Callback {
        @Override // android.os.Handler.Callback
        public final boolean handleMessage(Message message) {
            List<AccessibilityServiceInfo> enabledAccessibilityServiceList;
            int i10 = message.what;
            if (i10 == 0) {
                BaseTransientBottomBar baseTransientBottomBar = (BaseTransientBottomBar) message.obj;
                SnackbarBaseLayout snackbarBaseLayout = baseTransientBottomBar.f12012i;
                if (snackbarBaseLayout.getParent() == null) {
                    ViewGroup.LayoutParams layoutParams = snackbarBaseLayout.getLayoutParams();
                    if (layoutParams instanceof CoordinatorLayout.f) {
                        CoordinatorLayout.f fVar = (CoordinatorLayout.f) layoutParams;
                        Behavior behavior = new Behavior();
                        f fVar2 = behavior.j;
                        fVar2.getClass();
                        fVar2.f12038a = baseTransientBottomBar.f12022t;
                        behavior.f11395b = new com.google.android.material.snackbar.e(baseTransientBottomBar);
                        fVar.b(behavior);
                        fVar.f2528g = 80;
                    }
                    ViewGroup viewGroup = baseTransientBottomBar.f12010g;
                    snackbarBaseLayout.f12033k = true;
                    viewGroup.addView(snackbarBaseLayout);
                    snackbarBaseLayout.f12033k = false;
                    baseTransientBottomBar.g();
                    snackbarBaseLayout.setVisibility(4);
                }
                if (snackbarBaseLayout.isLaidOut()) {
                    baseTransientBottomBar.f();
                    return true;
                }
                baseTransientBottomBar.f12020r = true;
                return true;
            }
            if (i10 != 1) {
                return false;
            }
            BaseTransientBottomBar baseTransientBottomBar2 = (BaseTransientBottomBar) message.obj;
            int i11 = message.arg1;
            SnackbarBaseLayout snackbarBaseLayout2 = baseTransientBottomBar2.f12012i;
            AccessibilityManager accessibilityManager = baseTransientBottomBar2.f12021s;
            if ((accessibilityManager != null && ((enabledAccessibilityServiceList = accessibilityManager.getEnabledAccessibilityServiceList(1)) == null || !enabledAccessibilityServiceList.isEmpty())) || snackbarBaseLayout2.getVisibility() != 0) {
                baseTransientBottomBar2.d();
                return true;
            }
            if (snackbarBaseLayout2.getAnimationMode() == 1) {
                ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(1.0f, 0.0f);
                valueAnimatorOfFloat.setInterpolator(baseTransientBottomBar2.f12007d);
                valueAnimatorOfFloat.addUpdateListener(new com.google.android.material.snackbar.a(baseTransientBottomBar2));
                valueAnimatorOfFloat.setDuration(baseTransientBottomBar2.f12005b);
                valueAnimatorOfFloat.addListener(new n9.a(baseTransientBottomBar2, i11));
                valueAnimatorOfFloat.start();
                return true;
            }
            ValueAnimator valueAnimator = new ValueAnimator();
            SnackbarBaseLayout snackbarBaseLayout3 = baseTransientBottomBar2.f12012i;
            int height = snackbarBaseLayout3.getHeight();
            ViewGroup.LayoutParams layoutParams2 = snackbarBaseLayout3.getLayoutParams();
            if (layoutParams2 instanceof ViewGroup.MarginLayoutParams) {
                height += ((ViewGroup.MarginLayoutParams) layoutParams2).bottomMargin;
            }
            valueAnimator.setIntValues(0, height);
            valueAnimator.setInterpolator(baseTransientBottomBar2.f12008e);
            valueAnimator.setDuration(baseTransientBottomBar2.f12006c);
            valueAnimator.addListener(new n9.c(baseTransientBottomBar2, i11));
            valueAnimator.addUpdateListener(new com.google.android.material.snackbar.d(baseTransientBottomBar2));
            valueAnimator.start();
            return true;
        }
    }

    public class b implements Runnable {
        public b() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            Rect rect;
            BaseTransientBottomBar baseTransientBottomBar = BaseTransientBottomBar.this;
            SnackbarBaseLayout snackbarBaseLayout = baseTransientBottomBar.f12012i;
            if (snackbarBaseLayout != null) {
                WindowManager windowManager = (WindowManager) baseTransientBottomBar.f12011h.getSystemService("window");
                if (Build.VERSION.SDK_INT >= 30) {
                    rect = n.a(windowManager);
                } else {
                    Display defaultDisplay = windowManager.getDefaultDisplay();
                    Point point = new Point();
                    defaultDisplay.getRealSize(point);
                    rect = new Rect();
                    rect.right = point.x;
                    rect.bottom = point.y;
                }
                int iHeight = rect.height();
                int[] iArr = new int[2];
                snackbarBaseLayout.getLocationInWindow(iArr);
                int height = (iHeight - (snackbarBaseLayout.getHeight() + iArr[1])) + ((int) snackbarBaseLayout.getTranslationY());
                int i10 = baseTransientBottomBar.f12018p;
                if (height >= i10) {
                    baseTransientBottomBar.f12019q = i10;
                    return;
                }
                ViewGroup.LayoutParams layoutParams = snackbarBaseLayout.getLayoutParams();
                if (!(layoutParams instanceof ViewGroup.MarginLayoutParams)) {
                    Log.w(BaseTransientBottomBar.f12003z, "Unable to apply gesture inset because layout params are not MarginLayoutParams");
                    return;
                }
                int i11 = baseTransientBottomBar.f12018p;
                baseTransientBottomBar.f12019q = i11;
                ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
                marginLayoutParams.bottomMargin = (i11 - height) + marginLayoutParams.bottomMargin;
                snackbarBaseLayout.requestLayout();
            }
        }
    }

    public class c implements t {
        public c() {
        }

        @Override // t0.t
        public final x0 a(View view, x0 x0Var) {
            int iA = x0Var.a();
            BaseTransientBottomBar baseTransientBottomBar = BaseTransientBottomBar.this;
            baseTransientBottomBar.f12015m = iA;
            baseTransientBottomBar.f12016n = x0Var.b();
            baseTransientBottomBar.f12017o = x0Var.c();
            baseTransientBottomBar.g();
            return x0Var;
        }
    }

    public class d extends t0.a {
        public d() {
        }

        @Override // t0.a
        public final void d(View view, u0.b bVar) {
            AccessibilityNodeInfo accessibilityNodeInfo = bVar.f34539a;
            this.f33862a.onInitializeAccessibilityNodeInfo(view, accessibilityNodeInfo);
            bVar.a(1048576);
            accessibilityNodeInfo.setDismissable(true);
        }

        @Override // t0.a
        public final boolean g(View view, int i10, Bundle bundle) {
            if (i10 != 1048576) {
                return super.g(view, i10, bundle);
            }
            BaseTransientBottomBar.this.a();
            return true;
        }
    }

    public class e implements g.b {
        public e() {
        }

        @Override // com.google.android.material.snackbar.g.b
        public final void a(int i10) {
            Handler handler = BaseTransientBottomBar.f12001x;
            handler.sendMessage(handler.obtainMessage(1, i10, 0, BaseTransientBottomBar.this));
        }

        @Override // com.google.android.material.snackbar.g.b
        public final void show() {
            Handler handler = BaseTransientBottomBar.f12001x;
            handler.sendMessage(handler.obtainMessage(0, BaseTransientBottomBar.this));
        }
    }

    public static class f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public e f12038a;
    }

    public BaseTransientBottomBar(Context context, ViewGroup viewGroup, View view, n9.e eVar) {
        if (view == null) {
            throw new IllegalArgumentException("Transient bottom bar must have non-null content");
        }
        if (eVar == null) {
            throw new IllegalArgumentException("Transient bottom bar must have non-null callback");
        }
        this.f12010g = viewGroup;
        this.j = eVar;
        this.f12011h = context;
        i.c(context, i.f21651a, "Theme.AppCompat");
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(f12002y);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, -1);
        typedArrayObtainStyledAttributes.recycle();
        SnackbarBaseLayout snackbarBaseLayout = (SnackbarBaseLayout) layoutInflaterFrom.inflate(resourceId != -1 ? R.layout.mtrl_layout_snackbar : R.layout.design_layout_snackbar, viewGroup, false);
        this.f12012i = snackbarBaseLayout;
        snackbarBaseLayout.setBaseTransientBottomBar(this);
        if (view instanceof SnackbarContentLayout) {
            SnackbarContentLayout snackbarContentLayout = (SnackbarContentLayout) view;
            float actionTextColorAlpha = snackbarBaseLayout.getActionTextColorAlpha();
            if (actionTextColorAlpha != 1.0f) {
                snackbarContentLayout.f12040b.setTextColor(ah.a.g(ah.a.d(R.attr.colorSurface, snackbarContentLayout), actionTextColorAlpha, snackbarContentLayout.f12040b.getCurrentTextColor()));
            }
            snackbarContentLayout.setMaxInlineActionWidth(snackbarBaseLayout.getMaxInlineActionWidth());
        }
        snackbarBaseLayout.addView(view);
        snackbarBaseLayout.setAccessibilityLiveRegion(1);
        snackbarBaseLayout.setImportantForAccessibility(1);
        snackbarBaseLayout.setFitsSystemWindows(true);
        c cVar = new c();
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        i0.d.l(snackbarBaseLayout, cVar);
        i0.q(snackbarBaseLayout, new d());
        this.f12021s = (AccessibilityManager) context.getSystemService("accessibility");
        this.f12006c = f9.c.c(context, R.attr.motionDurationLong2, 250);
        this.f12004a = f9.c.c(context, R.attr.motionDurationLong2, 150);
        this.f12005b = f9.c.c(context, R.attr.motionDurationMedium1, 75);
        this.f12007d = f9.c.d(context, R.attr.motionEasingEmphasizedInterpolator, f11999v);
        this.f12009f = f9.c.d(context, R.attr.motionEasingEmphasizedInterpolator, f12000w);
        this.f12008e = f9.c.d(context, R.attr.motionEasingEmphasizedInterpolator, u);
    }

    public void a() {
        b(3);
    }

    public final void b(int i10) {
        g gVarB = g.b();
        e eVar = this.f12022t;
        synchronized (gVarB.f12050a) {
            try {
                if (gVarB.c(eVar)) {
                    gVarB.a(gVarB.f12052c, i10);
                } else {
                    g.c cVar = gVarB.f12053d;
                    if (cVar != null && cVar.f12055a.get() == eVar) {
                        gVarB.a(gVarB.f12053d, i10);
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void c() {
        WindowInsets rootWindowInsets;
        if (Build.VERSION.SDK_INT < 29 || (rootWindowInsets = this.f12012i.getRootWindowInsets()) == null) {
            return;
        }
        this.f12018p = rootWindowInsets.getMandatorySystemGestureInsets().bottom;
        g();
    }

    public final void d() {
        g gVarB = g.b();
        e eVar = this.f12022t;
        synchronized (gVarB.f12050a) {
            try {
                if (gVarB.c(eVar)) {
                    gVarB.f12052c = null;
                    g.c cVar = gVarB.f12053d;
                    if (cVar != null && cVar != null) {
                        gVarB.f12052c = cVar;
                        gVarB.f12053d = null;
                        g.b bVar = cVar.f12055a.get();
                        if (bVar != null) {
                            bVar.show();
                        } else {
                            gVarB.f12052c = null;
                        }
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        ViewParent parent = this.f12012i.getParent();
        if (parent instanceof ViewGroup) {
            ((ViewGroup) parent).removeView(this.f12012i);
        }
    }

    public final void e() {
        g gVarB = g.b();
        e eVar = this.f12022t;
        synchronized (gVarB.f12050a) {
            try {
                if (gVarB.c(eVar)) {
                    gVarB.f(gVarB.f12052c);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void f() {
        List<AccessibilityServiceInfo> enabledAccessibilityServiceList;
        SnackbarBaseLayout snackbarBaseLayout = this.f12012i;
        AccessibilityManager accessibilityManager = this.f12021s;
        if (accessibilityManager == null || ((enabledAccessibilityServiceList = accessibilityManager.getEnabledAccessibilityServiceList(1)) != null && enabledAccessibilityServiceList.isEmpty())) {
            snackbarBaseLayout.post(new com.google.android.material.snackbar.f(this));
            return;
        }
        if (snackbarBaseLayout.getParent() != null) {
            snackbarBaseLayout.setVisibility(0);
        }
        e();
    }

    public final void g() {
        SnackbarBaseLayout snackbarBaseLayout = this.f12012i;
        ViewGroup.LayoutParams layoutParams = snackbarBaseLayout.getLayoutParams();
        boolean z10 = layoutParams instanceof ViewGroup.MarginLayoutParams;
        String str = f12003z;
        if (!z10) {
            Log.w(str, "Unable to update margins because layout params are not MarginLayoutParams");
            return;
        }
        if (snackbarBaseLayout.j == null) {
            Log.w(str, "Unable to update margins because original view margins are not set");
            return;
        }
        if (snackbarBaseLayout.getParent() == null) {
            return;
        }
        int i10 = this.f12015m;
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
        Rect rect = snackbarBaseLayout.j;
        int i11 = rect.bottom + i10;
        int i12 = rect.left + this.f12016n;
        int i13 = rect.right + this.f12017o;
        int i14 = rect.top;
        boolean z11 = (marginLayoutParams.bottomMargin == i11 && marginLayoutParams.leftMargin == i12 && marginLayoutParams.rightMargin == i13 && marginLayoutParams.topMargin == i14) ? false : true;
        if (z11) {
            marginLayoutParams.bottomMargin = i11;
            marginLayoutParams.leftMargin = i12;
            marginLayoutParams.rightMargin = i13;
            marginLayoutParams.topMargin = i14;
            snackbarBaseLayout.requestLayout();
        }
        if ((z11 || this.f12019q != this.f12018p) && Build.VERSION.SDK_INT >= 29 && this.f12018p > 0) {
            ViewGroup.LayoutParams layoutParams2 = snackbarBaseLayout.getLayoutParams();
            if ((layoutParams2 instanceof CoordinatorLayout.f) && (((CoordinatorLayout.f) layoutParams2).f2522a instanceof SwipeDismissBehavior)) {
                b bVar = this.f12014l;
                snackbarBaseLayout.removeCallbacks(bVar);
                snackbarBaseLayout.post(bVar);
            }
        }
    }
}
