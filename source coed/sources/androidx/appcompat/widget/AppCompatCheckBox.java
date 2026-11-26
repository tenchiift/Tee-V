package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.text.InputFilter;
import android.util.AttributeSet;
import android.widget.CheckBox;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class AppCompatCheckBox extends CheckBox implements w0.h, w0.i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e f1787a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c f1788b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final s f1789c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public h f1790d;

    public AppCompatCheckBox(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, R.attr.checkboxStyle);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AppCompatCheckBox(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        n0.a(context);
        l0.a(getContext(), this);
        e eVar = new e(this);
        this.f1787a = eVar;
        eVar.b(attributeSet, i10);
        c cVar = new c(this);
        this.f1788b = cVar;
        cVar.d(attributeSet, i10);
        s sVar = new s(this);
        this.f1789c = sVar;
        sVar.f(attributeSet, i10);
        getEmojiTextViewHelper().b(attributeSet, i10);
    }

    private h getEmojiTextViewHelper() {
        if (this.f1790d == null) {
            this.f1790d = new h(this);
        }
        return this.f1790d;
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public void drawableStateChanged() {
        super.drawableStateChanged();
        c cVar = this.f1788b;
        if (cVar != null) {
            cVar.a();
        }
        s sVar = this.f1789c;
        if (sVar != null) {
            sVar.b();
        }
    }

    public ColorStateList getSupportBackgroundTintList() {
        c cVar = this.f1788b;
        if (cVar != null) {
            return cVar.b();
        }
        return null;
    }

    public PorterDuff.Mode getSupportBackgroundTintMode() {
        c cVar = this.f1788b;
        if (cVar != null) {
            return cVar.c();
        }
        return null;
    }

    @Override // w0.h
    public ColorStateList getSupportButtonTintList() {
        e eVar = this.f1787a;
        if (eVar != null) {
            return eVar.f2020b;
        }
        return null;
    }

    public PorterDuff.Mode getSupportButtonTintMode() {
        e eVar = this.f1787a;
        if (eVar != null) {
            return eVar.f2021c;
        }
        return null;
    }

    public ColorStateList getSupportCompoundDrawablesTintList() {
        return this.f1789c.d();
    }

    public PorterDuff.Mode getSupportCompoundDrawablesTintMode() {
        return this.f1789c.e();
    }

    @Override // android.widget.TextView
    public void setAllCaps(boolean z10) {
        super.setAllCaps(z10);
        getEmojiTextViewHelper().c(z10);
    }

    @Override // android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        c cVar = this.f1788b;
        if (cVar != null) {
            cVar.e();
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i10) {
        super.setBackgroundResource(i10);
        c cVar = this.f1788b;
        if (cVar != null) {
            cVar.f(i10);
        }
    }

    @Override // android.widget.CompoundButton
    public void setButtonDrawable(int i10) {
        setButtonDrawable(cc.f.d(i10, getContext()));
    }

    @Override // android.widget.CompoundButton
    public void setButtonDrawable(Drawable drawable) {
        super.setButtonDrawable(drawable);
        e eVar = this.f1787a;
        if (eVar != null) {
            if (eVar.f2024f) {
                eVar.f2024f = false;
            } else {
                eVar.f2024f = true;
                eVar.a();
            }
        }
    }

    @Override // android.widget.TextView
    public void setCompoundDrawables(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4) {
        super.setCompoundDrawables(drawable, drawable2, drawable3, drawable4);
        s sVar = this.f1789c;
        if (sVar != null) {
            sVar.b();
        }
    }

    @Override // android.widget.TextView
    public void setCompoundDrawablesRelative(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4) {
        super.setCompoundDrawablesRelative(drawable, drawable2, drawable3, drawable4);
        s sVar = this.f1789c;
        if (sVar != null) {
            sVar.b();
        }
    }

    public void setEmojiCompatEnabled(boolean z10) {
        getEmojiTextViewHelper().d(z10);
    }

    @Override // android.widget.TextView
    public void setFilters(InputFilter[] inputFilterArr) {
        super.setFilters(getEmojiTextViewHelper().a(inputFilterArr));
    }

    public void setSupportBackgroundTintList(ColorStateList colorStateList) {
        c cVar = this.f1788b;
        if (cVar != null) {
            cVar.h(colorStateList);
        }
    }

    public void setSupportBackgroundTintMode(PorterDuff.Mode mode) {
        c cVar = this.f1788b;
        if (cVar != null) {
            cVar.i(mode);
        }
    }

    @Override // w0.h
    public void setSupportButtonTintList(ColorStateList colorStateList) {
        e eVar = this.f1787a;
        if (eVar != null) {
            eVar.f2020b = colorStateList;
            eVar.f2022d = true;
            eVar.a();
        }
    }

    @Override // w0.h
    public void setSupportButtonTintMode(PorterDuff.Mode mode) {
        e eVar = this.f1787a;
        if (eVar != null) {
            eVar.f2021c = mode;
            eVar.f2023e = true;
            eVar.a();
        }
    }

    @Override // w0.i
    public void setSupportCompoundDrawablesTintList(ColorStateList colorStateList) {
        s sVar = this.f1789c;
        sVar.l(colorStateList);
        sVar.b();
    }

    @Override // w0.i
    public void setSupportCompoundDrawablesTintMode(PorterDuff.Mode mode) {
        s sVar = this.f1789c;
        sVar.m(mode);
        sVar.b();
    }
}
