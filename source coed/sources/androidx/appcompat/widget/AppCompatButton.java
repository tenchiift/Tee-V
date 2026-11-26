package androidx.appcompat.widget;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.text.InputFilter;
import android.util.AttributeSet;
import android.view.ActionMode;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Button;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class AppCompatButton extends Button implements w0.i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c f1784a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final s f1785b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public h f1786c;

    public AppCompatButton(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, R.attr.buttonStyle);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AppCompatButton(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        n0.a(context);
        l0.a(getContext(), this);
        c cVar = new c(this);
        this.f1784a = cVar;
        cVar.d(attributeSet, i10);
        s sVar = new s(this);
        this.f1785b = sVar;
        sVar.f(attributeSet, i10);
        sVar.b();
        getEmojiTextViewHelper().b(attributeSet, i10);
    }

    private h getEmojiTextViewHelper() {
        if (this.f1786c == null) {
            this.f1786c = new h(this);
        }
        return this.f1786c;
    }

    @Override // android.widget.TextView, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        c cVar = this.f1784a;
        if (cVar != null) {
            cVar.a();
        }
        s sVar = this.f1785b;
        if (sVar != null) {
            sVar.b();
        }
    }

    @Override // android.widget.TextView
    public int getAutoSizeMaxTextSize() {
        if (c1.f2001c) {
            return super.getAutoSizeMaxTextSize();
        }
        s sVar = this.f1785b;
        if (sVar != null) {
            return Math.round(sVar.f2128i.f2148e);
        }
        return -1;
    }

    @Override // android.widget.TextView
    public int getAutoSizeMinTextSize() {
        if (c1.f2001c) {
            return super.getAutoSizeMinTextSize();
        }
        s sVar = this.f1785b;
        if (sVar != null) {
            return Math.round(sVar.f2128i.f2147d);
        }
        return -1;
    }

    @Override // android.widget.TextView
    public int getAutoSizeStepGranularity() {
        if (c1.f2001c) {
            return super.getAutoSizeStepGranularity();
        }
        s sVar = this.f1785b;
        if (sVar != null) {
            return Math.round(sVar.f2128i.f2146c);
        }
        return -1;
    }

    @Override // android.widget.TextView
    public int[] getAutoSizeTextAvailableSizes() {
        if (c1.f2001c) {
            return super.getAutoSizeTextAvailableSizes();
        }
        s sVar = this.f1785b;
        return sVar != null ? sVar.f2128i.f2149f : new int[0];
    }

    @Override // android.widget.TextView
    @SuppressLint({"WrongConstant"})
    public int getAutoSizeTextType() {
        if (c1.f2001c) {
            return super.getAutoSizeTextType() == 1 ? 1 : 0;
        }
        s sVar = this.f1785b;
        if (sVar != null) {
            return sVar.f2128i.f2144a;
        }
        return 0;
    }

    @Override // android.widget.TextView
    public ActionMode.Callback getCustomSelectionActionModeCallback() {
        return w0.f.g(super.getCustomSelectionActionModeCallback());
    }

    public ColorStateList getSupportBackgroundTintList() {
        c cVar = this.f1784a;
        if (cVar != null) {
            return cVar.b();
        }
        return null;
    }

    public PorterDuff.Mode getSupportBackgroundTintMode() {
        c cVar = this.f1784a;
        if (cVar != null) {
            return cVar.c();
        }
        return null;
    }

    public ColorStateList getSupportCompoundDrawablesTintList() {
        return this.f1785b.d();
    }

    public PorterDuff.Mode getSupportCompoundDrawablesTintMode() {
        return this.f1785b.e();
    }

    @Override // android.view.View
    public void onInitializeAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        accessibilityEvent.setClassName(Button.class.getName());
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName(Button.class.getName());
    }

    @Override // android.widget.TextView, android.view.View
    public void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        super.onLayout(z10, i10, i11, i12, i13);
        s sVar = this.f1785b;
        if (sVar == null || c1.f2001c) {
            return;
        }
        sVar.f2128i.a();
    }

    @Override // android.widget.TextView
    public void onTextChanged(CharSequence charSequence, int i10, int i11, int i12) {
        super.onTextChanged(charSequence, i10, i11, i12);
        s sVar = this.f1785b;
        if (sVar != null) {
            u uVar = sVar.f2128i;
            if (c1.f2001c || !uVar.f()) {
                return;
            }
            uVar.a();
        }
    }

    @Override // android.widget.TextView
    public void setAllCaps(boolean z10) {
        super.setAllCaps(z10);
        getEmojiTextViewHelper().c(z10);
    }

    @Override // android.widget.TextView
    public final void setAutoSizeTextTypeUniformWithConfiguration(int i10, int i11, int i12, int i13) throws IllegalArgumentException {
        if (c1.f2001c) {
            super.setAutoSizeTextTypeUniformWithConfiguration(i10, i11, i12, i13);
            return;
        }
        s sVar = this.f1785b;
        if (sVar != null) {
            sVar.i(i10, i11, i12, i13);
        }
    }

    @Override // android.widget.TextView
    public final void setAutoSizeTextTypeUniformWithPresetSizes(int[] iArr, int i10) throws IllegalArgumentException {
        if (c1.f2001c) {
            super.setAutoSizeTextTypeUniformWithPresetSizes(iArr, i10);
            return;
        }
        s sVar = this.f1785b;
        if (sVar != null) {
            sVar.j(iArr, i10);
        }
    }

    @Override // android.widget.TextView
    public void setAutoSizeTextTypeWithDefaults(int i10) {
        if (c1.f2001c) {
            super.setAutoSizeTextTypeWithDefaults(i10);
            return;
        }
        s sVar = this.f1785b;
        if (sVar != null) {
            sVar.k(i10);
        }
    }

    @Override // android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        c cVar = this.f1784a;
        if (cVar != null) {
            cVar.e();
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i10) {
        super.setBackgroundResource(i10);
        c cVar = this.f1784a;
        if (cVar != null) {
            cVar.f(i10);
        }
    }

    @Override // android.widget.TextView
    public void setCustomSelectionActionModeCallback(ActionMode.Callback callback) {
        super.setCustomSelectionActionModeCallback(w0.f.h(callback, this));
    }

    public void setEmojiCompatEnabled(boolean z10) {
        getEmojiTextViewHelper().d(z10);
    }

    @Override // android.widget.TextView
    public void setFilters(InputFilter[] inputFilterArr) {
        super.setFilters(getEmojiTextViewHelper().a(inputFilterArr));
    }

    public void setSupportAllCaps(boolean z10) {
        s sVar = this.f1785b;
        if (sVar != null) {
            sVar.f2120a.setAllCaps(z10);
        }
    }

    public void setSupportBackgroundTintList(ColorStateList colorStateList) {
        c cVar = this.f1784a;
        if (cVar != null) {
            cVar.h(colorStateList);
        }
    }

    public void setSupportBackgroundTintMode(PorterDuff.Mode mode) {
        c cVar = this.f1784a;
        if (cVar != null) {
            cVar.i(mode);
        }
    }

    @Override // w0.i
    public void setSupportCompoundDrawablesTintList(ColorStateList colorStateList) {
        s sVar = this.f1785b;
        sVar.l(colorStateList);
        sVar.b();
    }

    @Override // w0.i
    public void setSupportCompoundDrawablesTintMode(PorterDuff.Mode mode) {
        s sVar = this.f1785b;
        sVar.m(mode);
        sVar.b();
    }

    @Override // android.widget.TextView
    public final void setTextAppearance(Context context, int i10) {
        super.setTextAppearance(context, i10);
        s sVar = this.f1785b;
        if (sVar != null) {
            sVar.g(i10, context);
        }
    }

    @Override // android.widget.TextView
    public final void setTextSize(int i10, float f10) {
        boolean z10 = c1.f2001c;
        if (z10) {
            super.setTextSize(i10, f10);
            return;
        }
        s sVar = this.f1785b;
        if (sVar != null) {
            u uVar = sVar.f2128i;
            if (z10 || uVar.f()) {
                return;
            }
            uVar.g(i10, f10);
        }
    }
}
