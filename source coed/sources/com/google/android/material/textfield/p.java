package com.google.android.material.textfield;

import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.annotation.SuppressLint;
import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import android.widget.AutoCompleteTextView;
import android.widget.EditText;
import android.widget.Spinner;
import com.applovin.impl.za;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class p extends q {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f12219e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f12220f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final TimeInterpolator f12221g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public AutoCompleteTextView f12222h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final za f12223i;
    public final m j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final n f12224k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f12225l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f12226m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f12227n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f12228o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public AccessibilityManager f12229p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public ValueAnimator f12230q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public ValueAnimator f12231r;

    /* JADX WARN: Type inference failed for: r0v1, types: [com.google.android.material.textfield.m] */
    /* JADX WARN: Type inference failed for: r0v2, types: [com.google.android.material.textfield.n] */
    public p(EndCompoundLayout endCompoundLayout) {
        super(endCompoundLayout);
        this.f12223i = new za(this, 1);
        this.j = new View.OnFocusChangeListener() { // from class: com.google.android.material.textfield.m
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z10) {
                p pVar = this.f12215a;
                pVar.f12225l = z10;
                pVar.p();
                if (z10) {
                    return;
                }
                pVar.s(false);
                pVar.f12226m = false;
            }
        };
        this.f12224k = new AccessibilityManager.TouchExplorationStateChangeListener() { // from class: com.google.android.material.textfield.n
            @Override // android.view.accessibility.AccessibilityManager.TouchExplorationStateChangeListener
            public final void onTouchExplorationStateChanged(boolean z10) {
                p pVar = this.f12216a;
                AutoCompleteTextView autoCompleteTextView = pVar.f12222h;
                if (autoCompleteTextView == null || autoCompleteTextView.getInputType() != 0) {
                    return;
                }
                pVar.f12235d.setImportantForAccessibility(z10 ? 2 : 1);
            }
        };
        this.f12228o = Long.MAX_VALUE;
        this.f12220f = f9.c.c(endCompoundLayout.getContext(), R.attr.motionDurationShort3, 67);
        this.f12219e = f9.c.c(endCompoundLayout.getContext(), R.attr.motionDurationShort3, 50);
        this.f12221g = f9.c.d(endCompoundLayout.getContext(), R.attr.motionEasingLinearInterpolator, o8.a.f29732a);
    }

    @Override // com.google.android.material.textfield.q
    public final void a() {
        if (this.f12229p.isTouchExplorationEnabled() && this.f12222h.getInputType() != 0 && !this.f12235d.hasFocus()) {
            this.f12222h.dismissDropDown();
        }
        this.f12222h.post(new androidx.mediarouter.media.f(this, 3));
    }

    @Override // com.google.android.material.textfield.q
    public final int c() {
        return R.string.exposed_dropdown_menu_content_description;
    }

    @Override // com.google.android.material.textfield.q
    public final int d() {
        return R.drawable.mtrl_dropdown_arrow;
    }

    @Override // com.google.android.material.textfield.q
    public final View.OnFocusChangeListener e() {
        return this.j;
    }

    @Override // com.google.android.material.textfield.q
    public final View.OnClickListener f() {
        return this.f12223i;
    }

    @Override // com.google.android.material.textfield.q
    public final AccessibilityManager.TouchExplorationStateChangeListener h() {
        return this.f12224k;
    }

    @Override // com.google.android.material.textfield.q
    public final boolean i(int i10) {
        return i10 != 0;
    }

    @Override // com.google.android.material.textfield.q
    public final boolean k() {
        return this.f12227n;
    }

    @Override // com.google.android.material.textfield.q
    public final void l(EditText editText) {
        if (!(editText instanceof AutoCompleteTextView)) {
            throw new RuntimeException("EditText needs to be an AutoCompleteTextView if an Exposed Dropdown Menu is being used.");
        }
        AutoCompleteTextView autoCompleteTextView = (AutoCompleteTextView) editText;
        this.f12222h = autoCompleteTextView;
        autoCompleteTextView.setOnTouchListener(new View.OnTouchListener() { // from class: com.google.android.material.textfield.k
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                if (motionEvent.getAction() == 1) {
                    long jUptimeMillis = SystemClock.uptimeMillis();
                    p pVar = this.f12213a;
                    long j = jUptimeMillis - pVar.f12228o;
                    if (j < 0 || j > 300) {
                        pVar.f12226m = false;
                    }
                    pVar.t();
                    pVar.f12226m = true;
                    pVar.f12228o = SystemClock.uptimeMillis();
                }
                return false;
            }
        });
        this.f12222h.setOnDismissListener(new AutoCompleteTextView.OnDismissListener() { // from class: com.google.android.material.textfield.l
            @Override // android.widget.AutoCompleteTextView.OnDismissListener
            public final void onDismiss() {
                p pVar = this.f12214a;
                pVar.f12226m = true;
                pVar.f12228o = SystemClock.uptimeMillis();
                pVar.s(false);
            }
        });
        this.f12222h.setThreshold(0);
        TextInputLayout textInputLayout = this.f12232a;
        textInputLayout.setErrorIconDrawable((Drawable) null);
        if (editText.getInputType() == 0 && this.f12229p.isTouchExplorationEnabled()) {
            this.f12235d.setImportantForAccessibility(2);
        }
        textInputLayout.setEndIconVisible(true);
    }

    @Override // com.google.android.material.textfield.q
    public final void m(u0.b bVar) {
        if (this.f12222h.getInputType() == 0) {
            bVar.j(Spinner.class.getName());
        }
        if (bVar.h()) {
            bVar.n(null);
        }
    }

    @Override // com.google.android.material.textfield.q
    @SuppressLint({"WrongConstant"})
    public final void n(AccessibilityEvent accessibilityEvent) {
        if (this.f12229p.isEnabled() && this.f12222h.getInputType() == 0) {
            boolean z10 = (accessibilityEvent.getEventType() == 32768 || accessibilityEvent.getEventType() == 8) && this.f12227n && !this.f12222h.isPopupShowing();
            if (accessibilityEvent.getEventType() == 1 || z10) {
                t();
                this.f12226m = true;
                this.f12228o = SystemClock.uptimeMillis();
            }
        }
    }

    @Override // com.google.android.material.textfield.q
    public final void q() {
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        TimeInterpolator timeInterpolator = this.f12221g;
        valueAnimatorOfFloat.setInterpolator(timeInterpolator);
        valueAnimatorOfFloat.setDuration(this.f12220f);
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.google.android.material.textfield.j
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                p pVar = this.f12212a;
                pVar.getClass();
                pVar.f12235d.setAlpha(((Float) valueAnimator.getAnimatedValue()).floatValue());
            }
        });
        this.f12231r = valueAnimatorOfFloat;
        ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(1.0f, 0.0f);
        valueAnimatorOfFloat2.setInterpolator(timeInterpolator);
        valueAnimatorOfFloat2.setDuration(this.f12219e);
        valueAnimatorOfFloat2.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.google.android.material.textfield.j
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                p pVar = this.f12212a;
                pVar.getClass();
                pVar.f12235d.setAlpha(((Float) valueAnimator.getAnimatedValue()).floatValue());
            }
        });
        this.f12230q = valueAnimatorOfFloat2;
        valueAnimatorOfFloat2.addListener(new o(this, 0));
        this.f12229p = (AccessibilityManager) this.f12234c.getSystemService("accessibility");
    }

    @Override // com.google.android.material.textfield.q
    @SuppressLint({"ClickableViewAccessibility"})
    public final void r() {
        AutoCompleteTextView autoCompleteTextView = this.f12222h;
        if (autoCompleteTextView != null) {
            autoCompleteTextView.setOnTouchListener(null);
            this.f12222h.setOnDismissListener(null);
        }
    }

    public final void s(boolean z10) {
        if (this.f12227n != z10) {
            this.f12227n = z10;
            this.f12231r.cancel();
            this.f12230q.start();
        }
    }

    public final void t() {
        if (this.f12222h == null) {
            return;
        }
        long jUptimeMillis = SystemClock.uptimeMillis() - this.f12228o;
        if (jUptimeMillis < 0 || jUptimeMillis > 300) {
            this.f12226m = false;
        }
        if (this.f12226m) {
            this.f12226m = false;
            return;
        }
        s(!this.f12227n);
        if (!this.f12227n) {
            this.f12222h.dismissDropDown();
        } else {
            this.f12222h.requestFocus();
            this.f12222h.showDropDown();
        }
    }
}
