package com.google.android.material.textfield;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.appcompat.widget.q0;
import com.google.android.material.internal.CheckableImageButton;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
class StartCompoundLayout extends LinearLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TextInputLayout f12128a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final AppCompatTextView f12129b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public CharSequence f12130c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final CheckableImageButton f12131d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ColorStateList f12132e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public PorterDuff.Mode f12133f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f12134g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ImageView.ScaleType f12135h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public View.OnLongClickListener f12136i;
    public boolean j;

    public StartCompoundLayout(TextInputLayout textInputLayout, q0 q0Var) {
        CharSequence text;
        super(textInputLayout.getContext());
        this.f12128a = textInputLayout;
        setVisibility(8);
        setOrientation(0);
        setLayoutParams(new FrameLayout.LayoutParams(-2, -1, 8388611));
        CheckableImageButton checkableImageButton = (CheckableImageButton) LayoutInflater.from(getContext()).inflate(R.layout.design_text_input_start_icon, (ViewGroup) this, false);
        this.f12131d = checkableImageButton;
        if (Build.VERSION.SDK_INT < 23) {
            Context context = checkableImageButton.getContext();
            int iA = (int) d9.m.a(4, checkableImageButton.getContext());
            int[] iArr = j9.a.f25622a;
            checkableImageButton.setBackground(j9.a.C0256a.b(context, iA));
        }
        AppCompatTextView appCompatTextView = new AppCompatTextView(getContext(), null);
        this.f12129b = appCompatTextView;
        if (i9.c.f(getContext())) {
            ((ViewGroup.MarginLayoutParams) checkableImageButton.getLayoutParams()).setMarginEnd(0);
        }
        View.OnLongClickListener onLongClickListener = this.f12136i;
        checkableImageButton.setOnClickListener(null);
        r.d(checkableImageButton, onLongClickListener);
        this.f12136i = null;
        checkableImageButton.setOnLongClickListener(null);
        r.d(checkableImageButton, null);
        TypedArray typedArray = q0Var.f2114b;
        if (typedArray.hasValue(70)) {
            this.f12132e = i9.c.b(getContext(), q0Var, 70);
        }
        if (typedArray.hasValue(71)) {
            this.f12133f = d9.m.b(typedArray.getInt(71, -1), null);
        }
        if (typedArray.hasValue(67)) {
            b(q0Var.b(67));
            if (typedArray.hasValue(66) && checkableImageButton.getContentDescription() != (text = typedArray.getText(66))) {
                checkableImageButton.setContentDescription(text);
            }
            checkableImageButton.setCheckable(typedArray.getBoolean(65, true));
        }
        int dimensionPixelSize = typedArray.getDimensionPixelSize(68, getResources().getDimensionPixelSize(R.dimen.mtrl_min_touch_target_size));
        if (dimensionPixelSize < 0) {
            throw new IllegalArgumentException("startIconSize cannot be less than 0");
        }
        if (dimensionPixelSize != this.f12134g) {
            this.f12134g = dimensionPixelSize;
            checkableImageButton.setMinimumWidth(dimensionPixelSize);
            checkableImageButton.setMinimumHeight(dimensionPixelSize);
        }
        if (typedArray.hasValue(69)) {
            ImageView.ScaleType scaleTypeB = r.b(typedArray.getInt(69, -1));
            this.f12135h = scaleTypeB;
            checkableImageButton.setScaleType(scaleTypeB);
        }
        appCompatTextView.setVisibility(8);
        appCompatTextView.setId(R.id.textinput_prefix_text);
        appCompatTextView.setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
        appCompatTextView.setAccessibilityLiveRegion(1);
        w0.f.f(appCompatTextView, typedArray.getResourceId(61, 0));
        if (typedArray.hasValue(62)) {
            appCompatTextView.setTextColor(q0Var.a(62));
        }
        CharSequence text2 = typedArray.getText(60);
        this.f12130c = TextUtils.isEmpty(text2) ? null : text2;
        appCompatTextView.setText(text2);
        e();
        addView(checkableImageButton);
        addView(appCompatTextView);
    }

    public final int a() {
        int marginEnd;
        CheckableImageButton checkableImageButton = this.f12131d;
        if (checkableImageButton.getVisibility() == 0) {
            marginEnd = ((ViewGroup.MarginLayoutParams) checkableImageButton.getLayoutParams()).getMarginEnd() + checkableImageButton.getMeasuredWidth();
        } else {
            marginEnd = 0;
        }
        return this.f12129b.getPaddingStart() + getPaddingStart() + marginEnd;
    }

    public final void b(Drawable drawable) {
        CheckableImageButton checkableImageButton = this.f12131d;
        checkableImageButton.setImageDrawable(drawable);
        if (drawable != null) {
            ColorStateList colorStateList = this.f12132e;
            PorterDuff.Mode mode = this.f12133f;
            TextInputLayout textInputLayout = this.f12128a;
            r.a(textInputLayout, checkableImageButton, colorStateList, mode);
            c(true);
            r.c(textInputLayout, checkableImageButton, this.f12132e);
            return;
        }
        c(false);
        View.OnLongClickListener onLongClickListener = this.f12136i;
        checkableImageButton.setOnClickListener(null);
        r.d(checkableImageButton, onLongClickListener);
        this.f12136i = null;
        checkableImageButton.setOnLongClickListener(null);
        r.d(checkableImageButton, null);
        if (checkableImageButton.getContentDescription() != null) {
            checkableImageButton.setContentDescription(null);
        }
    }

    public final void c(boolean z10) {
        CheckableImageButton checkableImageButton = this.f12131d;
        if ((checkableImageButton.getVisibility() == 0) != z10) {
            checkableImageButton.setVisibility(z10 ? 0 : 8);
            d();
            e();
        }
    }

    public final void d() {
        EditText editText = this.f12128a.f12147e;
        if (editText == null) {
            return;
        }
        this.f12129b.setPaddingRelative(this.f12131d.getVisibility() == 0 ? 0 : editText.getPaddingStart(), editText.getCompoundPaddingTop(), getContext().getResources().getDimensionPixelSize(R.dimen.material_input_text_to_prefix_suffix_padding), editText.getCompoundPaddingBottom());
    }

    public final void e() {
        int i10 = (this.f12130c == null || this.j) ? 8 : 0;
        setVisibility((this.f12131d.getVisibility() == 0 || i10 == 0) ? 0 : 8);
        this.f12129b.setVisibility(i10);
        this.f12128a.s();
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onMeasure(int i10, int i11) {
        super.onMeasure(i10, i11);
        d();
    }
}
