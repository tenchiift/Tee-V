package com.google.android.material.chip;

import android.R;
import android.annotation.SuppressLint;
import android.annotation.TargetApi;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.PointerIcon;
import android.view.View;
import android.view.accessibility.AccessibilityManager;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Button;
import android.widget.Checkable;
import android.widget.CompoundButton;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatCheckBox;
import cc.f;
import com.huawei.hms.framework.common.NetworkUtil;
import d9.e;
import d9.g;
import d9.i;
import i9.d;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Locale;
import k7.c;
import l9.k;
import l9.o;
import t0.i0;

/* JADX INFO: loaded from: classes.dex */
public class Chip extends AppCompatCheckBox implements com.google.android.material.chip.a.InterfaceC0093a, o, Checkable {

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public static final Rect f11592w = new Rect();

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final int[] f11593x = {R.attr.state_selected};

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final int[] f11594y = {R.attr.state_checkable};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public com.google.android.material.chip.a f11595e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public InsetDrawable f11596f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public RippleDrawable f11597g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public View.OnClickListener f11598h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public CompoundButton.OnCheckedChangeListener f11599i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f11600k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f11601l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f11602m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f11603n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f11604o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f11605p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public CharSequence f11606q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final b f11607r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f11608s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Rect f11609t;
    public final RectF u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final a f11610v;

    public class a extends c {
        public a() {
        }

        @Override // k7.c
        public final void o(int i10) {
        }

        @Override // k7.c
        public final void p(Typeface typeface, boolean z10) {
            Chip chip = Chip.this;
            com.google.android.material.chip.a aVar = chip.f11595e;
            chip.setText(aVar.M0 ? aVar.O : chip.getText());
            chip.requestLayout();
            chip.invalidate();
        }
    }

    public class b extends z0.a {
        public b(Chip chip) {
            super(chip);
        }

        @Override // z0.a
        public final void l(ArrayList arrayList) {
            com.google.android.material.chip.a aVar;
            arrayList.add(0);
            Rect rect = Chip.f11592w;
            Chip chip = Chip.this;
            if (!chip.d() || (aVar = chip.f11595e) == null || !aVar.U || chip.f11598h == null) {
                return;
            }
            arrayList.add(1);
        }

        @Override // z0.a
        public final void o(int i10, u0.b bVar) {
            AccessibilityNodeInfo accessibilityNodeInfo = bVar.f34539a;
            if (i10 != 1) {
                accessibilityNodeInfo.setContentDescription("");
                accessibilityNodeInfo.setBoundsInParent(Chip.f11592w);
                return;
            }
            Chip chip = Chip.this;
            CharSequence closeIconContentDescription = chip.getCloseIconContentDescription();
            if (closeIconContentDescription != null) {
                accessibilityNodeInfo.setContentDescription(closeIconContentDescription);
            } else {
                CharSequence text = chip.getText();
                accessibilityNodeInfo.setContentDescription(chip.getContext().getString(studio.scillarium.ottnavigator.R.string.mtrl_chip_close_icon_content_description, TextUtils.isEmpty(text) ? "" : text).trim());
            }
            accessibilityNodeInfo.setBoundsInParent(chip.getCloseIconTouchBoundsInt());
            bVar.b(u0.b.a.f34541e);
            accessibilityNodeInfo.setEnabled(chip.isEnabled());
            bVar.j(Button.class.getName());
        }

        @Override // z0.a
        public final void p(int i10, boolean z10) {
            Chip chip = Chip.this;
            if (i10 == 1) {
                chip.f11602m = z10;
            }
            com.google.android.material.chip.a aVar = chip.f11595e;
            boolean z11 = chip.f11602m;
            boolean zS = false;
            if (aVar.V != null) {
                zS = aVar.S(z11 ? new int[]{R.attr.state_pressed, R.attr.state_enabled} : com.google.android.material.chip.a.P0);
            }
            if (zS) {
                chip.refreshDrawableState();
            }
        }
    }

    public Chip(Context context, AttributeSet attributeSet) {
        int resourceId;
        int resourceId2;
        int resourceId3;
        super(o9.a.a(context, attributeSet, studio.scillarium.ottnavigator.R.attr.chipStyle, studio.scillarium.ottnavigator.R.style.Widget_MaterialComponents_Chip_Action), attributeSet, studio.scillarium.ottnavigator.R.attr.chipStyle);
        this.f11609t = new Rect();
        this.u = new RectF();
        this.f11610v = new a();
        Context context2 = getContext();
        if (attributeSet != null) {
            if (attributeSet.getAttributeValue("http://schemas.android.com/apk/res/android", "background") != null) {
                Log.w("Chip", "Do not set the background; Chip manages its own background drawable.");
            }
            if (attributeSet.getAttributeValue("http://schemas.android.com/apk/res/android", "drawableLeft") != null) {
                throw new UnsupportedOperationException("Please set left drawable using R.attr#chipIcon.");
            }
            if (attributeSet.getAttributeValue("http://schemas.android.com/apk/res/android", "drawableStart") != null) {
                throw new UnsupportedOperationException("Please set start drawable using R.attr#chipIcon.");
            }
            if (attributeSet.getAttributeValue("http://schemas.android.com/apk/res/android", "drawableEnd") != null) {
                throw new UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
            }
            if (attributeSet.getAttributeValue("http://schemas.android.com/apk/res/android", "drawableRight") != null) {
                throw new UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
            }
            if (!attributeSet.getAttributeBooleanValue("http://schemas.android.com/apk/res/android", "singleLine", true) || attributeSet.getAttributeIntValue("http://schemas.android.com/apk/res/android", "lines", 1) != 1 || attributeSet.getAttributeIntValue("http://schemas.android.com/apk/res/android", "minLines", 1) != 1 || attributeSet.getAttributeIntValue("http://schemas.android.com/apk/res/android", "maxLines", 1) != 1) {
                throw new UnsupportedOperationException("Chip does not support multi-line text");
            }
            if (attributeSet.getAttributeIntValue("http://schemas.android.com/apk/res/android", "gravity", 8388627) != 8388627) {
                Log.w("Chip", "Chip text must be vertically center and start aligned");
            }
        }
        com.google.android.material.chip.a aVar = new com.google.android.material.chip.a(context2, attributeSet);
        Context context3 = aVar.o0;
        int[] iArr = n8.a.f28929e;
        TypedArray typedArrayD = i.d(context3, attributeSet, iArr, studio.scillarium.ottnavigator.R.attr.chipStyle, studio.scillarium.ottnavigator.R.style.Widget_MaterialComponents_Chip_Action, new int[0]);
        aVar.O0 = typedArrayD.hasValue(37);
        Context context4 = aVar.o0;
        ColorStateList colorStateListA = i9.c.a(context4, typedArrayD, 24);
        if (aVar.H != colorStateListA) {
            aVar.H = colorStateListA;
            aVar.onStateChange(aVar.getState());
        }
        ColorStateList colorStateListA2 = i9.c.a(context4, typedArrayD, 11);
        if (aVar.I != colorStateListA2) {
            aVar.I = colorStateListA2;
            aVar.onStateChange(aVar.getState());
        }
        float dimension = typedArrayD.getDimension(19, 0.0f);
        if (aVar.J != dimension) {
            aVar.J = dimension;
            aVar.invalidateSelf();
            aVar.B();
        }
        if (typedArrayD.hasValue(12)) {
            aVar.H(typedArrayD.getDimension(12, 0.0f));
        }
        aVar.M(i9.c.a(context4, typedArrayD, 22));
        aVar.N(typedArrayD.getDimension(23, 0.0f));
        aVar.X(i9.c.a(context4, typedArrayD, 36));
        String text = typedArrayD.getText(5);
        text = text == null ? "" : text;
        boolean zEquals = TextUtils.equals(aVar.O, text);
        g gVar = aVar.f11634u0;
        if (!zEquals) {
            aVar.O = text;
            gVar.f21647e = true;
            aVar.invalidateSelf();
            aVar.B();
        }
        d dVar = (!typedArrayD.hasValue(0) || (resourceId3 = typedArrayD.getResourceId(0, 0)) == 0) ? null : new d(context4, resourceId3);
        dVar.f24494l = typedArrayD.getDimension(1, dVar.f24494l);
        int i10 = Build.VERSION.SDK_INT;
        if (i10 < 23) {
            dVar.f24493k = i9.c.a(context4, typedArrayD, 2);
        }
        gVar.c(dVar, context4);
        int i11 = typedArrayD.getInt(3, 0);
        if (i11 == 1) {
            aVar.L0 = TextUtils.TruncateAt.START;
        } else if (i11 == 2) {
            aVar.L0 = TextUtils.TruncateAt.MIDDLE;
        } else if (i11 == 3) {
            aVar.L0 = TextUtils.TruncateAt.END;
        }
        aVar.L(typedArrayD.getBoolean(18, false));
        if (attributeSet != null && attributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "chipIconEnabled") != null && attributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "chipIconVisible") == null) {
            aVar.L(typedArrayD.getBoolean(15, false));
        }
        aVar.I(i9.c.d(context4, typedArrayD, 14));
        if (typedArrayD.hasValue(17)) {
            aVar.K(i9.c.a(context4, typedArrayD, 17));
        }
        aVar.J(typedArrayD.getDimension(16, -1.0f));
        aVar.U(typedArrayD.getBoolean(31, false));
        if (attributeSet != null && attributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "closeIconEnabled") != null && attributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "closeIconVisible") == null) {
            aVar.U(typedArrayD.getBoolean(26, false));
        }
        aVar.O(i9.c.d(context4, typedArrayD, 25));
        aVar.T(i9.c.a(context4, typedArrayD, 30));
        aVar.Q(typedArrayD.getDimension(28, 0.0f));
        aVar.D(typedArrayD.getBoolean(6, false));
        aVar.G(typedArrayD.getBoolean(10, false));
        if (attributeSet != null && attributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "checkedIconEnabled") != null && attributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "checkedIconVisible") == null) {
            aVar.G(typedArrayD.getBoolean(8, false));
        }
        aVar.E(i9.c.d(context4, typedArrayD, 7));
        if (typedArrayD.hasValue(9)) {
            aVar.F(i9.c.a(context4, typedArrayD, 9));
        }
        aVar.f11619e0 = (!typedArrayD.hasValue(39) || (resourceId2 = typedArrayD.getResourceId(39, 0)) == 0) ? null : o8.b.a(resourceId2, context4);
        aVar.f11620f0 = (!typedArrayD.hasValue(33) || (resourceId = typedArrayD.getResourceId(33, 0)) == 0) ? null : o8.b.a(resourceId, context4);
        float dimension2 = typedArrayD.getDimension(21, 0.0f);
        if (aVar.f11621g0 != dimension2) {
            aVar.f11621g0 = dimension2;
            aVar.invalidateSelf();
            aVar.B();
        }
        aVar.W(typedArrayD.getDimension(35, 0.0f));
        aVar.V(typedArrayD.getDimension(34, 0.0f));
        float dimension3 = typedArrayD.getDimension(41, 0.0f);
        if (aVar.f11624j0 != dimension3) {
            aVar.f11624j0 = dimension3;
            aVar.invalidateSelf();
            aVar.B();
        }
        float dimension4 = typedArrayD.getDimension(40, 0.0f);
        if (aVar.f11625k0 != dimension4) {
            aVar.f11625k0 = dimension4;
            aVar.invalidateSelf();
            aVar.B();
        }
        aVar.R(typedArrayD.getDimension(29, 0.0f));
        aVar.P(typedArrayD.getDimension(27, 0.0f));
        float dimension5 = typedArrayD.getDimension(13, 0.0f);
        if (aVar.f11628n0 != dimension5) {
            aVar.f11628n0 = dimension5;
            aVar.invalidateSelf();
            aVar.B();
        }
        aVar.N0 = typedArrayD.getDimensionPixelSize(4, NetworkUtil.UNAVAILABLE);
        typedArrayD.recycle();
        i.a(context2, attributeSet, studio.scillarium.ottnavigator.R.attr.chipStyle, studio.scillarium.ottnavigator.R.style.Widget_MaterialComponents_Chip_Action);
        i.b(context2, attributeSet, iArr, studio.scillarium.ottnavigator.R.attr.chipStyle, studio.scillarium.ottnavigator.R.style.Widget_MaterialComponents_Chip_Action, new int[0]);
        TypedArray typedArrayObtainStyledAttributes = context2.obtainStyledAttributes(attributeSet, iArr, studio.scillarium.ottnavigator.R.attr.chipStyle, studio.scillarium.ottnavigator.R.style.Widget_MaterialComponents_Chip_Action);
        this.f11603n = typedArrayObtainStyledAttributes.getBoolean(32, false);
        TypedValue typedValueA = i9.b.a(studio.scillarium.ottnavigator.R.attr.minTouchTargetSize, context2);
        this.f11605p = (int) Math.ceil(typedArrayObtainStyledAttributes.getDimension(20, (int) ((typedValueA == null || typedValueA.type != 5) ? context2.getResources().getDimension(studio.scillarium.ottnavigator.R.dimen.mtrl_min_touch_target_size) : typedValueA.getDimension(context2.getResources().getDisplayMetrics()))));
        typedArrayObtainStyledAttributes.recycle();
        setChipDrawable(aVar);
        aVar.n(getElevation());
        i.a(context2, attributeSet, studio.scillarium.ottnavigator.R.attr.chipStyle, studio.scillarium.ottnavigator.R.style.Widget_MaterialComponents_Chip_Action);
        i.b(context2, attributeSet, iArr, studio.scillarium.ottnavigator.R.attr.chipStyle, studio.scillarium.ottnavigator.R.style.Widget_MaterialComponents_Chip_Action, new int[0]);
        TypedArray typedArrayObtainStyledAttributes2 = context2.obtainStyledAttributes(attributeSet, iArr, studio.scillarium.ottnavigator.R.attr.chipStyle, studio.scillarium.ottnavigator.R.style.Widget_MaterialComponents_Chip_Action);
        if (i10 < 23) {
            setTextColor(i9.c.a(context2, typedArrayObtainStyledAttributes2, 2));
        }
        boolean zHasValue = typedArrayObtainStyledAttributes2.hasValue(37);
        typedArrayObtainStyledAttributes2.recycle();
        this.f11607r = new b(this);
        e();
        if (!zHasValue) {
            setOutlineProvider(new w8.b(this));
        }
        setChecked(this.j);
        setText(aVar.O);
        setEllipsize(aVar.L0);
        h();
        if (!this.f11595e.M0) {
            setLines(1);
            setHorizontallyScrolling(true);
        }
        setGravity(8388627);
        g();
        if (this.f11603n) {
            setMinHeight(this.f11605p);
        }
        this.f11604o = getLayoutDirection();
        super.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: w8.a
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z10) {
                CompoundButton.OnCheckedChangeListener onCheckedChangeListener = this.f36176a.f11599i;
                if (onCheckedChangeListener != null) {
                    onCheckedChangeListener.onCheckedChanged(compoundButton, z10);
                }
            }
        });
    }

    private RectF getCloseIconTouchBounds() {
        RectF rectF = this.u;
        rectF.setEmpty();
        if (d() && this.f11598h != null) {
            com.google.android.material.chip.a aVar = this.f11595e;
            Rect bounds = aVar.getBounds();
            rectF.setEmpty();
            if (aVar.a0()) {
                float f10 = aVar.f11628n0 + aVar.f11627m0 + aVar.Y + aVar.f11626l0 + aVar.f11625k0;
                if (m0.a.b(aVar) == 0) {
                    float f11 = bounds.right;
                    rectF.right = f11;
                    rectF.left = f11 - f10;
                } else {
                    float f12 = bounds.left;
                    rectF.left = f12;
                    rectF.right = f12 + f10;
                }
                rectF.top = bounds.top;
                rectF.bottom = bounds.bottom;
            }
        }
        return rectF;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Rect getCloseIconTouchBoundsInt() {
        RectF closeIconTouchBounds = getCloseIconTouchBounds();
        int i10 = (int) closeIconTouchBounds.left;
        int i11 = (int) closeIconTouchBounds.top;
        int i12 = (int) closeIconTouchBounds.right;
        int i13 = (int) closeIconTouchBounds.bottom;
        Rect rect = this.f11609t;
        rect.set(i10, i11, i12, i13);
        return rect;
    }

    private d getTextAppearance() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.f11634u0.f21649g;
        }
        return null;
    }

    private void setCloseIconHovered(boolean z10) {
        if (this.f11601l != z10) {
            this.f11601l = z10;
            refreshDrawableState();
        }
    }

    private void setCloseIconPressed(boolean z10) {
        if (this.f11600k != z10) {
            this.f11600k = z10;
            refreshDrawableState();
        }
    }

    @Override // com.google.android.material.chip.a.InterfaceC0093a
    public final void a() {
        c(this.f11605p);
        requestLayout();
        invalidateOutline();
    }

    public final void c(int i10) {
        this.f11605p = i10;
        if (!this.f11603n) {
            InsetDrawable insetDrawable = this.f11596f;
            if (insetDrawable == null) {
                f();
                return;
            } else {
                if (insetDrawable != null) {
                    this.f11596f = null;
                    setMinWidth(0);
                    setMinHeight((int) getChipMinHeight());
                    f();
                    return;
                }
                return;
            }
        }
        int iMax = Math.max(0, i10 - ((int) this.f11595e.J));
        int iMax2 = Math.max(0, i10 - this.f11595e.getIntrinsicWidth());
        if (iMax2 <= 0 && iMax <= 0) {
            InsetDrawable insetDrawable2 = this.f11596f;
            if (insetDrawable2 == null) {
                f();
                return;
            } else {
                if (insetDrawable2 != null) {
                    this.f11596f = null;
                    setMinWidth(0);
                    setMinHeight((int) getChipMinHeight());
                    f();
                    return;
                }
                return;
            }
        }
        int i11 = iMax2 > 0 ? iMax2 / 2 : 0;
        int i12 = iMax > 0 ? iMax / 2 : 0;
        if (this.f11596f != null) {
            Rect rect = new Rect();
            this.f11596f.getPadding(rect);
            if (rect.top == i12 && rect.bottom == i12 && rect.left == i11 && rect.right == i11) {
                f();
                return;
            }
        }
        if (getMinHeight() != i10) {
            setMinHeight(i10);
        }
        if (getMinWidth() != i10) {
            setMinWidth(i10);
        }
        this.f11596f = new InsetDrawable((Drawable) this.f11595e, i11, i12, i11, i12);
        f();
    }

    public final boolean d() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar == null) {
            return false;
        }
        Object objA = aVar.V;
        if (objA == null) {
            objA = null;
        } else if (objA instanceof m0.d) {
            objA = ((m0.d) objA).a();
        }
        return objA != null;
    }

    /* JADX WARN: Code duplicated, block: B:32:0x006b  */
    /* JADX WARN: Code duplicated, block: B:35:0x0072 A[RETURN] */
    @Override // android.view.View
    public final boolean dispatchHoverEvent(MotionEvent motionEvent) {
        int i10;
        if (!this.f11608s) {
            return super.dispatchHoverEvent(motionEvent);
        }
        b bVar = this.f11607r;
        AccessibilityManager accessibilityManager = bVar.f37231h;
        int i11 = 0;
        if (accessibilityManager.isEnabled() && accessibilityManager.isTouchExplorationEnabled()) {
            int action = motionEvent.getAction();
            if (action == 7 || action == 9) {
                float x2 = motionEvent.getX();
                float y8 = motionEvent.getY();
                Chip chip = Chip.this;
                if (chip.d() && chip.getCloseIconTouchBounds().contains(x2, y8)) {
                    i11 = 1;
                }
                int i12 = bVar.f37235m;
                if (i12 != i11) {
                    bVar.f37235m = i11;
                    bVar.r(i11, 128);
                    bVar.r(i12, 256);
                }
            } else if (action == 10 && (i10 = bVar.f37235m) != Integer.MIN_VALUE) {
                if (i10 != Integer.MIN_VALUE) {
                    bVar.f37235m = Integer.MIN_VALUE;
                    bVar.r(Integer.MIN_VALUE, 128);
                    bVar.r(i10, 256);
                }
            } else if (super.dispatchHoverEvent(motionEvent)) {
                return false;
            }
        } else if (super.dispatchHoverEvent(motionEvent)) {
            return false;
        }
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:31:0x0058  */
    /* JADX WARN: Code duplicated, block: B:37:0x0068  */
    /* JADX WARN: Code duplicated, block: B:39:0x006c  */
    /* JADX WARN: Code duplicated, block: B:40:0x0070 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:41:0x0072  */
    /* JADX WARN: Code duplicated, block: B:43:0x0079  */
    /* JADX WARN: Code duplicated, block: B:46:0x0080  */
    @Override // android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        int i10;
        Chip chip;
        View.OnClickListener onClickListener;
        if (!this.f11608s) {
            return super.dispatchKeyEvent(keyEvent);
        }
        b bVar = this.f11607r;
        bVar.getClass();
        boolean zM = false;
        int i11 = 0;
        zM = false;
        zM = false;
        zM = false;
        zM = false;
        zM = false;
        if (keyEvent.getAction() != 1) {
            int keyCode = keyEvent.getKeyCode();
            if (keyCode != 61) {
                int i12 = 66;
                if (keyCode != 66) {
                    switch (keyCode) {
                        case 19:
                        case 20:
                        case 21:
                        case 22:
                            if (keyEvent.hasNoModifiers()) {
                                if (keyCode == 19) {
                                    i12 = 33;
                                } else if (keyCode == 21) {
                                    i12 = 17;
                                } else if (keyCode != 22) {
                                    i12 = 130;
                                }
                                int repeatCount = keyEvent.getRepeatCount() + 1;
                                boolean z10 = false;
                                while (i11 < repeatCount && bVar.m(i12, null)) {
                                    i11++;
                                    z10 = true;
                                }
                                zM = z10;
                            }
                            break;
                        case 23:
                            if (keyEvent.hasNoModifiers() && keyEvent.getRepeatCount() == 0) {
                                i10 = bVar.f37234l;
                                if (i10 != Integer.MIN_VALUE) {
                                    chip = Chip.this;
                                    if (i10 == 0) {
                                        chip.performClick();
                                    } else if (i10 == 1) {
                                        chip.playSoundEffect(0);
                                        onClickListener = chip.f11598h;
                                        if (onClickListener != null) {
                                            onClickListener.onClick(chip);
                                        }
                                        if (chip.f11608s) {
                                            chip.f11607r.r(1, 1);
                                        }
                                    }
                                }
                                zM = true;
                            }
                            break;
                    }
                } else if (keyEvent.hasNoModifiers()) {
                    i10 = bVar.f37234l;
                    if (i10 != Integer.MIN_VALUE) {
                        chip = Chip.this;
                        if (i10 == 0) {
                            chip.performClick();
                        } else if (i10 == 1) {
                            chip.playSoundEffect(0);
                            onClickListener = chip.f11598h;
                            if (onClickListener != null) {
                                onClickListener.onClick(chip);
                            }
                            if (chip.f11608s) {
                                chip.f11607r.r(1, 1);
                            }
                        }
                    }
                    zM = true;
                }
            } else if (keyEvent.hasNoModifiers()) {
                zM = bVar.m(2, null);
            } else if (keyEvent.hasModifiers(1)) {
                zM = bVar.m(1, null);
            }
        }
        if (!zM || bVar.f37234l == Integer.MIN_VALUE) {
            return super.dispatchKeyEvent(keyEvent);
        }
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v0, types: [boolean, int] */
    @Override // androidx.appcompat.widget.AppCompatCheckBox, android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final void drawableStateChanged() {
        int i10;
        super.drawableStateChanged();
        com.google.android.material.chip.a aVar = this.f11595e;
        boolean zS = false;
        int i11 = 0;
        zS = false;
        if (aVar != null && com.google.android.material.chip.a.A(aVar.V)) {
            com.google.android.material.chip.a aVar2 = this.f11595e;
            ?? IsEnabled = isEnabled();
            if (this.f11602m) {
                i10 = IsEnabled;
                i10 = IsEnabled + 1;
            }
            i10 = IsEnabled;
            int i12 = i10;
            if (this.f11601l) {
                i12 = i10 + 1;
            }
            int i13 = i12;
            if (this.f11600k) {
                i13 = i12 + 1;
            }
            int i14 = i13;
            if (isChecked()) {
                i14 = i13 + 1;
            }
            int[] iArr = new int[i14];
            if (isEnabled()) {
                iArr[0] = 16842910;
                i11 = 1;
            }
            if (this.f11602m) {
                iArr[i11] = 16842908;
                i11++;
            }
            if (this.f11601l) {
                iArr[i11] = 16843623;
                i11++;
            }
            if (this.f11600k) {
                iArr[i11] = 16842919;
                i11++;
            }
            if (isChecked()) {
                iArr[i11] = 16842913;
            }
            zS = aVar2.S(iArr);
        }
        if (zS) {
            invalidate();
        }
    }

    public final void e() {
        com.google.android.material.chip.a aVar;
        if (!d() || (aVar = this.f11595e) == null || !aVar.U || this.f11598h == null) {
            i0.q(this, null);
            this.f11608s = false;
        } else {
            i0.q(this, this.f11607r);
            this.f11608s = true;
        }
    }

    public final void f() {
        this.f11597g = new RippleDrawable(j9.a.c(this.f11595e.N), getBackgroundDrawable(), null);
        this.f11595e.getClass();
        setBackground(this.f11597g);
        g();
    }

    public final void g() {
        com.google.android.material.chip.a aVar;
        if (TextUtils.isEmpty(getText()) || (aVar = this.f11595e) == null) {
            return;
        }
        int iX = (int) (aVar.x() + aVar.f11628n0 + aVar.f11625k0);
        com.google.android.material.chip.a aVar2 = this.f11595e;
        int iW = (int) (aVar2.w() + aVar2.f11621g0 + aVar2.f11624j0);
        if (this.f11596f != null) {
            Rect rect = new Rect();
            this.f11596f.getPadding(rect);
            iW += rect.left;
            iX += rect.right;
        }
        setPaddingRelative(iW, getPaddingTop(), iX, getPaddingBottom());
    }

    @Override // android.widget.CheckBox, android.widget.CompoundButton, android.widget.Button, android.widget.TextView, android.view.View
    public CharSequence getAccessibilityClassName() {
        if (!TextUtils.isEmpty(this.f11606q)) {
            return this.f11606q;
        }
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar == null || !aVar.f11615a0) {
            return isClickable() ? "android.widget.Button" : "android.view.View";
        }
        if (getParent() instanceof ChipGroup) {
            throw null;
        }
        return "android.widget.Button";
    }

    public Drawable getBackgroundDrawable() {
        InsetDrawable insetDrawable = this.f11596f;
        return insetDrawable == null ? this.f11595e : insetDrawable;
    }

    public Drawable getCheckedIcon() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.f11617c0;
        }
        return null;
    }

    public ColorStateList getCheckedIconTint() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.f11618d0;
        }
        return null;
    }

    public ColorStateList getChipBackgroundColor() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.I;
        }
        return null;
    }

    public float getChipCornerRadius() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return Math.max(0.0f, aVar.y());
        }
        return 0.0f;
    }

    public Drawable getChipDrawable() {
        return this.f11595e;
    }

    public float getChipEndPadding() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.f11628n0;
        }
        return 0.0f;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public Drawable getChipIcon() {
        Drawable drawable;
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar == null || (drawable = aVar.Q) == 0) {
            return null;
        }
        return drawable instanceof m0.d ? ((m0.d) drawable).a() : drawable;
    }

    public float getChipIconSize() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.S;
        }
        return 0.0f;
    }

    public ColorStateList getChipIconTint() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.R;
        }
        return null;
    }

    public float getChipMinHeight() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.J;
        }
        return 0.0f;
    }

    public float getChipStartPadding() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.f11621g0;
        }
        return 0.0f;
    }

    public ColorStateList getChipStrokeColor() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.L;
        }
        return null;
    }

    public float getChipStrokeWidth() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.M;
        }
        return 0.0f;
    }

    @Deprecated
    public CharSequence getChipText() {
        return getText();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public Drawable getCloseIcon() {
        Drawable drawable;
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar == null || (drawable = aVar.V) == 0) {
            return null;
        }
        return drawable instanceof m0.d ? ((m0.d) drawable).a() : drawable;
    }

    public CharSequence getCloseIconContentDescription() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.Z;
        }
        return null;
    }

    public float getCloseIconEndPadding() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.f11627m0;
        }
        return 0.0f;
    }

    public float getCloseIconSize() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.Y;
        }
        return 0.0f;
    }

    public float getCloseIconStartPadding() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.f11626l0;
        }
        return 0.0f;
    }

    public ColorStateList getCloseIconTint() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.X;
        }
        return null;
    }

    @Override // android.widget.TextView
    public TextUtils.TruncateAt getEllipsize() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.L0;
        }
        return null;
    }

    @Override // android.widget.TextView, android.view.View
    public final void getFocusedRect(Rect rect) {
        if (this.f11608s) {
            b bVar = this.f11607r;
            if (bVar.f37234l == 1 || bVar.f37233k == 1) {
                rect.set(getCloseIconTouchBoundsInt());
                return;
            }
        }
        super.getFocusedRect(rect);
    }

    public o8.b getHideMotionSpec() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.f11620f0;
        }
        return null;
    }

    public float getIconEndPadding() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.f11623i0;
        }
        return 0.0f;
    }

    public float getIconStartPadding() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.f11622h0;
        }
        return 0.0f;
    }

    public ColorStateList getRippleColor() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.N;
        }
        return null;
    }

    public k getShapeAppearanceModel() {
        return this.f11595e.f27530b.f27555a;
    }

    public o8.b getShowMotionSpec() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.f11619e0;
        }
        return null;
    }

    public float getTextEndPadding() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.f11625k0;
        }
        return 0.0f;
    }

    public float getTextStartPadding() {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            return aVar.f11624j0;
        }
        return 0.0f;
    }

    public final void h() {
        TextPaint paint = getPaint();
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            paint.drawableState = aVar.getState();
        }
        d textAppearance = getTextAppearance();
        if (textAppearance != null) {
            textAppearance.d(getContext(), paint, this.f11610v);
        }
    }

    @Override // android.widget.TextView, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        a4.b.o(this, this.f11595e);
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final int[] onCreateDrawableState(int i10) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i10 + 2);
        if (isChecked()) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, f11593x);
        }
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null && aVar.f11615a0) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, f11594y);
        }
        return iArrOnCreateDrawableState;
    }

    @Override // android.widget.TextView, android.view.View
    public final void onFocusChanged(boolean z10, int i10, Rect rect) {
        super.onFocusChanged(z10, i10, rect);
        if (this.f11608s) {
            b bVar = this.f11607r;
            int i11 = bVar.f37234l;
            if (i11 != Integer.MIN_VALUE) {
                bVar.j(i11);
            }
            if (z10) {
                bVar.m(i10, rect);
            }
        }
    }

    @Override // android.view.View
    public final boolean onHoverEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 7) {
            setCloseIconHovered(getCloseIconTouchBounds().contains(motionEvent.getX(), motionEvent.getY()));
        } else if (actionMasked == 10) {
            setCloseIconHovered(false);
        }
        return super.onHoverEvent(motionEvent);
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        int i10;
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName(getAccessibilityClassName());
        com.google.android.material.chip.a aVar = this.f11595e;
        int i11 = 0;
        accessibilityNodeInfo.setCheckable(aVar != null && aVar.f11615a0);
        accessibilityNodeInfo.setClickable(isClickable());
        if (getParent() instanceof ChipGroup) {
            ChipGroup chipGroup = (ChipGroup) getParent();
            if (!chipGroup.f11811c) {
                i10 = -1;
                break;
            }
            i10 = 0;
            while (true) {
                if (i11 >= chipGroup.getChildCount()) {
                    i10 = -1;
                    break;
                }
                View childAt = chipGroup.getChildAt(i11);
                if ((childAt instanceof Chip) && chipGroup.getChildAt(i11).getVisibility() == 0) {
                    if (((Chip) childAt) == this) {
                        break;
                    } else {
                        i10++;
                    }
                }
                i11++;
            }
            Object tag = getTag(studio.scillarium.ottnavigator.R.id.row_index_key);
            accessibilityNodeInfo.setCollectionItemInfo((AccessibilityNodeInfo.CollectionItemInfo) u0.b.g.a(tag instanceof Integer ? ((Integer) tag).intValue() : -1, 1, i10, 1, isChecked()).f34557a);
        }
    }

    @Override // android.widget.Button, android.widget.TextView, android.view.View
    @TargetApi(24)
    public final PointerIcon onResolvePointerIcon(MotionEvent motionEvent, int i10) {
        return (getCloseIconTouchBounds().contains(motionEvent.getX(), motionEvent.getY()) && isEnabled()) ? PointerIcon.getSystemIcon(getContext(), 1002) : super.onResolvePointerIcon(motionEvent, i10);
    }

    @Override // android.widget.TextView, android.view.View
    public final void onRtlPropertiesChanged(int i10) {
        super.onRtlPropertiesChanged(i10);
        if (this.f11604o != i10) {
            this.f11604o = i10;
            g();
        }
    }

    @Override // android.widget.TextView, android.view.View
    @SuppressLint({"ClickableViewAccessibility"})
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        boolean z10;
        int actionMasked = motionEvent.getActionMasked();
        boolean zContains = getCloseIconTouchBounds().contains(motionEvent.getX(), motionEvent.getY());
        if (actionMasked != 0) {
            if (actionMasked != 1) {
                if (actionMasked != 2) {
                    if (actionMasked != 3) {
                    }
                } else if (this.f11600k) {
                    if (!zContains) {
                        setCloseIconPressed(false);
                    }
                    z10 = true;
                }
                z10 = false;
            } else {
                if (this.f11600k) {
                    playSoundEffect(0);
                    View.OnClickListener onClickListener = this.f11598h;
                    if (onClickListener != null) {
                        onClickListener.onClick(this);
                    }
                    if (this.f11608s) {
                        this.f11607r.r(1, 1);
                    }
                    z10 = true;
                }
                setCloseIconPressed(false);
            }
            z10 = false;
            setCloseIconPressed(false);
        } else if (zContains) {
            setCloseIconPressed(true);
            z10 = true;
        } else {
            z10 = false;
        }
        return z10 || super.onTouchEvent(motionEvent);
    }

    public void setAccessibilityClassName(CharSequence charSequence) {
        this.f11606q = charSequence;
    }

    @Override // android.view.View
    public void setBackground(Drawable drawable) {
        if (drawable == getBackgroundDrawable() || drawable == this.f11597g) {
            super.setBackground(drawable);
        } else {
            Log.w("Chip", "Do not set the background; Chip manages its own background drawable.");
        }
    }

    @Override // android.view.View
    public void setBackgroundColor(int i10) {
        Log.w("Chip", "Do not set the background color; Chip manages its own background drawable.");
    }

    @Override // androidx.appcompat.widget.AppCompatCheckBox, android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        if (drawable == getBackgroundDrawable() || drawable == this.f11597g) {
            super.setBackgroundDrawable(drawable);
        } else {
            Log.w("Chip", "Do not set the background drawable; Chip manages its own background drawable.");
        }
    }

    @Override // androidx.appcompat.widget.AppCompatCheckBox, android.view.View
    public void setBackgroundResource(int i10) {
        Log.w("Chip", "Do not set the background resource; Chip manages its own background drawable.");
    }

    @Override // android.view.View
    public void setBackgroundTintList(ColorStateList colorStateList) {
        Log.w("Chip", "Do not set the background tint list; Chip manages its own background drawable.");
    }

    @Override // android.view.View
    public void setBackgroundTintMode(PorterDuff.Mode mode) {
        Log.w("Chip", "Do not set the background tint mode; Chip manages its own background drawable.");
    }

    public void setCheckable(boolean z10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.D(z10);
        }
    }

    public void setCheckableResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.D(aVar.o0.getResources().getBoolean(i10));
        }
    }

    @Override // android.widget.CompoundButton, android.widget.Checkable
    public void setChecked(boolean z10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar == null) {
            this.j = z10;
        } else if (aVar.f11615a0) {
            super.setChecked(z10);
        }
    }

    public void setCheckedIcon(Drawable drawable) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.E(drawable);
        }
    }

    @Deprecated
    public void setCheckedIconEnabled(boolean z10) {
        setCheckedIconVisible(z10);
    }

    @Deprecated
    public void setCheckedIconEnabledResource(int i10) {
        setCheckedIconVisible(i10);
    }

    public void setCheckedIconResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.E(f.d(i10, aVar.o0));
        }
    }

    public void setCheckedIconTint(ColorStateList colorStateList) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.F(colorStateList);
        }
    }

    public void setCheckedIconTintResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.F(j0.a.c(i10, aVar.o0));
        }
    }

    public void setCheckedIconVisible(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.G(aVar.o0.getResources().getBoolean(i10));
        }
    }

    public void setCheckedIconVisible(boolean z10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.G(z10);
        }
    }

    public void setChipBackgroundColor(ColorStateList colorStateList) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar == null || aVar.I == colorStateList) {
            return;
        }
        aVar.I = colorStateList;
        aVar.onStateChange(aVar.getState());
    }

    public void setChipBackgroundColorResource(int i10) {
        ColorStateList colorStateListC;
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar == null || aVar.I == (colorStateListC = j0.a.c(i10, aVar.o0))) {
            return;
        }
        aVar.I = colorStateListC;
        aVar.onStateChange(aVar.getState());
    }

    @Deprecated
    public void setChipCornerRadius(float f10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.H(f10);
        }
    }

    @Deprecated
    public void setChipCornerRadiusResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.H(aVar.o0.getResources().getDimension(i10));
        }
    }

    public void setChipDrawable(com.google.android.material.chip.a aVar) {
        com.google.android.material.chip.a aVar2 = this.f11595e;
        if (aVar2 != aVar) {
            if (aVar2 != null) {
                aVar2.K0 = new WeakReference<>(null);
            }
            this.f11595e = aVar;
            aVar.M0 = false;
            aVar.K0 = new WeakReference<>(this);
            c(this.f11605p);
        }
    }

    public void setChipEndPadding(float f10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar == null || aVar.f11628n0 == f10) {
            return;
        }
        aVar.f11628n0 = f10;
        aVar.invalidateSelf();
        aVar.B();
    }

    public void setChipEndPaddingResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            float dimension = aVar.o0.getResources().getDimension(i10);
            if (aVar.f11628n0 != dimension) {
                aVar.f11628n0 = dimension;
                aVar.invalidateSelf();
                aVar.B();
            }
        }
    }

    public void setChipIcon(Drawable drawable) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.I(drawable);
        }
    }

    @Deprecated
    public void setChipIconEnabled(boolean z10) {
        setChipIconVisible(z10);
    }

    @Deprecated
    public void setChipIconEnabledResource(int i10) {
        setChipIconVisible(i10);
    }

    public void setChipIconResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.I(f.d(i10, aVar.o0));
        }
    }

    public void setChipIconSize(float f10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.J(f10);
        }
    }

    public void setChipIconSizeResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.J(aVar.o0.getResources().getDimension(i10));
        }
    }

    public void setChipIconTint(ColorStateList colorStateList) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.K(colorStateList);
        }
    }

    public void setChipIconTintResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.K(j0.a.c(i10, aVar.o0));
        }
    }

    public void setChipIconVisible(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.L(aVar.o0.getResources().getBoolean(i10));
        }
    }

    public void setChipIconVisible(boolean z10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.L(z10);
        }
    }

    public void setChipMinHeight(float f10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar == null || aVar.J == f10) {
            return;
        }
        aVar.J = f10;
        aVar.invalidateSelf();
        aVar.B();
    }

    public void setChipMinHeightResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            float dimension = aVar.o0.getResources().getDimension(i10);
            if (aVar.J != dimension) {
                aVar.J = dimension;
                aVar.invalidateSelf();
                aVar.B();
            }
        }
    }

    public void setChipStartPadding(float f10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar == null || aVar.f11621g0 == f10) {
            return;
        }
        aVar.f11621g0 = f10;
        aVar.invalidateSelf();
        aVar.B();
    }

    public void setChipStartPaddingResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            float dimension = aVar.o0.getResources().getDimension(i10);
            if (aVar.f11621g0 != dimension) {
                aVar.f11621g0 = dimension;
                aVar.invalidateSelf();
                aVar.B();
            }
        }
    }

    public void setChipStrokeColor(ColorStateList colorStateList) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.M(colorStateList);
        }
    }

    public void setChipStrokeColorResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.M(j0.a.c(i10, aVar.o0));
        }
    }

    public void setChipStrokeWidth(float f10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.N(f10);
        }
    }

    public void setChipStrokeWidthResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.N(aVar.o0.getResources().getDimension(i10));
        }
    }

    @Deprecated
    public void setChipText(CharSequence charSequence) {
        setText(charSequence);
    }

    @Deprecated
    public void setChipTextResource(int i10) {
        setText(getResources().getString(i10));
    }

    public void setCloseIcon(Drawable drawable) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.O(drawable);
        }
        e();
    }

    public void setCloseIconContentDescription(CharSequence charSequence) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar == null || aVar.Z == charSequence) {
            return;
        }
        String str = r0.a.f31836b;
        r0.a aVar2 = TextUtils.getLayoutDirectionFromLocale(Locale.getDefault()) == 1 ? r0.a.f31839e : r0.a.f31838d;
        aVar2.getClass();
        r0.c.d dVar = r0.c.f31850a;
        aVar.Z = aVar2.c(charSequence);
        aVar.invalidateSelf();
    }

    @Deprecated
    public void setCloseIconEnabled(boolean z10) {
        setCloseIconVisible(z10);
    }

    @Deprecated
    public void setCloseIconEnabledResource(int i10) {
        setCloseIconVisible(i10);
    }

    public void setCloseIconEndPadding(float f10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.P(f10);
        }
    }

    public void setCloseIconEndPaddingResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.P(aVar.o0.getResources().getDimension(i10));
        }
    }

    public void setCloseIconResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.O(f.d(i10, aVar.o0));
        }
        e();
    }

    public void setCloseIconSize(float f10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.Q(f10);
        }
    }

    public void setCloseIconSizeResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.Q(aVar.o0.getResources().getDimension(i10));
        }
    }

    public void setCloseIconStartPadding(float f10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.R(f10);
        }
    }

    public void setCloseIconStartPaddingResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.R(aVar.o0.getResources().getDimension(i10));
        }
    }

    public void setCloseIconTint(ColorStateList colorStateList) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.T(colorStateList);
        }
    }

    public void setCloseIconTintResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.T(j0.a.c(i10, aVar.o0));
        }
    }

    public void setCloseIconVisible(int i10) {
        setCloseIconVisible(getResources().getBoolean(i10));
    }

    public void setCloseIconVisible(boolean z10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.U(z10);
        }
        e();
    }

    @Override // androidx.appcompat.widget.AppCompatCheckBox, android.widget.TextView
    public final void setCompoundDrawables(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4) {
        if (drawable != null) {
            throw new UnsupportedOperationException("Please set start drawable using R.attr#chipIcon.");
        }
        if (drawable3 != null) {
            throw new UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
        }
        super.setCompoundDrawables(drawable, drawable2, drawable3, drawable4);
    }

    @Override // androidx.appcompat.widget.AppCompatCheckBox, android.widget.TextView
    public final void setCompoundDrawablesRelative(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4) {
        if (drawable != null) {
            throw new UnsupportedOperationException("Please set start drawable using R.attr#chipIcon.");
        }
        if (drawable3 != null) {
            throw new UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
        }
        super.setCompoundDrawablesRelative(drawable, drawable2, drawable3, drawable4);
    }

    @Override // android.widget.TextView
    public final void setCompoundDrawablesRelativeWithIntrinsicBounds(int i10, int i11, int i12, int i13) {
        if (i10 != 0) {
            throw new UnsupportedOperationException("Please set start drawable using R.attr#chipIcon.");
        }
        if (i12 != 0) {
            throw new UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
        }
        super.setCompoundDrawablesRelativeWithIntrinsicBounds(i10, i11, i12, i13);
    }

    @Override // android.widget.TextView
    public final void setCompoundDrawablesRelativeWithIntrinsicBounds(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4) {
        if (drawable != null) {
            throw new UnsupportedOperationException("Please set start drawable using R.attr#chipIcon.");
        }
        if (drawable3 != null) {
            throw new UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
        }
        super.setCompoundDrawablesRelativeWithIntrinsicBounds(drawable, drawable2, drawable3, drawable4);
    }

    @Override // android.widget.TextView
    public final void setCompoundDrawablesWithIntrinsicBounds(int i10, int i11, int i12, int i13) {
        if (i10 != 0) {
            throw new UnsupportedOperationException("Please set start drawable using R.attr#chipIcon.");
        }
        if (i12 != 0) {
            throw new UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
        }
        super.setCompoundDrawablesWithIntrinsicBounds(i10, i11, i12, i13);
    }

    @Override // android.widget.TextView
    public final void setCompoundDrawablesWithIntrinsicBounds(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4) {
        if (drawable != null) {
            throw new UnsupportedOperationException("Please set left drawable using R.attr#chipIcon.");
        }
        if (drawable3 != null) {
            throw new UnsupportedOperationException("Please set right drawable using R.attr#closeIcon.");
        }
        super.setCompoundDrawablesWithIntrinsicBounds(drawable, drawable2, drawable3, drawable4);
    }

    @Override // android.view.View
    public void setElevation(float f10) {
        super.setElevation(f10);
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.n(f10);
        }
    }

    @Override // android.widget.TextView
    public void setEllipsize(TextUtils.TruncateAt truncateAt) {
        if (this.f11595e == null) {
            return;
        }
        if (truncateAt == TextUtils.TruncateAt.MARQUEE) {
            throw new UnsupportedOperationException("Text within a chip are not allowed to scroll.");
        }
        super.setEllipsize(truncateAt);
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.L0 = truncateAt;
        }
    }

    public void setEnsureMinTouchTargetSize(boolean z10) {
        this.f11603n = z10;
        c(this.f11605p);
    }

    @Override // android.widget.TextView
    public void setGravity(int i10) {
        if (i10 != 8388627) {
            Log.w("Chip", "Chip text must be vertically center and start aligned");
        } else {
            super.setGravity(i10);
        }
    }

    public void setHideMotionSpec(o8.b bVar) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.f11620f0 = bVar;
        }
    }

    public void setHideMotionSpecResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.f11620f0 = o8.b.a(i10, aVar.o0);
        }
    }

    public void setIconEndPadding(float f10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.V(f10);
        }
    }

    public void setIconEndPaddingResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.V(aVar.o0.getResources().getDimension(i10));
        }
    }

    public void setIconStartPadding(float f10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.W(f10);
        }
    }

    public void setIconStartPaddingResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.W(aVar.o0.getResources().getDimension(i10));
        }
    }

    public void setInternalOnCheckedChangeListener(e<Chip> eVar) {
    }

    @Override // android.view.View
    public void setLayoutDirection(int i10) {
        if (this.f11595e == null) {
            return;
        }
        super.setLayoutDirection(i10);
    }

    @Override // android.widget.TextView
    public void setLines(int i10) {
        if (i10 > 1) {
            throw new UnsupportedOperationException("Chip does not support multi-line text");
        }
        super.setLines(i10);
    }

    @Override // android.widget.TextView
    public void setMaxLines(int i10) {
        if (i10 > 1) {
            throw new UnsupportedOperationException("Chip does not support multi-line text");
        }
        super.setMaxLines(i10);
    }

    @Override // android.widget.TextView
    public void setMaxWidth(int i10) {
        super.setMaxWidth(i10);
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.N0 = i10;
        }
    }

    @Override // android.widget.TextView
    public void setMinLines(int i10) {
        if (i10 > 1) {
            throw new UnsupportedOperationException("Chip does not support multi-line text");
        }
        super.setMinLines(i10);
    }

    @Override // android.widget.CompoundButton
    public void setOnCheckedChangeListener(CompoundButton.OnCheckedChangeListener onCheckedChangeListener) {
        this.f11599i = onCheckedChangeListener;
    }

    public void setOnCloseIconClickListener(View.OnClickListener onClickListener) {
        this.f11598h = onClickListener;
        e();
    }

    public void setRippleColor(ColorStateList colorStateList) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.X(colorStateList);
        }
        this.f11595e.getClass();
        f();
    }

    public void setRippleColorResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.X(j0.a.c(i10, aVar.o0));
            this.f11595e.getClass();
            f();
        }
    }

    @Override // l9.o
    public void setShapeAppearanceModel(k kVar) {
        this.f11595e.setShapeAppearanceModel(kVar);
    }

    public void setShowMotionSpec(o8.b bVar) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.f11619e0 = bVar;
        }
    }

    public void setShowMotionSpecResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.f11619e0 = o8.b.a(i10, aVar.o0);
        }
    }

    @Override // android.widget.TextView
    public void setSingleLine(boolean z10) {
        if (!z10) {
            throw new UnsupportedOperationException("Chip does not support multi-line text");
        }
        super.setSingleLine(z10);
    }

    @Override // android.widget.TextView
    public final void setText(CharSequence charSequence, TextView.BufferType bufferType) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar == null) {
            return;
        }
        if (charSequence == null) {
            charSequence = "";
        }
        super.setText(aVar.M0 ? null : charSequence, bufferType);
        com.google.android.material.chip.a aVar2 = this.f11595e;
        if (aVar2 == null || TextUtils.equals(aVar2.O, charSequence)) {
            return;
        }
        aVar2.O = charSequence;
        aVar2.f11634u0.f21647e = true;
        aVar2.invalidateSelf();
        aVar2.B();
    }

    @Override // android.widget.TextView
    public void setTextAppearance(int i10) {
        super.setTextAppearance(i10);
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            Context context = aVar.o0;
            aVar.f11634u0.c(new d(context, i10), context);
        }
        h();
    }

    @Override // android.widget.TextView
    public final void setTextAppearance(Context context, int i10) {
        super.setTextAppearance(context, i10);
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            Context context2 = aVar.o0;
            aVar.f11634u0.c(new d(context2, i10), context2);
        }
        h();
    }

    public void setTextAppearance(d dVar) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            aVar.f11634u0.c(dVar, aVar.o0);
        }
        h();
    }

    public void setTextAppearanceResource(int i10) {
        setTextAppearance(getContext(), i10);
    }

    public void setTextEndPadding(float f10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar == null || aVar.f11625k0 == f10) {
            return;
        }
        aVar.f11625k0 = f10;
        aVar.invalidateSelf();
        aVar.B();
    }

    public void setTextEndPaddingResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            float dimension = aVar.o0.getResources().getDimension(i10);
            if (aVar.f11625k0 != dimension) {
                aVar.f11625k0 = dimension;
                aVar.invalidateSelf();
                aVar.B();
            }
        }
    }

    @Override // android.widget.TextView
    public final void setTextSize(int i10, float f10) {
        super.setTextSize(i10, f10);
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            float fApplyDimension = TypedValue.applyDimension(i10, f10, getResources().getDisplayMetrics());
            g gVar = aVar.f11634u0;
            d dVar = gVar.f21649g;
            if (dVar != null) {
                dVar.f24494l = fApplyDimension;
                gVar.f21643a.setTextSize(fApplyDimension);
                aVar.a();
            }
        }
        h();
    }

    public void setTextStartPadding(float f10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar == null || aVar.f11624j0 == f10) {
            return;
        }
        aVar.f11624j0 = f10;
        aVar.invalidateSelf();
        aVar.B();
    }

    public void setTextStartPaddingResource(int i10) {
        com.google.android.material.chip.a aVar = this.f11595e;
        if (aVar != null) {
            float dimension = aVar.o0.getResources().getDimension(i10);
            if (aVar.f11624j0 != dimension) {
                aVar.f11624j0 = dimension;
                aVar.invalidateSelf();
                aVar.B();
            }
        }
    }
}
