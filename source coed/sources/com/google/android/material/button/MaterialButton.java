package com.google.android.material.button;

import android.R;
import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.Layout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.util.StateSet;
import android.util.TypedValue;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Button;
import android.widget.Checkable;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import androidx.appcompat.widget.AppCompatButton;
import androidx.customview.view.AbsSavedState;
import c5.o1;
import c5.t;
import d1.e;
import d1.f;
import d9.i;
import d9.m;
import java.util.Iterator;
import java.util.LinkedHashSet;
import l9.h;
import l9.k;
import l9.o;
import l9.q;
import l9.r;

/* JADX INFO: loaded from: classes.dex */
public class MaterialButton extends AppCompatButton implements Checkable, o {
    public static final int[] F = {R.attr.state_checkable};
    public static final int[] G = {R.attr.state_checked};
    public static final a H = new a();
    public r A;
    public int B;
    public float C;
    public float D;
    public e E;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final t8.b f11480d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinkedHashSet<b> f11481e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public c f11482f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public PorterDuff.Mode f11483g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ColorStateList f11484h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Drawable f11485i;
    public String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f11486k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f11487l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f11488m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f11489n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f11490o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f11491p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f11492q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f11493r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public float f11494s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f11495t;
    public int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public LinearLayout.LayoutParams f11496v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public boolean f11497w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f11498x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f11499y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f11500z;

    public static class SavedState extends AbsSavedState {
        public static final Parcelable.Creator<SavedState> CREATOR = new a();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f11501c;

        public class a implements Parcelable.ClassLoaderCreator<SavedState> {
            @Override // android.os.Parcelable.Creator
            public final Object createFromParcel(Parcel parcel) {
                return new SavedState(parcel, null);
            }

            @Override // android.os.Parcelable.ClassLoaderCreator
            public final SavedState createFromParcel(Parcel parcel, ClassLoader classLoader) {
                return new SavedState(parcel, classLoader);
            }

            @Override // android.os.Parcelable.Creator
            public final Object[] newArray(int i10) {
                return new SavedState[i10];
            }
        }

        public SavedState(Parcel parcel, ClassLoader classLoader) {
            super(parcel, classLoader);
            if (classLoader == null) {
                getClass().getClassLoader();
            }
            this.f11501c = parcel.readInt() == 1;
        }

        @Override // androidx.customview.view.AbsSavedState, android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            super.writeToParcel(parcel, i10);
            parcel.writeInt(this.f11501c ? 1 : 0);
        }
    }

    public class a extends k7.c {
        @Override // k7.c
        public final float l(o oVar) {
            return ((MaterialButton) oVar).getDisplayedWidthIncrease();
        }

        @Override // k7.c
        public final void r(o oVar, float f10) {
            ((MaterialButton) oVar).setDisplayedWidthIncrease(f10);
        }
    }

    public interface b {
        void a(MaterialButton materialButton, boolean z10);
    }

    public interface c {
    }

    public MaterialButton(Context context, AttributeSet attributeSet) {
        super(o9.a.b(context, attributeSet, studio.scillarium.ottnavigator.R.attr.materialButtonStyle, studio.scillarium.ottnavigator.R.style.Widget_MaterialComponents_Button, new int[]{studio.scillarium.ottnavigator.R.attr.materialSizeOverlay}), attributeSet, studio.scillarium.ottnavigator.R.attr.materialButtonStyle);
        this.f11481e = new LinkedHashSet<>();
        this.f11490o = false;
        this.f11491p = false;
        this.f11493r = -1;
        this.f11494s = -1.0f;
        this.f11495t = -1;
        this.u = -1;
        this.f11500z = -1;
        Context context2 = getContext();
        TypedArray typedArrayD = i.d(context2, attributeSet, n8.a.f28936m, studio.scillarium.ottnavigator.R.attr.materialButtonStyle, studio.scillarium.ottnavigator.R.style.Widget_MaterialComponents_Button, new int[0]);
        this.f11489n = typedArrayD.getDimensionPixelSize(13, 0);
        int i10 = typedArrayD.getInt(16, -1);
        PorterDuff.Mode mode = PorterDuff.Mode.SRC_IN;
        this.f11483g = m.b(i10, mode);
        this.f11484h = i9.c.a(getContext(), typedArrayD, 15);
        this.f11485i = i9.c.d(getContext(), typedArrayD, 11);
        this.f11492q = typedArrayD.getInteger(12, 1);
        this.f11486k = typedArrayD.getDimensionPixelSize(14, 0);
        q qVarB = q.b(context2, typedArrayD, 19);
        k kVarC = qVarB != null ? qVarB.c() : k.c(context2, attributeSet, studio.scillarium.ottnavigator.R.attr.materialButtonStyle, studio.scillarium.ottnavigator.R.style.Widget_MaterialComponents_Button).a();
        boolean z10 = typedArrayD.getBoolean(17, false);
        t8.b bVar = new t8.b(this, kVarC);
        this.f11480d = bVar;
        bVar.f34395f = typedArrayD.getDimensionPixelOffset(2, 0);
        bVar.f34396g = typedArrayD.getDimensionPixelOffset(3, 0);
        bVar.f34397h = typedArrayD.getDimensionPixelOffset(4, 0);
        bVar.f34398i = typedArrayD.getDimensionPixelOffset(5, 0);
        if (typedArrayD.hasValue(9)) {
            int dimensionPixelSize = typedArrayD.getDimensionPixelSize(9, -1);
            bVar.j = dimensionPixelSize;
            float f10 = dimensionPixelSize;
            k.a aVarG = bVar.f34391b.g();
            aVarG.f27588e = new l9.a(f10);
            aVarG.f27589f = new l9.a(f10);
            aVarG.f27590g = new l9.a(f10);
            aVarG.f27591h = new l9.a(f10);
            bVar.f34391b = aVarG.a();
            bVar.f34392c = null;
            bVar.d();
            bVar.f34407s = true;
        }
        bVar.f34399k = typedArrayD.getDimensionPixelSize(22, 0);
        bVar.f34400l = m.b(typedArrayD.getInt(8, -1), mode);
        bVar.f34401m = i9.c.a(getContext(), typedArrayD, 7);
        bVar.f34402n = i9.c.a(getContext(), typedArrayD, 21);
        bVar.f34403o = i9.c.a(getContext(), typedArrayD, 18);
        bVar.f34408t = typedArrayD.getBoolean(6, false);
        bVar.f34410w = typedArrayD.getDimensionPixelSize(10, 0);
        bVar.u = typedArrayD.getBoolean(23, true);
        int paddingStart = getPaddingStart();
        int paddingTop = getPaddingTop();
        int paddingEnd = getPaddingEnd();
        int paddingBottom = getPaddingBottom();
        if (typedArrayD.hasValue(0)) {
            bVar.f34406r = true;
            setSupportBackgroundTintList(bVar.f34401m);
            setSupportBackgroundTintMode(bVar.f34400l);
        } else {
            bVar.c();
        }
        setPaddingRelative(paddingStart + bVar.f34395f, paddingTop + bVar.f34397h, paddingEnd + bVar.f34396g, paddingBottom + bVar.f34398i);
        setCheckedInternal(typedArrayD.getBoolean(1, false));
        if (qVarB != null) {
            bVar.f34393d = d();
            if (bVar.f34392c != null) {
                bVar.d();
            }
            bVar.f34392c = qVarB;
            bVar.d();
        }
        setOpticalCenterEnabled(z10);
        typedArrayD.recycle();
        setCompoundDrawablePadding(this.f11489n);
        h(this.f11485i != null);
    }

    public static /* synthetic */ void a(MaterialButton materialButton) {
        materialButton.f11498x = materialButton.getOpticalCenterShift();
        materialButton.j();
        materialButton.invalidate();
    }

    private Layout.Alignment getActualTextAlignment() {
        int textAlignment = getTextAlignment();
        if (textAlignment == 1) {
            return getGravityTextAlignment();
        }
        if (textAlignment == 6 || textAlignment == 3) {
            return Layout.Alignment.ALIGN_OPPOSITE;
        }
        return textAlignment != 4 ? Layout.Alignment.ALIGN_NORMAL : Layout.Alignment.ALIGN_CENTER;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public float getDisplayedWidthIncrease() {
        return this.C;
    }

    private Layout.Alignment getGravityTextAlignment() {
        int gravity = getGravity() & 8388615;
        if (gravity != 1) {
            return (gravity == 5 || gravity == 8388613) ? Layout.Alignment.ALIGN_OPPOSITE : Layout.Alignment.ALIGN_NORMAL;
        }
        return Layout.Alignment.ALIGN_CENTER;
    }

    private int getOpticalCenterShift() {
        h hVarA;
        if (this.f11497w && this.f11499y && (hVarA = this.f11480d.a(false)) != null) {
            return (int) (hVarA.i() * 0.11f);
        }
        return 0;
    }

    private int getTextHeight() {
        if (getLineCount() > 1) {
            return getLayout().getHeight();
        }
        TextPaint paint = getPaint();
        String string = getText().toString();
        if (getTransformationMethod() != null) {
            string = getTransformationMethod().getTransformation(string, this).toString();
        }
        Rect rect = new Rect();
        paint.getTextBounds(string, 0, string.length(), rect);
        return Math.min(rect.height(), getLayout().getHeight());
    }

    private int getTextLayoutWidth() {
        int lineCount = getLineCount();
        float fMax = 0.0f;
        for (int i10 = 0; i10 < lineCount; i10++) {
            fMax = Math.max(fMax, getLayout().getLineWidth(i10));
        }
        return (int) Math.ceil(fMax);
    }

    private void setCheckedInternal(boolean z10) {
        t8.b bVar = this.f11480d;
        if (bVar == null || !bVar.f34408t || this.f11490o == z10) {
            return;
        }
        this.f11490o = z10;
        refreshDrawableState();
        if (getParent() instanceof MaterialButtonToggleGroup) {
            MaterialButtonToggleGroup materialButtonToggleGroup = (MaterialButtonToggleGroup) getParent();
            boolean z11 = this.f11490o;
            if (!materialButtonToggleGroup.f11515m) {
                materialButtonToggleGroup.f(getId(), z11);
            }
        }
        if (this.f11491p) {
            return;
        }
        this.f11491p = true;
        Iterator<b> it = this.f11481e.iterator();
        while (it.hasNext()) {
            it.next().a(this, this.f11490o);
        }
        this.f11491p = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setDisplayedWidthIncrease(float f10) {
        MaterialButton materialButton;
        MaterialButton materialButton2;
        if (this.C != f10) {
            this.C = f10;
            j();
            invalidate();
            if (getParent() instanceof MaterialButtonGroup) {
                MaterialButtonGroup materialButtonGroup = (MaterialButtonGroup) getParent();
                int i10 = (int) this.C;
                int iIndexOfChild = materialButtonGroup.indexOfChild(this);
                if (iIndexOfChild < 0) {
                    return;
                }
                int i11 = iIndexOfChild - 1;
                while (true) {
                    materialButton = null;
                    if (i11 < 0) {
                        materialButton2 = null;
                        break;
                    } else {
                        if (materialButtonGroup.c(i11)) {
                            materialButton2 = (MaterialButton) materialButtonGroup.getChildAt(i11);
                            break;
                        }
                        i11--;
                    }
                }
                int childCount = materialButtonGroup.getChildCount();
                while (true) {
                    iIndexOfChild++;
                    if (iIndexOfChild >= childCount) {
                        break;
                    } else if (materialButtonGroup.c(iIndexOfChild)) {
                        materialButton = (MaterialButton) materialButtonGroup.getChildAt(iIndexOfChild);
                        break;
                    }
                }
                if (materialButton2 == null && materialButton == null) {
                    return;
                }
                if (materialButton2 == null) {
                    materialButton.setDisplayedWidthDecrease(i10);
                }
                if (materialButton == null) {
                    materialButton2.setDisplayedWidthDecrease(i10);
                }
                if (materialButton2 == null || materialButton == null) {
                    return;
                }
                materialButton2.setDisplayedWidthDecrease(i10 / 2);
                materialButton.setDisplayedWidthDecrease((i10 + 1) / 2);
            }
        }
    }

    public final f d() {
        Context context = getContext();
        TypedValue typedValueA = i9.b.a(studio.scillarium.ottnavigator.R.attr.motionSpringFastSpatial, context);
        int[] iArr = n8.a.f28944v;
        TypedArray typedArrayObtainStyledAttributes = typedValueA == null ? context.obtainStyledAttributes(null, iArr, 0, studio.scillarium.ottnavigator.R.style.Motion_Material3_Spring_Standard_Fast_Spatial) : context.obtainStyledAttributes(typedValueA.resourceId, iArr);
        f fVar = new f();
        try {
            float f10 = typedArrayObtainStyledAttributes.getFloat(1, Float.MIN_VALUE);
            if (f10 == Float.MIN_VALUE) {
                throw new IllegalArgumentException("A MaterialSpring style must have stiffness value.");
            }
            float f11 = typedArrayObtainStyledAttributes.getFloat(0, Float.MIN_VALUE);
            if (f11 == Float.MIN_VALUE) {
                throw new IllegalArgumentException("A MaterialSpring style must have a damping value.");
            }
            fVar.b(f10);
            fVar.a(f11);
            typedArrayObtainStyledAttributes.recycle();
            return fVar;
        } catch (Throwable th2) {
            typedArrayObtainStyledAttributes.recycle();
            throw th2;
        }
    }

    public final boolean e() {
        t8.b bVar = this.f11480d;
        return (bVar == null || bVar.f34406r) ? false : true;
    }

    /* JADX WARN: Code duplicated, block: B:39:0x0081  */
    /* JADX WARN: Code duplicated, block: B:46:? A[RETURN, SYNTHETIC] */
    public final void f(boolean z10) {
        int i10;
        if (this.A == null) {
            return;
        }
        if (this.E == null) {
            e eVar = new e(this, H);
            this.E = eVar;
            eVar.f21283s = d();
        }
        if (this.f11499y) {
            int i11 = this.B;
            r rVar = this.A;
            int[] drawableState = getDrawableState();
            int[][] iArr = rVar.f27655c;
            int i12 = 0;
            int i13 = 0;
            while (true) {
                i10 = -1;
                if (i13 >= rVar.f27653a) {
                    i13 = -1;
                    break;
                } else if (StateSet.stateSetMatches(iArr[i13], drawableState)) {
                    break;
                } else {
                    i13++;
                }
            }
            if (i13 < 0) {
                int[] iArr2 = StateSet.WILD_CARD;
                int[][] iArr3 = rVar.f27655c;
                for (int i14 = 0; i14 < rVar.f27653a; i14++) {
                    if (StateSet.stateSetMatches(iArr3[i14], iArr2)) {
                        i10 = i14;
                        break;
                    }
                }
                i13 = i10;
            }
            r.b bVar = (i13 < 0 ? rVar.f27654b : rVar.f27656d[i13]).f27657a;
            int width = getWidth();
            float f10 = bVar.f27659b;
            r.c cVar = bVar.f27658a;
            if (cVar != r.c.f27660a) {
                if (cVar == r.c.f27661b) {
                }
                this.E.d(Math.min(i11, i12));
                if (z10) {
                    this.E.e();
                }
            }
            f10 *= width;
            i12 = (int) f10;
            this.E.d(Math.min(i11, i12));
            if (z10) {
                this.E.e();
            }
        }
    }

    public final void g() {
        int i10 = this.f11492q;
        if (i10 == 1 || i10 == 2) {
            setCompoundDrawablesRelative(this.f11485i, null, null, null);
            return;
        }
        if (i10 == 3 || i10 == 4) {
            setCompoundDrawablesRelative(null, null, this.f11485i, null);
        } else if (i10 == 16 || i10 == 32) {
            setCompoundDrawablesRelative(null, this.f11485i, null, null);
        }
    }

    @SuppressLint({"KotlinPropertyAccess"})
    public String getA11yClassName() {
        if (!TextUtils.isEmpty(this.j)) {
            return this.j;
        }
        t8.b bVar = this.f11480d;
        return ((bVar == null || !bVar.f34408t) ? Button.class : CompoundButton.class).getName();
    }

    public int getAllowedWidthDecrease() {
        return this.f11500z;
    }

    @Override // android.view.View
    public ColorStateList getBackgroundTintList() {
        return getSupportBackgroundTintList();
    }

    @Override // android.view.View
    public PorterDuff.Mode getBackgroundTintMode() {
        return getSupportBackgroundTintMode();
    }

    public int getCornerRadius() {
        if (e()) {
            return this.f11480d.j;
        }
        return 0;
    }

    public f getCornerSpringForce() {
        return this.f11480d.f34393d;
    }

    public Drawable getIcon() {
        return this.f11485i;
    }

    public int getIconGravity() {
        return this.f11492q;
    }

    public int getIconPadding() {
        return this.f11489n;
    }

    public int getIconSize() {
        return this.f11486k;
    }

    public ColorStateList getIconTint() {
        return this.f11484h;
    }

    public PorterDuff.Mode getIconTintMode() {
        return this.f11483g;
    }

    public int getInsetBottom() {
        return this.f11480d.f34398i;
    }

    public int getInsetTop() {
        return this.f11480d.f34397h;
    }

    public ColorStateList getRippleColor() {
        if (e()) {
            return this.f11480d.f34403o;
        }
        return null;
    }

    public k getShapeAppearanceModel() {
        if (e()) {
            return this.f11480d.f34391b;
        }
        throw new IllegalStateException("Attempted to get ShapeAppearanceModel from a MaterialButton which has an overwritten background.");
    }

    public q getStateListShapeAppearanceModel() {
        if (e()) {
            return this.f11480d.f34392c;
        }
        throw new IllegalStateException("Attempted to get StateListShapeAppearanceModel from a MaterialButton which has an overwritten background.");
    }

    public ColorStateList getStrokeColor() {
        if (e()) {
            return this.f11480d.f34402n;
        }
        return null;
    }

    public int getStrokeWidth() {
        if (e()) {
            return this.f11480d.f34399k;
        }
        return 0;
    }

    @Override // androidx.appcompat.widget.AppCompatButton
    public ColorStateList getSupportBackgroundTintList() {
        return e() ? this.f11480d.f34401m : super.getSupportBackgroundTintList();
    }

    @Override // androidx.appcompat.widget.AppCompatButton
    public PorterDuff.Mode getSupportBackgroundTintMode() {
        return e() ? this.f11480d.f34400l : super.getSupportBackgroundTintMode();
    }

    public final void h(boolean z10) {
        Drawable drawable = this.f11485i;
        if (drawable != null) {
            Drawable drawableMutate = m0.a.g(drawable).mutate();
            this.f11485i = drawableMutate;
            drawableMutate.setTintList(this.f11484h);
            PorterDuff.Mode mode = this.f11483g;
            if (mode != null) {
                this.f11485i.setTintMode(mode);
            }
            int intrinsicWidth = this.f11486k;
            if (intrinsicWidth == 0) {
                intrinsicWidth = this.f11485i.getIntrinsicWidth();
            }
            int intrinsicHeight = this.f11486k;
            if (intrinsicHeight == 0) {
                intrinsicHeight = this.f11485i.getIntrinsicHeight();
            }
            Drawable drawable2 = this.f11485i;
            int i10 = this.f11487l;
            int i11 = this.f11488m;
            drawable2.setBounds(i10, i11, intrinsicWidth + i10, intrinsicHeight + i11);
            this.f11485i.setVisible(true, z10);
        }
        if (z10) {
            g();
            return;
        }
        Drawable[] compoundDrawablesRelative = getCompoundDrawablesRelative();
        Drawable drawable3 = compoundDrawablesRelative[0];
        Drawable drawable4 = compoundDrawablesRelative[1];
        Drawable drawable5 = compoundDrawablesRelative[2];
        int i12 = this.f11492q;
        if (((i12 == 1 || i12 == 2) && drawable3 != this.f11485i) || (((i12 == 3 || i12 == 4) && drawable5 != this.f11485i) || ((i12 == 16 || i12 == 32) && drawable4 != this.f11485i))) {
            g();
        }
    }

    public final void i(int i10, int i11) {
        if (this.f11485i == null || getLayout() == null) {
            return;
        }
        int i12 = this.f11492q;
        if (i12 != 1 && i12 != 2 && i12 != 3 && i12 != 4) {
            if (i12 == 16 || i12 == 32) {
                this.f11487l = 0;
                if (i12 == 16) {
                    this.f11488m = 0;
                    h(false);
                    return;
                }
                int intrinsicHeight = this.f11486k;
                if (intrinsicHeight == 0) {
                    intrinsicHeight = this.f11485i.getIntrinsicHeight();
                }
                int iMax = Math.max(0, (((((i11 - getTextHeight()) - getPaddingTop()) - intrinsicHeight) - this.f11489n) - getPaddingBottom()) / 2);
                if (this.f11488m != iMax) {
                    this.f11488m = iMax;
                    h(false);
                    return;
                }
                return;
            }
            return;
        }
        this.f11488m = 0;
        Layout.Alignment actualTextAlignment = getActualTextAlignment();
        int i13 = this.f11492q;
        if (i13 == 1 || i13 == 3 || ((i13 == 2 && actualTextAlignment == Layout.Alignment.ALIGN_NORMAL) || (i13 == 4 && actualTextAlignment == Layout.Alignment.ALIGN_OPPOSITE))) {
            this.f11487l = 0;
            h(false);
            return;
        }
        int intrinsicWidth = this.f11486k;
        if (intrinsicWidth == 0) {
            intrinsicWidth = this.f11485i.getIntrinsicWidth();
        }
        int textLayoutWidth = ((((i10 - getTextLayoutWidth()) - getPaddingEnd()) - intrinsicWidth) - this.f11489n) - getPaddingStart();
        if (actualTextAlignment == Layout.Alignment.ALIGN_CENTER) {
            textLayoutWidth /= 2;
        }
        if ((getLayoutDirection() == 1) != (this.f11492q == 4)) {
            textLayoutWidth = -textLayoutWidth;
        }
        if (this.f11487l != textLayoutWidth) {
            this.f11487l = textLayoutWidth;
            h(false);
        }
    }

    @Override // android.widget.Checkable
    public final boolean isChecked() {
        return this.f11490o;
    }

    public final void j() {
        int i10 = (int) (this.C - this.D);
        int i11 = (i10 / 2) + this.f11498x;
        getLayoutParams().width = (int) (this.f11494s + i10);
        setPaddingRelative(this.f11495t + i11, getPaddingTop(), (this.u + i10) - i11, getPaddingBottom());
    }

    @Override // android.widget.TextView, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (e()) {
            a4.b.o(this, this.f11480d.a(false));
        }
    }

    @Override // android.widget.TextView, android.view.View
    public final int[] onCreateDrawableState(int i10) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i10 + 2);
        t8.b bVar = this.f11480d;
        if (bVar != null && bVar.f34408t) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, F);
        }
        if (this.f11490o) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, G);
        }
        return iArrOnCreateDrawableState;
    }

    @Override // androidx.appcompat.widget.AppCompatButton, android.view.View
    public final void onInitializeAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        accessibilityEvent.setClassName(getA11yClassName());
        accessibilityEvent.setChecked(this.f11490o);
    }

    @Override // androidx.appcompat.widget.AppCompatButton, android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName(getA11yClassName());
        t8.b bVar = this.f11480d;
        accessibilityNodeInfo.setCheckable(bVar != null && bVar.f34408t);
        accessibilityNodeInfo.setChecked(this.f11490o);
        accessibilityNodeInfo.setClickable(isClickable());
    }

    @Override // androidx.appcompat.widget.AppCompatButton, android.widget.TextView, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        int i14;
        t8.b bVar;
        super.onLayout(z10, i10, i11, i12, i13);
        if (Build.VERSION.SDK_INT == 21 && (bVar = this.f11480d) != null) {
            int i15 = i13 - i11;
            int i16 = i12 - i10;
            h hVar = bVar.f34404p;
            if (hVar != null) {
                hVar.setBounds(bVar.f34395f, bVar.f34397h, i16 - bVar.f34396g, i15 - bVar.f34398i);
            }
        }
        i(getMeasuredWidth(), getMeasuredHeight());
        int i17 = getResources().getConfiguration().orientation;
        if (this.f11493r != i17) {
            this.f11493r = i17;
            this.f11494s = -1.0f;
        }
        if (this.f11494s == -1.0f) {
            this.f11494s = getMeasuredWidth();
            if (this.f11496v == null && (getParent() instanceof MaterialButtonGroup) && ((MaterialButtonGroup) getParent()).getButtonSizeChange() != null) {
                this.f11496v = (LinearLayout.LayoutParams) getLayoutParams();
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(this.f11496v);
                layoutParams.width = (int) this.f11494s;
                setLayoutParams(layoutParams);
            }
        }
        boolean z11 = false;
        if (this.f11500z == -1) {
            if (this.f11485i == null) {
                i14 = 0;
            } else {
                int iconPadding = getIconPadding();
                int intrinsicWidth = this.f11486k;
                if (intrinsicWidth == 0) {
                    intrinsicWidth = this.f11485i.getIntrinsicWidth();
                }
                i14 = iconPadding + intrinsicWidth;
            }
            this.f11500z = (getMeasuredWidth() - getTextLayoutWidth()) - i14;
        }
        if (this.f11495t == -1) {
            this.f11495t = getPaddingStart();
        }
        if (this.u == -1) {
            this.u = getPaddingEnd();
        }
        if ((getParent() instanceof MaterialButtonGroup) && ((MaterialButtonGroup) getParent()).getOrientation() == 0) {
            z11 = true;
        }
        this.f11499y = z11;
    }

    @Override // android.widget.TextView, android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof SavedState)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        SavedState savedState = (SavedState) parcelable;
        super.onRestoreInstanceState(savedState.f2622a);
        setChecked(savedState.f11501c);
    }

    @Override // android.widget.TextView, android.view.View
    public final Parcelable onSaveInstanceState() {
        SavedState savedState = new SavedState(super.onSaveInstanceState());
        savedState.f11501c = this.f11490o;
        return savedState;
    }

    @Override // androidx.appcompat.widget.AppCompatButton, android.widget.TextView
    public final void onTextChanged(CharSequence charSequence, int i10, int i11, int i12) {
        super.onTextChanged(charSequence, i10, i11, i12);
        i(getMeasuredWidth(), getMeasuredHeight());
    }

    @Override // android.view.View
    public final boolean performClick() {
        if (isEnabled() && this.f11480d.u) {
            toggle();
        }
        return super.performClick();
    }

    @Override // android.view.View
    public final void refreshDrawableState() {
        super.refreshDrawableState();
        if (this.f11485i != null) {
            if (this.f11485i.setState(getDrawableState())) {
                invalidate();
            }
        }
    }

    public void setA11yClassName(String str) {
        this.j = str;
    }

    @Override // android.view.View
    public void setBackground(Drawable drawable) {
        setBackgroundDrawable(drawable);
    }

    @Override // android.view.View
    public void setBackgroundColor(int i10) {
        if (!e()) {
            super.setBackgroundColor(i10);
            return;
        }
        t8.b bVar = this.f11480d;
        if (bVar.a(false) != null) {
            bVar.a(false).setTint(i10);
        }
    }

    @Override // androidx.appcompat.widget.AppCompatButton, android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        if (!e()) {
            super.setBackgroundDrawable(drawable);
            return;
        }
        if (drawable == getBackground()) {
            getBackground().setState(drawable.getState());
            return;
        }
        Log.w("MaterialButton", "MaterialButton manages its own background to control elevation, shape, color and states. Consider using backgroundTint, shapeAppearance and other attributes where available. A custom background will ignore these attributes and you should consider handling interaction states such as pressed, focused and disabled");
        t8.b bVar = this.f11480d;
        bVar.f34406r = true;
        MaterialButton materialButton = bVar.f34390a;
        materialButton.setSupportBackgroundTintList(bVar.f34401m);
        materialButton.setSupportBackgroundTintMode(bVar.f34400l);
        super.setBackgroundDrawable(drawable);
    }

    @Override // androidx.appcompat.widget.AppCompatButton, android.view.View
    public void setBackgroundResource(int i10) {
        setBackgroundDrawable(i10 != 0 ? cc.f.d(i10, getContext()) : null);
    }

    @Override // android.view.View
    public void setBackgroundTintList(ColorStateList colorStateList) {
        setSupportBackgroundTintList(colorStateList);
    }

    @Override // android.view.View
    public void setBackgroundTintMode(PorterDuff.Mode mode) {
        setSupportBackgroundTintMode(mode);
    }

    public void setCheckable(boolean z10) {
        if (e()) {
            this.f11480d.f34408t = z10;
        }
    }

    @Override // android.widget.Checkable
    public void setChecked(boolean z10) {
        setCheckedInternal(z10);
    }

    public void setCornerRadius(int i10) {
        if (e()) {
            t8.b bVar = this.f11480d;
            if (bVar.f34407s && bVar.j == i10) {
                return;
            }
            bVar.j = i10;
            bVar.f34407s = true;
            float f10 = i10;
            k.a aVarG = bVar.f34391b.g();
            aVarG.f27588e = new l9.a(f10);
            aVarG.f27589f = new l9.a(f10);
            aVarG.f27590g = new l9.a(f10);
            aVarG.f27591h = new l9.a(f10);
            bVar.f34391b = aVarG.a();
            bVar.f34392c = null;
            bVar.d();
        }
    }

    public void setCornerRadiusResource(int i10) {
        if (e()) {
            setCornerRadius(getResources().getDimensionPixelSize(i10));
        }
    }

    public void setCornerSpringForce(f fVar) {
        t8.b bVar = this.f11480d;
        bVar.f34393d = fVar;
        if (bVar.f34392c != null) {
            bVar.d();
        }
    }

    public void setDisplayedWidthDecrease(int i10) {
        this.D = Math.min(i10, this.f11500z);
        j();
        invalidate();
    }

    @Override // android.view.View
    public void setElevation(float f10) {
        super.setElevation(f10);
        if (e()) {
            this.f11480d.a(false).n(f10);
        }
    }

    public void setIcon(Drawable drawable) {
        if (this.f11485i != drawable) {
            this.f11485i = drawable;
            h(true);
            i(getMeasuredWidth(), getMeasuredHeight());
        }
    }

    public void setIconGravity(int i10) {
        if (this.f11492q != i10) {
            this.f11492q = i10;
            i(getMeasuredWidth(), getMeasuredHeight());
        }
    }

    public void setIconPadding(int i10) {
        if (this.f11489n != i10) {
            this.f11489n = i10;
            setCompoundDrawablePadding(i10);
        }
    }

    public void setIconResource(int i10) {
        setIcon(i10 != 0 ? cc.f.d(i10, getContext()) : null);
    }

    public void setIconSize(int i10) {
        if (i10 < 0) {
            throw new IllegalArgumentException("iconSize cannot be less than 0");
        }
        if (this.f11486k != i10) {
            this.f11486k = i10;
            h(true);
        }
    }

    public void setIconTint(ColorStateList colorStateList) {
        if (this.f11484h != colorStateList) {
            this.f11484h = colorStateList;
            h(false);
        }
    }

    public void setIconTintMode(PorterDuff.Mode mode) {
        if (this.f11483g != mode) {
            this.f11483g = mode;
            h(false);
        }
    }

    public void setIconTintResource(int i10) {
        setIconTint(j0.a.c(i10, getContext()));
    }

    public void setInsetBottom(int i10) {
        t8.b bVar = this.f11480d;
        bVar.b(bVar.f34397h, i10);
    }

    public void setInsetTop(int i10) {
        t8.b bVar = this.f11480d;
        bVar.b(i10, bVar.f34398i);
    }

    public void setInternalBackground(Drawable drawable) {
        super.setBackgroundDrawable(drawable);
    }

    public void setOnPressedChangeListenerInternal(c cVar) {
        this.f11482f = cVar;
    }

    public void setOpticalCenterEnabled(boolean z10) {
        if (this.f11497w != z10) {
            this.f11497w = z10;
            t8.b bVar = this.f11480d;
            if (z10) {
                t tVar = new t(this, 4);
                bVar.f34394e = tVar;
                h hVarA = bVar.a(false);
                if (hVarA != null) {
                    hVarA.E = tVar;
                }
            } else {
                bVar.f34394e = null;
                h hVarA2 = bVar.a(false);
                if (hVarA2 != null) {
                    hVarA2.E = null;
                }
            }
            post(new o1(this, 6));
        }
    }

    @Override // android.view.View
    public void setPressed(boolean z10) {
        c cVar = this.f11482f;
        if (cVar != null) {
            MaterialButtonGroup.this.invalidate();
        }
        super.setPressed(z10);
        f(false);
    }

    public void setRippleColor(ColorStateList colorStateList) {
        if (e()) {
            t8.b bVar = this.f11480d;
            MaterialButton materialButton = bVar.f34390a;
            if (bVar.f34403o != colorStateList) {
                bVar.f34403o = colorStateList;
                if (materialButton.getBackground() instanceof RippleDrawable) {
                    ((RippleDrawable) materialButton.getBackground()).setColor(j9.a.c(colorStateList));
                }
            }
        }
    }

    public void setRippleColorResource(int i10) {
        if (e()) {
            setRippleColor(j0.a.c(i10, getContext()));
        }
    }

    @Override // l9.o
    public void setShapeAppearanceModel(k kVar) {
        if (!e()) {
            throw new IllegalStateException("Attempted to set ShapeAppearanceModel on a MaterialButton which has an overwritten background.");
        }
        t8.b bVar = this.f11480d;
        bVar.f34391b = kVar;
        bVar.f34392c = null;
        bVar.d();
    }

    public void setShouldDrawSurfaceColorStroke(boolean z10) {
        if (e()) {
            t8.b bVar = this.f11480d;
            bVar.f34405q = z10;
            bVar.e();
        }
    }

    public void setSizeChange(r rVar) {
        if (this.A != rVar) {
            this.A = rVar;
            f(true);
        }
    }

    public void setStateListShapeAppearanceModel(q qVar) {
        if (!e()) {
            throw new IllegalStateException("Attempted to set StateListShapeAppearanceModel on a MaterialButton which has an overwritten background.");
        }
        t8.b bVar = this.f11480d;
        if (bVar.f34393d == null && qVar.d()) {
            bVar.f34393d = d();
            if (bVar.f34392c != null) {
                bVar.d();
            }
        }
        bVar.f34392c = qVar;
        bVar.d();
    }

    public void setStrokeColor(ColorStateList colorStateList) {
        if (e()) {
            t8.b bVar = this.f11480d;
            if (bVar.f34402n != colorStateList) {
                bVar.f34402n = colorStateList;
                bVar.e();
            }
        }
    }

    public void setStrokeColorResource(int i10) {
        if (e()) {
            setStrokeColor(j0.a.c(i10, getContext()));
        }
    }

    public void setStrokeWidth(int i10) {
        if (e()) {
            t8.b bVar = this.f11480d;
            if (bVar.f34399k != i10) {
                bVar.f34399k = i10;
                bVar.e();
            }
        }
    }

    public void setStrokeWidthResource(int i10) {
        if (e()) {
            setStrokeWidth(getResources().getDimensionPixelSize(i10));
        }
    }

    @Override // androidx.appcompat.widget.AppCompatButton
    public void setSupportBackgroundTintList(ColorStateList colorStateList) {
        if (!e()) {
            super.setSupportBackgroundTintList(colorStateList);
            return;
        }
        t8.b bVar = this.f11480d;
        if (bVar.f34401m != colorStateList) {
            bVar.f34401m = colorStateList;
            if (bVar.a(false) != null) {
                bVar.a(false).setTintList(bVar.f34401m);
            }
        }
    }

    @Override // androidx.appcompat.widget.AppCompatButton
    public void setSupportBackgroundTintMode(PorterDuff.Mode mode) {
        if (!e()) {
            super.setSupportBackgroundTintMode(mode);
            return;
        }
        t8.b bVar = this.f11480d;
        if (bVar.f34400l != mode) {
            bVar.f34400l = mode;
            if (bVar.a(false) == null || bVar.f34400l == null) {
                return;
            }
            bVar.a(false).setTintMode(bVar.f34400l);
        }
    }

    @Override // android.view.View
    public void setTextAlignment(int i10) {
        super.setTextAlignment(i10);
        i(getMeasuredWidth(), getMeasuredHeight());
    }

    public void setToggleCheckedStateOnClick(boolean z10) {
        this.f11480d.u = z10;
    }

    @Override // android.widget.TextView
    public void setWidth(int i10) {
        this.f11494s = -1.0f;
        super.setWidth(i10);
    }

    public void setWidthChangeMax(int i10) {
        if (this.B != i10) {
            this.B = i10;
            f(true);
        }
    }

    @Override // android.widget.Checkable
    public final void toggle() {
        setChecked(!this.f11490o);
    }
}
