package com.google.android.material.textfield;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.text.TextUtils;
import android.util.Property;
import android.view.View;
import android.view.animation.LinearInterpolator;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatTextView;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class s {
    public ColorStateList A;
    public Typeface B;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f12236a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f12237b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f12238c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final TimeInterpolator f12239d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TimeInterpolator f12240e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final TimeInterpolator f12241f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Context f12242g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TextInputLayout f12243h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public LinearLayout f12244i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public FrameLayout f12245k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public AnimatorSet f12246l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final float f12247m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f12248n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f12249o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public CharSequence f12250p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f12251q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public AppCompatTextView f12252r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public CharSequence f12253s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f12254t;
    public int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public ColorStateList f12255v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public CharSequence f12256w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f12257x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public AppCompatTextView f12258y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f12259z;

    public class a extends AnimatorListenerAdapter {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ int f12260a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ TextView f12261b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ int f12262c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ TextView f12263d;

        public a(int i10, TextView textView, int i11, TextView textView2) {
            this.f12260a = i10;
            this.f12261b = textView;
            this.f12262c = i11;
            this.f12263d = textView2;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public final void onAnimationEnd(Animator animator) {
            AppCompatTextView appCompatTextView;
            int i10 = this.f12260a;
            s sVar = s.this;
            sVar.f12248n = i10;
            sVar.f12246l = null;
            TextView textView = this.f12261b;
            if (textView != null) {
                textView.setVisibility(4);
                if (this.f12262c == 1 && (appCompatTextView = sVar.f12252r) != null) {
                    appCompatTextView.setText((CharSequence) null);
                }
            }
            TextView textView2 = this.f12263d;
            if (textView2 != null) {
                textView2.setTranslationY(0.0f);
                textView2.setAlpha(1.0f);
            }
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public final void onAnimationStart(Animator animator) {
            TextView textView = this.f12263d;
            if (textView != null) {
                textView.setVisibility(0);
                textView.setAlpha(0.0f);
            }
        }
    }

    public s(TextInputLayout textInputLayout) {
        Context context = textInputLayout.getContext();
        this.f12242g = context;
        this.f12243h = textInputLayout;
        this.f12247m = context.getResources().getDimensionPixelSize(R.dimen.design_textinput_caption_translate_y);
        this.f12236a = f9.c.c(context, R.attr.motionDurationShort4, 217);
        this.f12237b = f9.c.c(context, R.attr.motionDurationMedium4, 167);
        this.f12238c = f9.c.c(context, R.attr.motionDurationShort4, 167);
        this.f12239d = f9.c.d(context, R.attr.motionEasingEmphasizedDecelerateInterpolator, o8.a.f29735d);
        LinearInterpolator linearInterpolator = o8.a.f29732a;
        this.f12240e = f9.c.d(context, R.attr.motionEasingEmphasizedDecelerateInterpolator, linearInterpolator);
        this.f12241f = f9.c.d(context, R.attr.motionEasingLinearInterpolator, linearInterpolator);
    }

    public final void a(AppCompatTextView appCompatTextView, int i10) {
        if (this.f12244i == null && this.f12245k == null) {
            Context context = this.f12242g;
            LinearLayout linearLayout = new LinearLayout(context);
            this.f12244i = linearLayout;
            linearLayout.setOrientation(0);
            LinearLayout linearLayout2 = this.f12244i;
            TextInputLayout textInputLayout = this.f12243h;
            textInputLayout.addView(linearLayout2, -1, -2);
            this.f12245k = new FrameLayout(context);
            this.f12244i.addView(this.f12245k, new LinearLayout.LayoutParams(0, -2, 1.0f));
            if (textInputLayout.getEditText() != null) {
                b();
            }
        }
        if (i10 == 0 || i10 == 1) {
            this.f12245k.setVisibility(0);
            this.f12245k.addView(appCompatTextView);
        } else {
            this.f12244i.addView(appCompatTextView, new LinearLayout.LayoutParams(-2, -2));
        }
        this.f12244i.setVisibility(0);
        this.j++;
    }

    public final void b() {
        if (this.f12244i != null) {
            TextInputLayout textInputLayout = this.f12243h;
            if (textInputLayout.getEditText() != null) {
                EditText editText = textInputLayout.getEditText();
                Context context = this.f12242g;
                boolean zF = i9.c.f(context);
                LinearLayout linearLayout = this.f12244i;
                int paddingStart = editText.getPaddingStart();
                if (zF) {
                    paddingStart = context.getResources().getDimensionPixelSize(R.dimen.material_helper_text_font_1_3_padding_horizontal);
                }
                int dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.material_helper_text_default_padding_top);
                if (zF) {
                    dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.material_helper_text_font_1_3_padding_top);
                }
                int paddingEnd = editText.getPaddingEnd();
                if (zF) {
                    paddingEnd = context.getResources().getDimensionPixelSize(R.dimen.material_helper_text_font_1_3_padding_horizontal);
                }
                linearLayout.setPaddingRelative(paddingStart, dimensionPixelSize, paddingEnd, 0);
            }
        }
    }

    public final void c() {
        AnimatorSet animatorSet = this.f12246l;
        if (animatorSet != null) {
            animatorSet.cancel();
        }
    }

    public final void d(ArrayList arrayList, boolean z10, AppCompatTextView appCompatTextView, int i10, int i11, int i12) {
        if (appCompatTextView == null || !z10) {
            return;
        }
        if (i10 == i12 || i10 == i11) {
            boolean z11 = i12 == i10;
            ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(appCompatTextView, (Property<AppCompatTextView, Float>) View.ALPHA, z11 ? 1.0f : 0.0f);
            int i13 = this.f12238c;
            objectAnimatorOfFloat.setDuration(z11 ? this.f12237b : i13);
            objectAnimatorOfFloat.setInterpolator(z11 ? this.f12240e : this.f12241f);
            if (i10 == i12 && i11 != 0) {
                objectAnimatorOfFloat.setStartDelay(i13);
            }
            arrayList.add(objectAnimatorOfFloat);
            if (i12 != i10 || i11 == 0) {
                return;
            }
            ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(appCompatTextView, (Property<AppCompatTextView, Float>) View.TRANSLATION_Y, -this.f12247m, 0.0f);
            objectAnimatorOfFloat2.setDuration(this.f12236a);
            objectAnimatorOfFloat2.setInterpolator(this.f12239d);
            objectAnimatorOfFloat2.setStartDelay(i13);
            arrayList.add(objectAnimatorOfFloat2);
        }
    }

    public final TextView e(int i10) {
        if (i10 == 1) {
            return this.f12252r;
        }
        if (i10 != 2) {
            return null;
        }
        return this.f12258y;
    }

    public final void f() {
        this.f12250p = null;
        c();
        if (this.f12248n == 1) {
            if (!this.f12257x || TextUtils.isEmpty(this.f12256w)) {
                this.f12249o = 0;
            } else {
                this.f12249o = 2;
            }
        }
        i(this.f12248n, this.f12249o, h(this.f12252r, ""));
    }

    public final void g(AppCompatTextView appCompatTextView, int i10) {
        FrameLayout frameLayout;
        LinearLayout linearLayout = this.f12244i;
        if (linearLayout == null) {
            return;
        }
        if ((i10 == 0 || i10 == 1) && (frameLayout = this.f12245k) != null) {
            frameLayout.removeView(appCompatTextView);
        } else {
            linearLayout.removeView(appCompatTextView);
        }
        int i11 = this.j - 1;
        this.j = i11;
        LinearLayout linearLayout2 = this.f12244i;
        if (i11 == 0) {
            linearLayout2.setVisibility(8);
        }
    }

    public final boolean h(AppCompatTextView appCompatTextView, CharSequence charSequence) {
        TextInputLayout textInputLayout = this.f12243h;
        if (textInputLayout.isLaidOut() && textInputLayout.isEnabled()) {
            return (this.f12249o == this.f12248n && appCompatTextView != null && TextUtils.equals(appCompatTextView.getText(), charSequence)) ? false : true;
        }
        return false;
    }

    public final void i(int i10, int i11, boolean z10) {
        TextView textViewE;
        TextView textViewE2;
        s sVar = this;
        if (i10 == i11) {
            return;
        }
        if (z10) {
            AnimatorSet animatorSet = new AnimatorSet();
            sVar.f12246l = animatorSet;
            ArrayList arrayList = new ArrayList();
            sVar.d(arrayList, sVar.f12257x, sVar.f12258y, 2, i10, i11);
            sVar.d(arrayList, sVar.f12251q, sVar.f12252r, 1, i10, i11);
            int size = arrayList.size();
            long jMax = 0;
            for (int i12 = 0; i12 < size; i12++) {
                Animator animator = (Animator) arrayList.get(i12);
                jMax = Math.max(jMax, animator.getDuration() + animator.getStartDelay());
            }
            ValueAnimator valueAnimatorOfInt = ValueAnimator.ofInt(0, 0);
            valueAnimatorOfInt.setDuration(jMax);
            arrayList.add(0, valueAnimatorOfInt);
            animatorSet.playTogether(arrayList);
            a aVar = new a(i11, e(i10), i10, sVar.e(i11));
            sVar = this;
            animatorSet.addListener(aVar);
            animatorSet.start();
        } else if (i10 != i11) {
            if (i11 != 0 && (textViewE2 = sVar.e(i11)) != null) {
                textViewE2.setVisibility(0);
                textViewE2.setAlpha(1.0f);
            }
            if (i10 != 0 && (textViewE = e(i10)) != null) {
                textViewE.setVisibility(4);
                if (i10 == 1) {
                    textViewE.setText((CharSequence) null);
                }
            }
            sVar.f12248n = i11;
        }
        TextInputLayout textInputLayout = sVar.f12243h;
        textInputLayout.t();
        textInputLayout.w(z10, false);
        textInputLayout.z();
    }
}
