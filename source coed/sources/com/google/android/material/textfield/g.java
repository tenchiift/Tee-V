package com.google.android.material.textfield;

import ah.p5;
import android.animation.AnimatorSet;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.view.View;
import android.widget.EditText;
import com.google.android.material.internal.CheckableImageButton;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class g extends q {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f12203e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f12204f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final TimeInterpolator f12205g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TimeInterpolator f12206h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public EditText f12207i;
    public final a j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final b f12208k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public AnimatorSet f12209l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ValueAnimator f12210m;

    /* JADX WARN: Type inference failed for: r0v1, types: [com.google.android.material.textfield.b] */
    public g(EndCompoundLayout endCompoundLayout) {
        super(endCompoundLayout);
        this.j = new a(this, 0);
        this.f12208k = new View.OnFocusChangeListener() { // from class: com.google.android.material.textfield.b
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z10) {
                g gVar = this.f12198a;
                gVar.s(gVar.t());
            }
        };
        this.f12203e = f9.c.c(endCompoundLayout.getContext(), R.attr.motionDurationShort3, 100);
        this.f12204f = f9.c.c(endCompoundLayout.getContext(), R.attr.motionDurationShort3, 150);
        this.f12205g = f9.c.d(endCompoundLayout.getContext(), R.attr.motionEasingLinearInterpolator, o8.a.f29732a);
        this.f12206h = f9.c.d(endCompoundLayout.getContext(), R.attr.motionEasingEmphasizedInterpolator, o8.a.f29735d);
    }

    @Override // com.google.android.material.textfield.q
    public final void a() {
        if (this.f12233b.f12105p != null) {
            return;
        }
        s(t());
    }

    @Override // com.google.android.material.textfield.q
    public final int c() {
        return R.string.clear_text_end_icon_content_description;
    }

    @Override // com.google.android.material.textfield.q
    public final int d() {
        return R.drawable.mtrl_ic_cancel;
    }

    @Override // com.google.android.material.textfield.q
    public final View.OnFocusChangeListener e() {
        return this.f12208k;
    }

    @Override // com.google.android.material.textfield.q
    public final View.OnClickListener f() {
        return this.j;
    }

    @Override // com.google.android.material.textfield.q
    public final View.OnFocusChangeListener g() {
        return this.f12208k;
    }

    @Override // com.google.android.material.textfield.q
    public final void l(EditText editText) {
        this.f12207i = editText;
        this.f12232a.setEndIconVisible(t());
    }

    @Override // com.google.android.material.textfield.q
    public final void o(boolean z10) {
        if (this.f12233b.f12105p == null) {
            return;
        }
        s(z10);
    }

    @Override // com.google.android.material.textfield.q
    public final void q() {
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.8f, 1.0f);
        valueAnimatorOfFloat.setInterpolator(this.f12206h);
        valueAnimatorOfFloat.setDuration(this.f12204f);
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.google.android.material.textfield.d
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                g gVar = this.f12200a;
                gVar.getClass();
                float fFloatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                CheckableImageButton checkableImageButton = gVar.f12235d;
                checkableImageButton.setScaleX(fFloatValue);
                checkableImageButton.setScaleY(fFloatValue);
            }
        });
        ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(0.0f, 1.0f);
        TimeInterpolator timeInterpolator = this.f12205g;
        valueAnimatorOfFloat2.setInterpolator(timeInterpolator);
        int i10 = this.f12203e;
        valueAnimatorOfFloat2.setDuration(i10);
        valueAnimatorOfFloat2.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.google.android.material.textfield.c
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                g gVar = this.f12199a;
                gVar.getClass();
                gVar.f12235d.setAlpha(((Float) valueAnimator.getAnimatedValue()).floatValue());
            }
        });
        AnimatorSet animatorSet = new AnimatorSet();
        this.f12209l = animatorSet;
        animatorSet.playTogether(valueAnimatorOfFloat, valueAnimatorOfFloat2);
        this.f12209l.addListener(new e(this));
        ValueAnimator valueAnimatorOfFloat3 = ValueAnimator.ofFloat(1.0f, 0.0f);
        valueAnimatorOfFloat3.setInterpolator(timeInterpolator);
        valueAnimatorOfFloat3.setDuration(i10);
        valueAnimatorOfFloat3.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.google.android.material.textfield.c
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                g gVar = this.f12199a;
                gVar.getClass();
                gVar.f12235d.setAlpha(((Float) valueAnimator.getAnimatedValue()).floatValue());
            }
        });
        this.f12210m = valueAnimatorOfFloat3;
        valueAnimatorOfFloat3.addListener(new f(this));
    }

    @Override // com.google.android.material.textfield.q
    public final void r() {
        EditText editText = this.f12207i;
        if (editText != null) {
            editText.post(new p5(this, 8));
        }
    }

    public final void s(boolean z10) {
        boolean z11 = this.f12233b.d() == z10;
        if (z10 && !this.f12209l.isRunning()) {
            this.f12210m.cancel();
            this.f12209l.start();
            if (z11) {
                this.f12209l.end();
                return;
            }
            return;
        }
        if (z10) {
            return;
        }
        this.f12209l.cancel();
        this.f12210m.start();
        if (z11) {
            this.f12210m.end();
        }
    }

    public final boolean t() {
        EditText editText = this.f12207i;
        if (editText != null) {
            return (editText.hasFocus() || this.f12235d.hasFocus()) && this.f12207i.getText().length() > 0;
        }
        return false;
    }
}
