package androidx.appcompat.widget;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.Resources;
import android.graphics.Rect;
import android.os.Build;
import android.os.IBinder;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityManager;
import java.lang.reflect.Method;
import java.util.WeakHashMap;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class z0 implements View.OnLongClickListener, View.OnHoverListener, View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static z0 f2180k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static z0 f2181l;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f2182a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final CharSequence f2183b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f2184c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final x0 f2185d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final y0 f2186e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f2187f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f2188g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public a1 f2189h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f2190i;
    public boolean j;

    public z0(View view, CharSequence charSequence) {
        int i10 = 0;
        this.f2185d = new x0(this, i10);
        this.f2186e = new y0(this, i10);
        this.f2182a = view;
        this.f2183b = charSequence;
        ViewConfiguration viewConfiguration = ViewConfiguration.get(view.getContext());
        Method method = t0.j0.f33926a;
        this.f2184c = Build.VERSION.SDK_INT >= 28 ? t0.j0.b.a(viewConfiguration) : viewConfiguration.getScaledTouchSlop() / 2;
        this.j = true;
        view.setOnLongClickListener(this);
        view.setOnHoverListener(this);
    }

    public static void b(z0 z0Var) {
        z0 z0Var2 = f2180k;
        if (z0Var2 != null) {
            z0Var2.f2182a.removeCallbacks(z0Var2.f2185d);
        }
        f2180k = z0Var;
        if (z0Var != null) {
            z0Var.f2182a.postDelayed(z0Var.f2185d, ViewConfiguration.getLongPressTimeout());
        }
    }

    public final void a() {
        z0 z0Var = f2181l;
        View view = this.f2182a;
        if (z0Var == this) {
            f2181l = null;
            a1 a1Var = this.f2189h;
            if (a1Var != null) {
                View view2 = a1Var.f1977b;
                if (view2.getParent() != null) {
                    ((WindowManager) a1Var.f1976a.getSystemService("window")).removeView(view2);
                }
                this.f2189h = null;
                this.j = true;
                view.removeOnAttachStateChangeListener(this);
            } else {
                Log.e("TooltipCompatHandler", "sActiveHandler.mPopup == null");
            }
        }
        if (f2180k == this) {
            b(null);
        }
        view.removeCallbacks(this.f2186e);
    }

    public final void c(boolean z10) {
        int height;
        int i10;
        int i11;
        char c10;
        long longPressTimeout;
        long j;
        long j10;
        View view = this.f2182a;
        if (view.isAttachedToWindow()) {
            b(null);
            z0 z0Var = f2181l;
            if (z0Var != null) {
                z0Var.a();
            }
            f2181l = this;
            this.f2190i = z10;
            a1 a1Var = new a1(view.getContext());
            this.f2189h = a1Var;
            int width = this.f2187f;
            int i12 = this.f2188g;
            boolean z11 = this.f2190i;
            View view2 = a1Var.f1977b;
            ViewParent parent = view2.getParent();
            Context context = a1Var.f1976a;
            if (parent != null && view2.getParent() != null) {
                ((WindowManager) context.getSystemService("window")).removeView(view2);
            }
            a1Var.f1978c.setText(this.f2183b);
            IBinder applicationWindowToken = view.getApplicationWindowToken();
            WindowManager.LayoutParams layoutParams = a1Var.f1979d;
            layoutParams.token = applicationWindowToken;
            int dimensionPixelOffset = context.getResources().getDimensionPixelOffset(R.dimen.tooltip_precise_anchor_threshold);
            if (view.getWidth() < dimensionPixelOffset) {
                width = view.getWidth() / 2;
            }
            if (view.getHeight() >= dimensionPixelOffset) {
                int dimensionPixelOffset2 = context.getResources().getDimensionPixelOffset(R.dimen.tooltip_precise_anchor_extra_offset);
                height = i12 + dimensionPixelOffset2;
                i10 = i12 - dimensionPixelOffset2;
            } else {
                height = view.getHeight();
                i10 = 0;
            }
            layoutParams.gravity = 49;
            int dimensionPixelOffset3 = context.getResources().getDimensionPixelOffset(z11 ? R.dimen.tooltip_y_offset_touch : R.dimen.tooltip_y_offset_non_touch);
            View rootView = view.getRootView();
            ViewGroup.LayoutParams layoutParams2 = rootView.getLayoutParams();
            if (!(layoutParams2 instanceof WindowManager.LayoutParams) || ((WindowManager.LayoutParams) layoutParams2).type != 2) {
                for (Context context2 = view.getContext(); context2 instanceof ContextWrapper; context2 = ((ContextWrapper) context2).getBaseContext()) {
                    if (context2 instanceof Activity) {
                        rootView = ((Activity) context2).getWindow().getDecorView();
                        break;
                    }
                }
            }
            if (rootView == null) {
                Log.e("TooltipPopup", "Cannot find app view");
            } else {
                Rect rect = a1Var.f1980e;
                rootView.getWindowVisibleDisplayFrame(rect);
                if (rect.left >= 0 || rect.top >= 0) {
                    i11 = 0;
                    c10 = 1;
                } else {
                    Resources resources = context.getResources();
                    c10 = 1;
                    int identifier = resources.getIdentifier("status_bar_height", "dimen", "android");
                    int dimensionPixelSize = identifier != 0 ? resources.getDimensionPixelSize(identifier) : 0;
                    DisplayMetrics displayMetrics = resources.getDisplayMetrics();
                    i11 = 0;
                    rect.set(0, dimensionPixelSize, displayMetrics.widthPixels, displayMetrics.heightPixels);
                }
                int[] iArr = a1Var.f1982g;
                rootView.getLocationOnScreen(iArr);
                int[] iArr2 = a1Var.f1981f;
                view.getLocationOnScreen(iArr2);
                int i13 = iArr2[i11] - iArr[i11];
                iArr2[i11] = i13;
                iArr2[c10] = iArr2[c10] - iArr[c10];
                layoutParams.x = (i13 + width) - (rootView.getWidth() / 2);
                int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(i11, i11);
                view2.measure(iMakeMeasureSpec, iMakeMeasureSpec);
                int measuredHeight = view2.getMeasuredHeight();
                int i14 = iArr2[c10];
                int i15 = ((i14 + i10) - dimensionPixelOffset3) - measuredHeight;
                int i16 = i14 + height + dimensionPixelOffset3;
                if (z11) {
                    if (i15 >= 0) {
                        layoutParams.y = i15;
                    } else {
                        layoutParams.y = i16;
                    }
                } else if (measuredHeight + i16 <= rect.height()) {
                    layoutParams.y = i16;
                } else {
                    layoutParams.y = i15;
                }
            }
            ((WindowManager) context.getSystemService("window")).addView(view2, layoutParams);
            view.addOnAttachStateChangeListener(this);
            if (this.f2190i) {
                j10 = 2500;
            } else {
                WeakHashMap<View, t0.p0> weakHashMap = t0.i0.f33904a;
                if ((view.getWindowSystemUiVisibility() & 1) == 1) {
                    longPressTimeout = ViewConfiguration.getLongPressTimeout();
                    j = 3000;
                } else {
                    longPressTimeout = ViewConfiguration.getLongPressTimeout();
                    j = 15000;
                }
                j10 = j - longPressTimeout;
            }
            y0 y0Var = this.f2186e;
            view.removeCallbacks(y0Var);
            view.postDelayed(y0Var, j10);
        }
    }

    /* JADX WARN: Code duplicated, block: B:29:0x0066  */
    @Override // android.view.View.OnHoverListener
    public final boolean onHover(View view, MotionEvent motionEvent) {
        if (this.f2189h == null || !this.f2190i) {
            View view2 = this.f2182a;
            AccessibilityManager accessibilityManager = (AccessibilityManager) view2.getContext().getSystemService("accessibility");
            if (!accessibilityManager.isEnabled() || !accessibilityManager.isTouchExplorationEnabled()) {
                int action = motionEvent.getAction();
                if (action != 7) {
                    if (action == 10) {
                        this.j = true;
                        a();
                        return false;
                    }
                } else if (view2.isEnabled() && this.f2189h == null) {
                    int x2 = (int) motionEvent.getX();
                    int y8 = (int) motionEvent.getY();
                    if (this.j) {
                        this.f2187f = x2;
                        this.f2188g = y8;
                        this.j = false;
                        b(this);
                    } else {
                        int iAbs = Math.abs(x2 - this.f2187f);
                        int i10 = this.f2184c;
                        if (iAbs > i10 || Math.abs(y8 - this.f2188g) > i10) {
                            this.f2187f = x2;
                            this.f2188g = y8;
                            this.j = false;
                            b(this);
                        }
                    }
                }
            }
        }
        return false;
    }

    @Override // android.view.View.OnLongClickListener
    public final boolean onLongClick(View view) {
        this.f2187f = view.getWidth() / 2;
        this.f2188g = view.getHeight() / 2;
        c(true);
        return true;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewAttachedToWindow(View view) {
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewDetachedFromWindow(View view) {
        a();
    }
}
