package com.google.android.material.checkbox;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.AnimatedStateListDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.util.Xml;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.autofill.AutofillManager;
import android.widget.CompoundButton;
import androidx.appcompat.widget.AppCompatCheckBox;
import androidx.appcompat.widget.q0;
import cc.f;
import d9.i;
import d9.m;
import e2.d;
import java.io.IOException;
import java.util.Iterator;
import java.util.LinkedHashSet;
import k0.h;
import org.xmlpull.v1.XmlPullParserException;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class MaterialCheckBox extends AppCompatCheckBox {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinkedHashSet<c> f11572e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final LinkedHashSet<b> f11573f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public ColorStateList f11574g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f11575h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f11576i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public CharSequence f11577k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Drawable f11578l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Drawable f11579m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f11580n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public ColorStateList f11581o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public ColorStateList f11582p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public PorterDuff.Mode f11583q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f11584r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int[] f11585s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f11586t;
    public CharSequence u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public CompoundButton.OnCheckedChangeListener f11587v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final d f11588w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final a f11589x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final int[] f11570y = {R.attr.state_indeterminate};

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final int[] f11571z = {R.attr.state_error};
    public static final int[][] A = {new int[]{android.R.attr.state_enabled, R.attr.state_error}, new int[]{android.R.attr.state_enabled, android.R.attr.state_checked}, new int[]{android.R.attr.state_enabled, -16842912}, new int[]{-16842910, android.R.attr.state_checked}, new int[]{-16842910, -16842912}};

    @SuppressLint({"DiscouragedApi"})
    public static final int B = Resources.getSystem().getIdentifier("btn_check_material_anim", "drawable", "android");

    public static class SavedState extends View.BaseSavedState {
        public static final Parcelable.Creator<SavedState> CREATOR = new a();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f11590a;

        public class a implements Parcelable.Creator<SavedState> {
            @Override // android.os.Parcelable.Creator
            public final SavedState createFromParcel(Parcel parcel) {
                SavedState savedState = new SavedState(parcel);
                savedState.f11590a = ((Integer) parcel.readValue(SavedState.class.getClassLoader())).intValue();
                return savedState;
            }

            @Override // android.os.Parcelable.Creator
            public final SavedState[] newArray(int i10) {
                return new SavedState[i10];
            }
        }

        public final String toString() {
            String str;
            StringBuilder sb2 = new StringBuilder("MaterialCheckBox.SavedState{");
            sb2.append(Integer.toHexString(System.identityHashCode(this)));
            sb2.append(" CheckedState=");
            int i10 = this.f11590a;
            if (i10 != 1) {
                str = i10 != 2 ? "unchecked" : "indeterminate";
            } else {
                str = "checked";
            }
            return a0.a.c(sb2, str, "}");
        }

        @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            super.writeToParcel(parcel, i10);
            parcel.writeValue(Integer.valueOf(this.f11590a));
        }
    }

    public class a extends e2.c {
        public a() {
        }

        @Override // e2.c
        public final void a(Drawable drawable) {
            ColorStateList colorStateList = MaterialCheckBox.this.f11581o;
            if (colorStateList != null) {
                drawable.setTintList(colorStateList);
            }
        }

        @Override // e2.c
        public final void b(Drawable drawable) {
            MaterialCheckBox materialCheckBox = MaterialCheckBox.this;
            ColorStateList colorStateList = materialCheckBox.f11581o;
            if (colorStateList != null) {
                drawable.setTint(colorStateList.getColorForState(materialCheckBox.f11585s, colorStateList.getDefaultColor()));
            }
        }
    }

    public interface b {
        void a();
    }

    public interface c {
        void a();
    }

    public MaterialCheckBox(Context context, AttributeSet attributeSet) throws Throwable {
        d dVar;
        int next;
        super(o9.a.a(context, attributeSet, R.attr.checkboxStyle, R.style.Widget_MaterialComponents_CompoundButton_CheckBox), attributeSet, R.attr.checkboxStyle);
        this.f11572e = new LinkedHashSet<>();
        this.f11573f = new LinkedHashSet<>();
        Context context2 = getContext();
        if (Build.VERSION.SDK_INT >= 24) {
            dVar = new d(context2, 0);
            Resources resources = context2.getResources();
            Resources.Theme theme = context2.getTheme();
            ThreadLocal<TypedValue> threadLocal = h.f26118a;
            Drawable drawable = resources.getDrawable(R.drawable.mtrl_checkbox_button_checked_unchecked, theme);
            dVar.f21969a = drawable;
            drawable.setCallback(dVar.f21958f);
            new d.c(dVar.f21969a.getConstantState());
        } else {
            int i10 = d.f21953g;
            try {
                XmlResourceParser xml = context2.getResources().getXml(R.drawable.mtrl_checkbox_button_checked_unchecked);
                AttributeSet attributeSetAsAttributeSet = Xml.asAttributeSet(xml);
                do {
                    next = xml.next();
                    if (next == 2) {
                        break;
                    }
                } while (next != 1);
                if (next != 2) {
                    throw new XmlPullParserException("No start tag found");
                }
                Resources resources2 = context2.getResources();
                Resources.Theme theme2 = context2.getTheme();
                d dVar2 = new d(context2, 0);
                dVar2.inflate(resources2, xml, attributeSetAsAttributeSet, theme2);
                dVar = dVar2;
            } catch (IOException e10) {
                Log.e("AnimatedVDCompat", "parser error", e10);
                dVar = null;
            } catch (XmlPullParserException e11) {
                Log.e("AnimatedVDCompat", "parser error", e11);
                dVar = null;
            }
        }
        this.f11588w = dVar;
        this.f11589x = new a();
        Context context3 = getContext();
        this.f11578l = w0.b.a(this);
        this.f11581o = getSuperButtonTintList();
        setSupportButtonTintList(null);
        i.a(context3, attributeSet, R.attr.checkboxStyle, R.style.Widget_MaterialComponents_CompoundButton_CheckBox);
        int[] iArr = n8.a.f28941r;
        i.b(context3, attributeSet, iArr, R.attr.checkboxStyle, R.style.Widget_MaterialComponents_CompoundButton_CheckBox, new int[0]);
        TypedArray typedArrayObtainStyledAttributes = context3.obtainStyledAttributes(attributeSet, iArr, R.attr.checkboxStyle, R.style.Widget_MaterialComponents_CompoundButton_CheckBox);
        q0 q0Var = new q0(context3, typedArrayObtainStyledAttributes);
        this.f11579m = q0Var.b(2);
        if (this.f11578l != null && i9.b.b(context3, false, R.attr.isMaterial3Theme)) {
            int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, 0);
            int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(1, 0);
            if (resourceId == B && resourceId2 == 0) {
                super.setButtonDrawable((Drawable) null);
                this.f11578l = f.d(R.drawable.mtrl_checkbox_button, context3);
                this.f11580n = true;
                if (this.f11579m == null) {
                    this.f11579m = f.d(R.drawable.mtrl_checkbox_button_icon, context3);
                }
            }
        }
        this.f11582p = i9.c.b(context3, q0Var, 3);
        this.f11583q = m.b(typedArrayObtainStyledAttributes.getInt(4, -1), PorterDuff.Mode.SRC_IN);
        this.f11575h = typedArrayObtainStyledAttributes.getBoolean(10, false);
        this.f11576i = typedArrayObtainStyledAttributes.getBoolean(6, true);
        this.j = typedArrayObtainStyledAttributes.getBoolean(9, false);
        this.f11577k = typedArrayObtainStyledAttributes.getText(8);
        if (typedArrayObtainStyledAttributes.hasValue(7)) {
            setCheckedState(typedArrayObtainStyledAttributes.getInt(7, 0));
        }
        q0Var.f();
        b();
    }

    private String getButtonStateDescription() {
        int i10 = this.f11584r;
        if (i10 == 1) {
            return getResources().getString(R.string.mtrl_checkbox_state_description_checked);
        }
        return i10 == 0 ? getResources().getString(R.string.mtrl_checkbox_state_description_unchecked) : getResources().getString(R.string.mtrl_checkbox_state_description_indeterminate);
    }

    private ColorStateList getMaterialThemeColorsTintList() {
        if (this.f11574g == null) {
            int iD = ah.a.d(R.attr.colorControlActivated, this);
            int iD2 = ah.a.d(R.attr.colorError, this);
            int iD3 = ah.a.d(R.attr.colorSurface, this);
            int iD4 = ah.a.d(R.attr.colorOnSurface, this);
            this.f11574g = new ColorStateList(A, new int[]{ah.a.g(iD3, 1.0f, iD2), ah.a.g(iD3, 1.0f, iD), ah.a.g(iD3, 0.54f, iD4), ah.a.g(iD3, 0.38f, iD4), ah.a.g(iD3, 0.38f, iD4)});
        }
        return this.f11574g;
    }

    private ColorStateList getSuperButtonTintList() {
        ColorStateList colorStateList = this.f11581o;
        if (colorStateList != null) {
            return colorStateList;
        }
        return super.getButtonTintList() != null ? super.getButtonTintList() : getSupportButtonTintList();
    }

    public final void b() {
        ColorStateList colorStateList;
        ColorStateList colorStateList2;
        Drawable drawable = this.f11578l;
        ColorStateList colorStateList3 = this.f11581o;
        PorterDuff.Mode buttonTintMode = getButtonTintMode();
        int i10 = Build.VERSION.SDK_INT;
        this.f11578l = a9.c.b(drawable, colorStateList3, buttonTintMode, i10 < 23);
        this.f11579m = a9.c.b(this.f11579m, this.f11582p, this.f11583q, i10 < 23);
        if (this.f11580n) {
            d dVar = this.f11588w;
            if (dVar != null) {
                a aVar = this.f11589x;
                dVar.b(aVar);
                dVar.a(aVar);
            }
            if (i10 >= 24) {
                Drawable drawable2 = this.f11578l;
                if ((drawable2 instanceof AnimatedStateListDrawable) && dVar != null) {
                    ((AnimatedStateListDrawable) drawable2).addTransition(R.id.checked, R.id.unchecked, dVar, false);
                    ((AnimatedStateListDrawable) this.f11578l).addTransition(R.id.indeterminate, R.id.unchecked, dVar, false);
                }
            }
        }
        Drawable drawable3 = this.f11578l;
        if (drawable3 != null && (colorStateList2 = this.f11581o) != null) {
            drawable3.setTintList(colorStateList2);
        }
        Drawable drawable4 = this.f11579m;
        if (drawable4 != null && (colorStateList = this.f11582p) != null) {
            drawable4.setTintList(colorStateList);
        }
        super.setButtonDrawable(a9.c.a(this.f11578l, this.f11579m, -1, -1));
        refreshDrawableState();
    }

    @Override // android.widget.CompoundButton
    public Drawable getButtonDrawable() {
        return this.f11578l;
    }

    public Drawable getButtonIconDrawable() {
        return this.f11579m;
    }

    public ColorStateList getButtonIconTintList() {
        return this.f11582p;
    }

    public PorterDuff.Mode getButtonIconTintMode() {
        return this.f11583q;
    }

    @Override // android.widget.CompoundButton
    public ColorStateList getButtonTintList() {
        return this.f11581o;
    }

    public int getCheckedState() {
        return this.f11584r;
    }

    public CharSequence getErrorAccessibilityLabel() {
        return this.f11577k;
    }

    @Override // android.widget.CompoundButton, android.widget.Checkable
    public final boolean isChecked() {
        return this.f11584r == 1;
    }

    @Override // android.widget.TextView, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.f11575h && this.f11581o == null && this.f11582p == null) {
            setUseMaterialThemeColors(true);
        }
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final int[] onCreateDrawableState(int i10) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i10 + 2);
        if (getCheckedState() == 2) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, f11570y);
        }
        if (this.j) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, f11571z);
        }
        this.f11585s = a9.c.c(iArrOnCreateDrawableState);
        return iArrOnCreateDrawableState;
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final void onDraw(Canvas canvas) {
        Drawable drawableA;
        if (!this.f11576i || !TextUtils.isEmpty(getText()) || (drawableA = w0.b.a(this)) == null) {
            super.onDraw(canvas);
            return;
        }
        int width = ((getWidth() - drawableA.getIntrinsicWidth()) / 2) * (getLayoutDirection() == 1 ? -1 : 1);
        int iSave = canvas.save();
        canvas.translate(width, 0.0f);
        super.onDraw(canvas);
        canvas.restoreToCount(iSave);
        if (getBackground() != null) {
            Rect bounds = drawableA.getBounds();
            getBackground().setHotspotBounds(bounds.left + width, bounds.top, bounds.right + width, bounds.bottom);
        }
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        if (accessibilityNodeInfo != null && this.j) {
            accessibilityNodeInfo.setText(((Object) accessibilityNodeInfo.getText()) + ", " + ((Object) this.f11577k));
        }
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof SavedState)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        SavedState savedState = (SavedState) parcelable;
        super.onRestoreInstanceState(savedState.getSuperState());
        setCheckedState(savedState.f11590a);
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final Parcelable onSaveInstanceState() {
        SavedState savedState = new SavedState(super.onSaveInstanceState());
        savedState.f11590a = getCheckedState();
        return savedState;
    }

    @Override // androidx.appcompat.widget.AppCompatCheckBox, android.widget.CompoundButton
    public void setButtonDrawable(int i10) {
        setButtonDrawable(f.d(i10, getContext()));
    }

    @Override // androidx.appcompat.widget.AppCompatCheckBox, android.widget.CompoundButton
    public void setButtonDrawable(Drawable drawable) {
        this.f11578l = drawable;
        this.f11580n = false;
        b();
    }

    public void setButtonIconDrawable(Drawable drawable) {
        this.f11579m = drawable;
        b();
    }

    public void setButtonIconDrawableResource(int i10) {
        setButtonIconDrawable(f.d(i10, getContext()));
    }

    public void setButtonIconTintList(ColorStateList colorStateList) {
        if (this.f11582p == colorStateList) {
            return;
        }
        this.f11582p = colorStateList;
        b();
    }

    public void setButtonIconTintMode(PorterDuff.Mode mode) {
        if (this.f11583q == mode) {
            return;
        }
        this.f11583q = mode;
        b();
    }

    @Override // android.widget.CompoundButton
    public void setButtonTintList(ColorStateList colorStateList) {
        if (this.f11581o == colorStateList) {
            return;
        }
        this.f11581o = colorStateList;
        b();
    }

    @Override // android.widget.CompoundButton
    public void setButtonTintMode(PorterDuff.Mode mode) {
        setSupportButtonTintMode(mode);
        b();
    }

    public void setCenterIfNoTextEnabled(boolean z10) {
        this.f11576i = z10;
    }

    @Override // android.widget.CompoundButton, android.widget.Checkable
    public void setChecked(boolean z10) {
        setCheckedState(z10 ? 1 : 0);
    }

    public void setCheckedState(int i10) {
        AutofillManager autofillManager;
        CompoundButton.OnCheckedChangeListener onCheckedChangeListener;
        if (this.f11584r != i10) {
            this.f11584r = i10;
            super.setChecked(i10 == 1);
            refreshDrawableState();
            if (Build.VERSION.SDK_INT >= 30 && this.u == null) {
                super.setStateDescription(getButtonStateDescription());
            }
            if (this.f11586t) {
                return;
            }
            this.f11586t = true;
            LinkedHashSet<b> linkedHashSet = this.f11573f;
            if (linkedHashSet != null) {
                Iterator<b> it = linkedHashSet.iterator();
                while (it.hasNext()) {
                    it.next().a();
                }
            }
            if (this.f11584r != 2 && (onCheckedChangeListener = this.f11587v) != null) {
                onCheckedChangeListener.onCheckedChanged(this, isChecked());
            }
            if (Build.VERSION.SDK_INT >= 26 && (autofillManager = (AutofillManager) getContext().getSystemService(AutofillManager.class)) != null) {
                autofillManager.notifyValueChanged(this);
            }
            this.f11586t = false;
        }
    }

    public void setErrorAccessibilityLabel(CharSequence charSequence) {
        this.f11577k = charSequence;
    }

    public void setErrorAccessibilityLabelResource(int i10) {
        setErrorAccessibilityLabel(i10 != 0 ? getResources().getText(i10) : null);
    }

    public void setErrorShown(boolean z10) {
        if (this.j == z10) {
            return;
        }
        this.j = z10;
        refreshDrawableState();
        Iterator<c> it = this.f11572e.iterator();
        while (it.hasNext()) {
            it.next().a();
        }
    }

    @Override // android.widget.CompoundButton
    public void setOnCheckedChangeListener(CompoundButton.OnCheckedChangeListener onCheckedChangeListener) {
        this.f11587v = onCheckedChangeListener;
    }

    @Override // android.widget.CompoundButton, android.view.View
    public void setStateDescription(CharSequence charSequence) {
        this.u = charSequence;
        if (charSequence != null) {
            super.setStateDescription(charSequence);
        } else {
            if (Build.VERSION.SDK_INT < 30 || charSequence != null) {
                return;
            }
            super.setStateDescription(getButtonStateDescription());
        }
    }

    public void setUseMaterialThemeColors(boolean z10) {
        this.f11575h = z10;
        if (z10) {
            setButtonTintList(getMaterialThemeColorsTintList());
        } else {
            setButtonTintList(null);
        }
    }

    @Override // android.widget.CompoundButton, android.widget.Checkable
    public final void toggle() {
        setChecked(!isChecked());
    }
}
