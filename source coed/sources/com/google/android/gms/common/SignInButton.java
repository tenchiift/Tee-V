package com.google.android.gms.common;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.PorterDuff;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.util.Log;
import android.view.View;
import android.widget.FrameLayout;
import com.google.android.gms.common.api.Scope;
import com.google.android.gms.common.internal.zaaa;
import m0.a;
import t7.g;
import t7.x;
import z7.c;

/* JADX INFO: loaded from: classes.dex */
public final class SignInButton extends FrameLayout implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f10651a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f10652b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public View f10653c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public View.OnClickListener f10654d;

    public final void a(int i10, int i11) {
        this.f10651a = i10;
        this.f10652b = i11;
        Context context = getContext();
        View view = this.f10653c;
        if (view != null) {
            removeView(view);
        }
        try {
            this.f10653c = x.c(context, this.f10651a, this.f10652b);
        } catch (c.a unused) {
            Log.w("SignInButton", "Sign in button not found, using placeholder instead");
            int i12 = this.f10651a;
            int i13 = this.f10652b;
            zaaa zaaaVar = new zaaa(context, null, R.attr.buttonStyle);
            Resources resources = context.getResources();
            zaaaVar.setTypeface(Typeface.DEFAULT_BOLD);
            zaaaVar.setTextSize(14.0f);
            int i14 = (int) ((resources.getDisplayMetrics().density * 48.0f) + 0.5f);
            zaaaVar.setMinHeight(i14);
            zaaaVar.setMinWidth(i14);
            int iA = zaaa.a(i13, studio.scillarium.ottnavigator.R.drawable.common_google_signin_btn_icon_dark, studio.scillarium.ottnavigator.R.drawable.common_google_signin_btn_icon_light, studio.scillarium.ottnavigator.R.drawable.common_google_signin_btn_icon_light);
            int iA2 = zaaa.a(i13, studio.scillarium.ottnavigator.R.drawable.common_google_signin_btn_text_dark, studio.scillarium.ottnavigator.R.drawable.common_google_signin_btn_text_light, studio.scillarium.ottnavigator.R.drawable.common_google_signin_btn_text_light);
            if (i12 == 0 || i12 == 1) {
                iA = iA2;
            } else if (i12 != 2) {
                StringBuilder sb2 = new StringBuilder(32);
                sb2.append("Unknown button size: ");
                sb2.append(i12);
                throw new IllegalStateException(sb2.toString());
            }
            Drawable drawableG = a.g(resources.getDrawable(iA));
            drawableG.setTintList(resources.getColorStateList(studio.scillarium.ottnavigator.R.color.common_google_signin_btn_tint));
            drawableG.setTintMode(PorterDuff.Mode.SRC_ATOP);
            zaaaVar.setBackgroundDrawable(drawableG);
            ColorStateList colorStateList = resources.getColorStateList(zaaa.a(i13, studio.scillarium.ottnavigator.R.color.common_google_signin_btn_text_dark, studio.scillarium.ottnavigator.R.color.common_google_signin_btn_text_light, studio.scillarium.ottnavigator.R.color.common_google_signin_btn_text_light));
            g.f(colorStateList);
            zaaaVar.setTextColor(colorStateList);
            if (i12 == 0) {
                zaaaVar.setText(resources.getString(studio.scillarium.ottnavigator.R.string.common_signin_button_text));
            } else if (i12 == 1) {
                zaaaVar.setText(resources.getString(studio.scillarium.ottnavigator.R.string.common_signin_button_text_long));
            } else {
                if (i12 != 2) {
                    StringBuilder sb3 = new StringBuilder(32);
                    sb3.append("Unknown button size: ");
                    sb3.append(i12);
                    throw new IllegalStateException(sb3.toString());
                }
                zaaaVar.setText((CharSequence) null);
            }
            zaaaVar.setTransformationMethod(null);
            if (x7.a.a(zaaaVar.getContext())) {
                zaaaVar.setGravity(19);
            }
            this.f10653c = zaaaVar;
        }
        addView(this.f10653c);
        this.f10653c.setEnabled(isEnabled());
        this.f10653c.setOnClickListener(this);
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        View.OnClickListener onClickListener = this.f10654d;
        if (onClickListener == null || view != this.f10653c) {
            return;
        }
        onClickListener.onClick(this);
    }

    public void setColorScheme(int i10) {
        a(this.f10651a, i10);
    }

    @Override // android.view.View
    public void setEnabled(boolean z10) {
        super.setEnabled(z10);
        this.f10653c.setEnabled(z10);
    }

    @Override // android.view.View
    public void setOnClickListener(View.OnClickListener onClickListener) {
        this.f10654d = onClickListener;
        View view = this.f10653c;
        if (view != null) {
            view.setOnClickListener(this);
        }
    }

    @Deprecated
    public void setScopes(Scope[] scopeArr) {
        a(this.f10651a, this.f10652b);
    }

    public void setSize(int i10) {
        a(i10, this.f10652b);
    }
}
