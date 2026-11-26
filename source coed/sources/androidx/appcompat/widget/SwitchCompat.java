package androidx.appcompat.widget;

import android.R;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.Region;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.text.InputFilter;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.method.TransformationMethod;
import android.util.AttributeSet;
import android.util.Property;
import android.view.ActionMode;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.CompoundButton;
import java.lang.ref.WeakReference;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class SwitchCompat extends CompoundButton {
    public static final a R = new a(Float.class, "thumbPos");
    public static final int[] S = {R.attr.state_checked};
    public int A;
    public int B;
    public int C;
    public int D;
    public int E;
    public int F;
    public int G;
    public boolean H;
    public final TextPaint I;
    public final ColorStateList J;
    public StaticLayout K;
    public StaticLayout L;
    public final m.a M;
    public ObjectAnimator N;
    public h O;
    public b P;
    public final Rect Q;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Drawable f1911a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ColorStateList f1912b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public PorterDuff.Mode f1913c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f1914d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f1915e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Drawable f1916f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public ColorStateList f1917g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public PorterDuff.Mode f1918h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f1919i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f1920k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f1921l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f1922m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f1923n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public CharSequence f1924o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public CharSequence f1925p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public CharSequence f1926q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public CharSequence f1927r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f1928s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f1929t;
    public final int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public float f1930v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public float f1931w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final VelocityTracker f1932x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final int f1933y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public float f1934z;

    public class a extends Property<SwitchCompat, Float> {
        @Override // android.util.Property
        public final Float get(SwitchCompat switchCompat) {
            return Float.valueOf(switchCompat.f1934z);
        }

        @Override // android.util.Property
        public final void set(SwitchCompat switchCompat, Float f10) {
            switchCompat.setThumbPosition(f10.floatValue());
        }
    }

    public static class b extends androidx.emoji2.text.d.f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final WeakReference f1935a;

        public b(SwitchCompat switchCompat) {
            this.f1935a = new WeakReference(switchCompat);
        }

        @Override // androidx.emoji2.text.d.f
        public final void a() {
            SwitchCompat switchCompat = (SwitchCompat) this.f1935a.get();
            if (switchCompat != null) {
                switchCompat.c();
            }
        }

        @Override // androidx.emoji2.text.d.f
        public final void b() {
            SwitchCompat switchCompat = (SwitchCompat) this.f1935a.get();
            if (switchCompat != null) {
                switchCompat.c();
            }
        }
    }

    public SwitchCompat(Context context, AttributeSet attributeSet) {
        Typeface typeface;
        int resourceId;
        super(context, attributeSet, studio.scillarium.ottnavigator.R.attr.switchStyle);
        this.f1912b = null;
        this.f1913c = null;
        this.f1914d = false;
        this.f1915e = false;
        this.f1917g = null;
        this.f1918h = null;
        this.f1919i = false;
        this.j = false;
        this.f1932x = VelocityTracker.obtain();
        this.H = true;
        this.Q = new Rect();
        l0.a(getContext(), this);
        TextPaint textPaint = new TextPaint(1);
        this.I = textPaint;
        textPaint.density = getResources().getDisplayMetrics().density;
        int[] iArr = i.a.f24176v;
        q0 q0VarE = q0.e(context, attributeSet, iArr, studio.scillarium.ottnavigator.R.attr.switchStyle);
        TypedArray typedArray = q0VarE.f2114b;
        t0.i0.p(this, context, iArr, attributeSet, typedArray, studio.scillarium.ottnavigator.R.attr.switchStyle);
        Drawable drawableB = q0VarE.b(2);
        this.f1911a = drawableB;
        if (drawableB != null) {
            drawableB.setCallback(this);
        }
        Drawable drawableB2 = q0VarE.b(11);
        this.f1916f = drawableB2;
        if (drawableB2 != null) {
            drawableB2.setCallback(this);
        }
        setTextOnInternal(typedArray.getText(0));
        setTextOffInternal(typedArray.getText(1));
        this.f1928s = typedArray.getBoolean(3, true);
        this.f1920k = typedArray.getDimensionPixelSize(8, 0);
        this.f1921l = typedArray.getDimensionPixelSize(5, 0);
        this.f1922m = typedArray.getDimensionPixelSize(6, 0);
        this.f1923n = typedArray.getBoolean(4, false);
        ColorStateList colorStateListA = q0VarE.a(9);
        if (colorStateListA != null) {
            this.f1912b = colorStateListA;
            this.f1914d = true;
        }
        PorterDuff.Mode modeC = b0.c(typedArray.getInt(10, -1), null);
        if (this.f1913c != modeC) {
            this.f1913c = modeC;
            this.f1915e = true;
        }
        if (this.f1914d || this.f1915e) {
            a();
        }
        ColorStateList colorStateListA2 = q0VarE.a(12);
        if (colorStateListA2 != null) {
            this.f1917g = colorStateListA2;
            this.f1919i = true;
        }
        PorterDuff.Mode modeC2 = b0.c(typedArray.getInt(13, -1), null);
        if (this.f1918h != modeC2) {
            this.f1918h = modeC2;
            this.j = true;
        }
        if (this.f1919i || this.j) {
            b();
        }
        int resourceId2 = typedArray.getResourceId(7, 0);
        if (resourceId2 != 0) {
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(resourceId2, i.a.f24177w);
            ColorStateList colorStateList = (!typedArrayObtainStyledAttributes.hasValue(3) || (resourceId = typedArrayObtainStyledAttributes.getResourceId(3, 0)) == 0 || (colorStateList = j0.a.c(resourceId, context)) == null) ? typedArrayObtainStyledAttributes.getColorStateList(3) : colorStateList;
            if (colorStateList != null) {
                this.J = colorStateList;
            } else {
                this.J = getTextColors();
            }
            int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, 0);
            if (dimensionPixelSize != 0) {
                float f10 = dimensionPixelSize;
                if (f10 != textPaint.getTextSize()) {
                    textPaint.setTextSize(f10);
                    requestLayout();
                }
            }
            int i10 = typedArrayObtainStyledAttributes.getInt(1, -1);
            int i11 = typedArrayObtainStyledAttributes.getInt(2, -1);
            if (i10 == 1) {
                typeface = Typeface.SANS_SERIF;
            } else if (i10 != 2) {
                typeface = i10 != 3 ? null : Typeface.MONOSPACE;
            } else {
                typeface = Typeface.SERIF;
            }
            if (i11 > 0) {
                Typeface typefaceDefaultFromStyle = typeface == null ? Typeface.defaultFromStyle(i11) : Typeface.create(typeface, i11);
                setSwitchTypeface(typefaceDefaultFromStyle);
                int i12 = (~(typefaceDefaultFromStyle != null ? typefaceDefaultFromStyle.getStyle() : 0)) & i11;
                textPaint.setFakeBoldText((i12 & 1) != 0);
                textPaint.setTextSkewX((2 & i12) != 0 ? -0.25f : 0.0f);
            } else {
                textPaint.setFakeBoldText(false);
                textPaint.setTextSkewX(0.0f);
                setSwitchTypeface(typeface);
            }
            if (typedArrayObtainStyledAttributes.getBoolean(14, false)) {
                Context context2 = getContext();
                m.a aVar = new m.a();
                aVar.f27997a = context2.getResources().getConfiguration().locale;
                this.M = aVar;
            } else {
                this.M = null;
            }
            setTextOnInternal(this.f1924o);
            setTextOffInternal(this.f1926q);
            typedArrayObtainStyledAttributes.recycle();
        }
        new s(this).f(attributeSet, studio.scillarium.ottnavigator.R.attr.switchStyle);
        q0VarE.f();
        ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
        this.u = viewConfiguration.getScaledTouchSlop();
        this.f1933y = viewConfiguration.getScaledMinimumFlingVelocity();
        getEmojiTextViewHelper().b(attributeSet, studio.scillarium.ottnavigator.R.attr.switchStyle);
        refreshDrawableState();
        setChecked(isChecked());
    }

    private h getEmojiTextViewHelper() {
        if (this.O == null) {
            this.O = new h(this);
        }
        return this.O;
    }

    private boolean getTargetCheckedState() {
        return this.f1934z > 0.5f;
    }

    private int getThumbOffset() {
        boolean z10 = c1.f1999a;
        return (int) (((getLayoutDirection() == 1 ? 1.0f - this.f1934z : this.f1934z) * getThumbScrollRange()) + 0.5f);
    }

    private int getThumbScrollRange() {
        Drawable drawable = this.f1916f;
        if (drawable == null) {
            return 0;
        }
        Rect rect = this.Q;
        drawable.getPadding(rect);
        Drawable drawable2 = this.f1911a;
        Rect rectB = drawable2 != null ? b0.b(drawable2) : b0.f1985c;
        return ((((this.A - this.C) - rect.left) - rect.right) - rectB.left) - rectB.right;
    }

    private void setTextOffInternal(CharSequence charSequence) {
        this.f1926q = charSequence;
        TransformationMethod transformationMethodE = getEmojiTextViewHelper().f2067b.f23078a.e(this.M);
        if (transformationMethodE != null) {
            charSequence = transformationMethodE.getTransformation(charSequence, this);
        }
        this.f1927r = charSequence;
        this.L = null;
        if (this.f1928s) {
            d();
        }
    }

    private void setTextOnInternal(CharSequence charSequence) {
        this.f1924o = charSequence;
        TransformationMethod transformationMethodE = getEmojiTextViewHelper().f2067b.f23078a.e(this.M);
        if (transformationMethodE != null) {
            charSequence = transformationMethodE.getTransformation(charSequence, this);
        }
        this.f1925p = charSequence;
        this.K = null;
        if (this.f1928s) {
            d();
        }
    }

    public final void a() {
        Drawable drawable = this.f1911a;
        if (drawable != null) {
            if (this.f1914d || this.f1915e) {
                Drawable drawableMutate = m0.a.g(drawable).mutate();
                this.f1911a = drawableMutate;
                if (this.f1914d) {
                    drawableMutate.setTintList(this.f1912b);
                }
                if (this.f1915e) {
                    this.f1911a.setTintMode(this.f1913c);
                }
                if (this.f1911a.isStateful()) {
                    this.f1911a.setState(getDrawableState());
                }
            }
        }
    }

    public final void b() {
        Drawable drawable = this.f1916f;
        if (drawable != null) {
            if (this.f1919i || this.j) {
                Drawable drawableMutate = m0.a.g(drawable).mutate();
                this.f1916f = drawableMutate;
                if (this.f1919i) {
                    drawableMutate.setTintList(this.f1917g);
                }
                if (this.j) {
                    this.f1916f.setTintMode(this.f1918h);
                }
                if (this.f1916f.isStateful()) {
                    this.f1916f.setState(getDrawableState());
                }
            }
        }
    }

    public final void c() {
        setTextOnInternal(this.f1924o);
        setTextOffInternal(this.f1926q);
        requestLayout();
    }

    public final void d() {
        if (this.P == null && this.O.f2067b.f23078a.b() && androidx.emoji2.text.d.f2649k != null) {
            androidx.emoji2.text.d dVarA = androidx.emoji2.text.d.a();
            int iB = dVarA.b();
            if (iB == 3 || iB == 0) {
                b bVar = new b(this);
                this.P = bVar;
                dVarA.f(bVar);
            }
        }
    }

    @Override // android.view.View
    public final void draw(Canvas canvas) {
        int i10;
        int i11;
        int i12 = this.D;
        int i13 = this.E;
        int i14 = this.F;
        int i15 = this.G;
        int thumbOffset = getThumbOffset() + i12;
        Drawable drawable = this.f1911a;
        Rect rectB = drawable != null ? b0.b(drawable) : b0.f1985c;
        Drawable drawable2 = this.f1916f;
        Rect rect = this.Q;
        if (drawable2 != null) {
            drawable2.getPadding(rect);
            int i16 = rect.left;
            thumbOffset += i16;
            if (rectB != null) {
                int i17 = rectB.left;
                if (i17 > i16) {
                    i12 += i17 - i16;
                }
                int i18 = rectB.top;
                int i19 = rect.top;
                i10 = i18 > i19 ? (i18 - i19) + i13 : i13;
                int i20 = rectB.right;
                int i21 = rect.right;
                if (i20 > i21) {
                    i14 -= i20 - i21;
                }
                int i22 = rectB.bottom;
                int i23 = rect.bottom;
                if (i22 > i23) {
                    i11 = i15 - (i22 - i23);
                }
                this.f1916f.setBounds(i12, i10, i14, i11);
            } else {
                i10 = i13;
            }
            i11 = i15;
            this.f1916f.setBounds(i12, i10, i14, i11);
        }
        Drawable drawable3 = this.f1911a;
        if (drawable3 != null) {
            drawable3.getPadding(rect);
            int i24 = thumbOffset - rect.left;
            int i25 = thumbOffset + this.C + rect.right;
            this.f1911a.setBounds(i24, i13, i25, i15);
            Drawable background = getBackground();
            if (background != null) {
                background.setHotspotBounds(i24, i13, i25, i15);
            }
        }
        super.draw(canvas);
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final void drawableHotspotChanged(float f10, float f11) {
        super.drawableHotspotChanged(f10, f11);
        Drawable drawable = this.f1911a;
        if (drawable != null) {
            drawable.setHotspot(f10, f11);
        }
        Drawable drawable2 = this.f1916f;
        if (drawable2 != null) {
            drawable2.setHotspot(f10, f11);
        }
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        int[] drawableState = getDrawableState();
        Drawable drawable = this.f1911a;
        boolean state = (drawable == null || !drawable.isStateful()) ? false : drawable.setState(drawableState);
        Drawable drawable2 = this.f1916f;
        if (drawable2 != null && drawable2.isStateful()) {
            state |= drawable2.setState(drawableState);
        }
        if (state) {
            invalidate();
        }
    }

    @Override // android.widget.CompoundButton, android.widget.TextView
    public int getCompoundPaddingLeft() {
        boolean z10 = c1.f1999a;
        if (getLayoutDirection() != 1) {
            return super.getCompoundPaddingLeft();
        }
        int compoundPaddingLeft = super.getCompoundPaddingLeft() + this.A;
        return !TextUtils.isEmpty(getText()) ? compoundPaddingLeft + this.f1922m : compoundPaddingLeft;
    }

    @Override // android.widget.CompoundButton, android.widget.TextView
    public int getCompoundPaddingRight() {
        boolean z10 = c1.f1999a;
        if (getLayoutDirection() == 1) {
            return super.getCompoundPaddingRight();
        }
        int compoundPaddingRight = super.getCompoundPaddingRight() + this.A;
        return !TextUtils.isEmpty(getText()) ? compoundPaddingRight + this.f1922m : compoundPaddingRight;
    }

    @Override // android.widget.TextView
    public ActionMode.Callback getCustomSelectionActionModeCallback() {
        return w0.f.g(super.getCustomSelectionActionModeCallback());
    }

    public boolean getShowText() {
        return this.f1928s;
    }

    public boolean getSplitTrack() {
        return this.f1923n;
    }

    public int getSwitchMinWidth() {
        return this.f1921l;
    }

    public int getSwitchPadding() {
        return this.f1922m;
    }

    public CharSequence getTextOff() {
        return this.f1926q;
    }

    public CharSequence getTextOn() {
        return this.f1924o;
    }

    public Drawable getThumbDrawable() {
        return this.f1911a;
    }

    public final float getThumbPosition() {
        return this.f1934z;
    }

    public int getThumbTextPadding() {
        return this.f1920k;
    }

    public ColorStateList getThumbTintList() {
        return this.f1912b;
    }

    public PorterDuff.Mode getThumbTintMode() {
        return this.f1913c;
    }

    public Drawable getTrackDrawable() {
        return this.f1916f;
    }

    public ColorStateList getTrackTintList() {
        return this.f1917g;
    }

    public PorterDuff.Mode getTrackTintMode() {
        return this.f1918h;
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final void jumpDrawablesToCurrentState() {
        super.jumpDrawablesToCurrentState();
        Drawable drawable = this.f1911a;
        if (drawable != null) {
            drawable.jumpToCurrentState();
        }
        Drawable drawable2 = this.f1916f;
        if (drawable2 != null) {
            drawable2.jumpToCurrentState();
        }
        ObjectAnimator objectAnimator = this.N;
        if (objectAnimator == null || !objectAnimator.isStarted()) {
            return;
        }
        this.N.end();
        this.N = null;
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public int[] onCreateDrawableState(int i10) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i10 + 1);
        if (isChecked()) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, S);
        }
        return iArrOnCreateDrawableState;
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final void onDraw(Canvas canvas) {
        int width;
        super.onDraw(canvas);
        Drawable drawable = this.f1916f;
        Rect rect = this.Q;
        if (drawable != null) {
            drawable.getPadding(rect);
        } else {
            rect.setEmpty();
        }
        int i10 = this.E;
        int i11 = this.G;
        int i12 = i10 + rect.top;
        int i13 = i11 - rect.bottom;
        Drawable drawable2 = this.f1911a;
        if (drawable != null) {
            if (!this.f1923n || drawable2 == null) {
                drawable.draw(canvas);
            } else {
                Rect rectB = b0.b(drawable2);
                drawable2.copyBounds(rect);
                rect.left += rectB.left;
                rect.right -= rectB.right;
                int iSave = canvas.save();
                canvas.clipRect(rect, Region.Op.DIFFERENCE);
                drawable.draw(canvas);
                canvas.restoreToCount(iSave);
            }
        }
        int iSave2 = canvas.save();
        if (drawable2 != null) {
            drawable2.draw(canvas);
        }
        StaticLayout staticLayout = getTargetCheckedState() ? this.K : this.L;
        if (staticLayout != null) {
            int[] drawableState = getDrawableState();
            TextPaint textPaint = this.I;
            ColorStateList colorStateList = this.J;
            if (colorStateList != null) {
                textPaint.setColor(colorStateList.getColorForState(drawableState, 0));
            }
            textPaint.drawableState = drawableState;
            if (drawable2 != null) {
                Rect bounds = drawable2.getBounds();
                width = bounds.left + bounds.right;
            } else {
                width = getWidth();
            }
            canvas.translate((width / 2) - (staticLayout.getWidth() / 2), ((i12 + i13) / 2) - (staticLayout.getHeight() / 2));
            staticLayout.draw(canvas);
        }
        canvas.restoreToCount(iSave2);
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        accessibilityEvent.setClassName("android.widget.Switch");
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName("android.widget.Switch");
        if (Build.VERSION.SDK_INT < 30) {
            CharSequence charSequence = isChecked() ? this.f1924o : this.f1926q;
            if (TextUtils.isEmpty(charSequence)) {
                return;
            }
            CharSequence text = accessibilityNodeInfo.getText();
            if (TextUtils.isEmpty(text)) {
                accessibilityNodeInfo.setText(charSequence);
                return;
            }
            StringBuilder sb2 = new StringBuilder();
            sb2.append(text);
            sb2.append(' ');
            sb2.append(charSequence);
            accessibilityNodeInfo.setText(sb2);
        }
    }

    @Override // android.widget.TextView, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        int iMax;
        int width;
        int paddingLeft;
        int height;
        int paddingTop;
        super.onLayout(z10, i10, i11, i12, i13);
        int iMax2 = 0;
        if (this.f1911a != null) {
            Drawable drawable = this.f1916f;
            Rect rect = this.Q;
            if (drawable != null) {
                drawable.getPadding(rect);
            } else {
                rect.setEmpty();
            }
            Rect rectB = b0.b(this.f1911a);
            iMax = Math.max(0, rectB.left - rect.left);
            iMax2 = Math.max(0, rectB.right - rect.right);
        } else {
            iMax = 0;
        }
        boolean z11 = c1.f1999a;
        if (getLayoutDirection() == 1) {
            paddingLeft = getPaddingLeft() + iMax;
            width = ((this.A + paddingLeft) - iMax) - iMax2;
        } else {
            width = (getWidth() - getPaddingRight()) - iMax2;
            paddingLeft = (width - this.A) + iMax + iMax2;
        }
        int gravity = getGravity() & 112;
        if (gravity == 16) {
            int height2 = ((getHeight() + getPaddingTop()) - getPaddingBottom()) / 2;
            int i14 = this.B;
            int i15 = height2 - (i14 / 2);
            height = i14 + i15;
            paddingTop = i15;
        } else if (gravity != 80) {
            paddingTop = getPaddingTop();
            height = this.B + paddingTop;
        } else {
            height = getHeight() - getPaddingBottom();
            paddingTop = height - this.B;
        }
        this.D = paddingLeft;
        this.E = paddingTop;
        this.G = height;
        this.F = width;
    }

    @Override // android.widget.TextView, android.view.View
    public final void onMeasure(int i10, int i11) {
        int intrinsicWidth;
        int intrinsicHeight;
        int iMax;
        int intrinsicHeight2 = 0;
        if (this.f1928s) {
            StaticLayout staticLayout = this.K;
            TextPaint textPaint = this.I;
            if (staticLayout == null) {
                CharSequence charSequence = this.f1925p;
                this.K = new StaticLayout(charSequence, textPaint, charSequence != null ? (int) Math.ceil(Layout.getDesiredWidth(charSequence, textPaint)) : 0, Layout.Alignment.ALIGN_NORMAL, 1.0f, 0.0f, true);
            }
            if (this.L == null) {
                CharSequence charSequence2 = this.f1927r;
                this.L = new StaticLayout(charSequence2, textPaint, charSequence2 != null ? (int) Math.ceil(Layout.getDesiredWidth(charSequence2, textPaint)) : 0, Layout.Alignment.ALIGN_NORMAL, 1.0f, 0.0f, true);
            }
        }
        Drawable drawable = this.f1911a;
        Rect rect = this.Q;
        if (drawable != null) {
            drawable.getPadding(rect);
            intrinsicWidth = (this.f1911a.getIntrinsicWidth() - rect.left) - rect.right;
            intrinsicHeight = this.f1911a.getIntrinsicHeight();
        } else {
            intrinsicWidth = 0;
            intrinsicHeight = 0;
        }
        if (this.f1928s) {
            iMax = (this.f1920k * 2) + Math.max(this.K.getWidth(), this.L.getWidth());
        } else {
            iMax = 0;
        }
        this.C = Math.max(iMax, intrinsicWidth);
        Drawable drawable2 = this.f1916f;
        if (drawable2 != null) {
            drawable2.getPadding(rect);
            intrinsicHeight2 = this.f1916f.getIntrinsicHeight();
        } else {
            rect.setEmpty();
        }
        int iMax2 = rect.left;
        int iMax3 = rect.right;
        Drawable drawable3 = this.f1911a;
        if (drawable3 != null) {
            Rect rectB = b0.b(drawable3);
            iMax2 = Math.max(iMax2, rectB.left);
            iMax3 = Math.max(iMax3, rectB.right);
        }
        int iMax4 = this.H ? Math.max(this.f1921l, (this.C * 2) + iMax2 + iMax3) : this.f1921l;
        int iMax5 = Math.max(intrinsicHeight2, intrinsicHeight);
        this.A = iMax4;
        this.B = iMax5;
        super.onMeasure(i10, i11);
        if (getMeasuredHeight() < iMax5) {
            setMeasuredDimension(getMeasuredWidthAndState(), iMax5);
        }
    }

    @Override // android.view.View
    public final void onPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onPopulateAccessibilityEvent(accessibilityEvent);
        CharSequence charSequence = isChecked() ? this.f1924o : this.f1926q;
        if (charSequence != null) {
            accessibilityEvent.getText().add(charSequence);
        }
    }

    /* JADX WARN: Code duplicated, block: B:40:0x0091  */
    /* JADX WARN: Code duplicated, block: B:42:0x0096  */
    /* JADX WARN: Code duplicated, block: B:47:0x00a6  */
    /* JADX WARN: Code duplicated, block: B:50:0x00ad  */
    /* JADX WARN: Code duplicated, block: B:52:0x00c1  */
    /* JADX WARN: Code duplicated, block: B:61:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:62:0x00db  */
    /* JADX WARN: Code duplicated, block: B:64:0x00de  */
    /* JADX WARN: Code duplicated, block: B:67:0x00f5  */
    @Override // android.widget.TextView, android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        boolean z10;
        boolean zIsChecked;
        boolean targetCheckedState;
        float xVelocity;
        float f10;
        VelocityTracker velocityTracker = this.f1932x;
        velocityTracker.addMovement(motionEvent);
        int actionMasked = motionEvent.getActionMasked();
        int i10 = this.u;
        if (actionMasked != 0) {
            float f11 = 0.0f;
            if (actionMasked == 1) {
                if (this.f1929t == 2) {
                    this.f1929t = 0;
                    if (motionEvent.getAction() == 1 || !isEnabled()) {
                        z10 = false;
                    } else {
                        z10 = true;
                    }
                    zIsChecked = isChecked();
                    if (z10) {
                        velocityTracker.computeCurrentVelocity(1000);
                        xVelocity = velocityTracker.getXVelocity();
                        if (Math.abs(xVelocity) > this.f1933y) {
                            boolean z11 = c1.f1999a;
                            targetCheckedState = getLayoutDirection() == 1 ? xVelocity > 0.0f : xVelocity < 0.0f;
                        } else {
                            targetCheckedState = getTargetCheckedState();
                        }
                    } else {
                        targetCheckedState = zIsChecked;
                    }
                    if (targetCheckedState != zIsChecked) {
                        playSoundEffect(0);
                    }
                    setChecked(targetCheckedState);
                    MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
                    motionEventObtain.setAction(3);
                    super.onTouchEvent(motionEventObtain);
                    motionEventObtain.recycle();
                    super.onTouchEvent(motionEvent);
                    return true;
                }
                this.f1929t = 0;
                velocityTracker.clear();
            } else if (actionMasked == 2) {
                int i11 = this.f1929t;
                if (i11 == 1) {
                    float x2 = motionEvent.getX();
                    float y8 = motionEvent.getY();
                    float f12 = i10;
                    if (Math.abs(x2 - this.f1930v) > f12 || Math.abs(y8 - this.f1931w) > f12) {
                        this.f1929t = 2;
                        getParent().requestDisallowInterceptTouchEvent(true);
                        this.f1930v = x2;
                        this.f1931w = y8;
                        return true;
                    }
                } else if (i11 == 2) {
                    float x10 = motionEvent.getX();
                    int thumbScrollRange = getThumbScrollRange();
                    float f13 = x10 - this.f1930v;
                    if (thumbScrollRange != 0) {
                        f10 = f13 / thumbScrollRange;
                    } else {
                        f10 = f13 > 0.0f ? 1.0f : -1.0f;
                    }
                    boolean z12 = c1.f1999a;
                    if (getLayoutDirection() == 1) {
                        f10 = -f10;
                    }
                    float f14 = this.f1934z;
                    float f15 = f10 + f14;
                    if (f15 >= 0.0f) {
                        f11 = f15 > 1.0f ? 1.0f : f15;
                    }
                    if (f11 != f14) {
                        this.f1930v = x10;
                        setThumbPosition(f11);
                    }
                    return true;
                }
            } else if (actionMasked == 3) {
                if (this.f1929t == 2) {
                    this.f1929t = 0;
                    if (motionEvent.getAction() == 1) {
                        z10 = false;
                    } else {
                        z10 = false;
                    }
                    zIsChecked = isChecked();
                    if (z10) {
                        velocityTracker.computeCurrentVelocity(1000);
                        xVelocity = velocityTracker.getXVelocity();
                        if (Math.abs(xVelocity) > this.f1933y) {
                            boolean z13 = c1.f1999a;
                            if (getLayoutDirection() == 1) {
                            }
                        } else {
                            targetCheckedState = getTargetCheckedState();
                        }
                    } else {
                        targetCheckedState = zIsChecked;
                    }
                    if (targetCheckedState != zIsChecked) {
                        playSoundEffect(0);
                    }
                    setChecked(targetCheckedState);
                    MotionEvent motionEventObtain2 = MotionEvent.obtain(motionEvent);
                    motionEventObtain2.setAction(3);
                    super.onTouchEvent(motionEventObtain2);
                    motionEventObtain2.recycle();
                    super.onTouchEvent(motionEvent);
                    return true;
                }
                this.f1929t = 0;
                velocityTracker.clear();
            }
        } else {
            float x11 = motionEvent.getX();
            float y9 = motionEvent.getY();
            if (isEnabled() && this.f1911a != null) {
                int thumbOffset = getThumbOffset();
                Drawable drawable = this.f1911a;
                Rect rect = this.Q;
                drawable.getPadding(rect);
                int i12 = this.E - i10;
                int i13 = (this.D + thumbOffset) - i10;
                int i14 = this.C + i13 + rect.left + rect.right + i10;
                int i15 = this.G + i10;
                if (x11 > i13 && x11 < i14 && y9 > i12 && y9 < i15) {
                    this.f1929t = 1;
                    this.f1930v = x11;
                    this.f1931w = y9;
                }
            }
        }
        return super.onTouchEvent(motionEvent);
    }

    @Override // android.widget.TextView
    public void setAllCaps(boolean z10) {
        super.setAllCaps(z10);
        getEmojiTextViewHelper().c(z10);
    }

    @Override // android.widget.CompoundButton, android.widget.Checkable
    public void setChecked(boolean z10) {
        super.setChecked(z10);
        boolean zIsChecked = isChecked();
        if (zIsChecked) {
            if (Build.VERSION.SDK_INT >= 30) {
                Object string = this.f1924o;
                if (string == null) {
                    string = getResources().getString(studio.scillarium.ottnavigator.R.string.abc_capital_on);
                }
                WeakHashMap<View, t0.p0> weakHashMap = t0.i0.f33904a;
                new t0.g0(studio.scillarium.ottnavigator.R.id.tag_state_description, CharSequence.class, 64, 30).c(this, string);
            }
        } else if (Build.VERSION.SDK_INT >= 30) {
            Object string2 = this.f1926q;
            if (string2 == null) {
                string2 = getResources().getString(studio.scillarium.ottnavigator.R.string.abc_capital_off);
            }
            WeakHashMap<View, t0.p0> weakHashMap2 = t0.i0.f33904a;
            new t0.g0(studio.scillarium.ottnavigator.R.id.tag_state_description, CharSequence.class, 64, 30).c(this, string2);
        }
        if (getWindowToken() == null || !isLaidOut()) {
            ObjectAnimator objectAnimator = this.N;
            if (objectAnimator != null) {
                objectAnimator.cancel();
            }
            setThumbPosition(zIsChecked ? 1.0f : 0.0f);
            return;
        }
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(this, R, zIsChecked ? 1.0f : 0.0f);
        this.N = objectAnimatorOfFloat;
        objectAnimatorOfFloat.setDuration(250L);
        this.N.setAutoCancel(true);
        this.N.start();
    }

    @Override // android.widget.TextView
    public void setCustomSelectionActionModeCallback(ActionMode.Callback callback) {
        super.setCustomSelectionActionModeCallback(w0.f.h(callback, this));
    }

    public void setEmojiCompatEnabled(boolean z10) {
        getEmojiTextViewHelper().d(z10);
        setTextOnInternal(this.f1924o);
        setTextOffInternal(this.f1926q);
        requestLayout();
    }

    public final void setEnforceSwitchWidth(boolean z10) {
        this.H = z10;
        invalidate();
    }

    @Override // android.widget.TextView
    public void setFilters(InputFilter[] inputFilterArr) {
        super.setFilters(getEmojiTextViewHelper().a(inputFilterArr));
    }

    public void setShowText(boolean z10) {
        if (this.f1928s != z10) {
            this.f1928s = z10;
            requestLayout();
            if (z10) {
                d();
            }
        }
    }

    public void setSplitTrack(boolean z10) {
        this.f1923n = z10;
        invalidate();
    }

    public void setSwitchMinWidth(int i10) {
        this.f1921l = i10;
        requestLayout();
    }

    public void setSwitchPadding(int i10) {
        this.f1922m = i10;
        requestLayout();
    }

    public void setSwitchTypeface(Typeface typeface) {
        TextPaint textPaint = this.I;
        if ((textPaint.getTypeface() == null || textPaint.getTypeface().equals(typeface)) && (textPaint.getTypeface() != null || typeface == null)) {
            return;
        }
        textPaint.setTypeface(typeface);
        requestLayout();
        invalidate();
    }

    public void setTextOff(CharSequence charSequence) {
        setTextOffInternal(charSequence);
        requestLayout();
        if (isChecked() || Build.VERSION.SDK_INT < 30) {
            return;
        }
        Object string = this.f1926q;
        if (string == null) {
            string = getResources().getString(studio.scillarium.ottnavigator.R.string.abc_capital_off);
        }
        WeakHashMap<View, t0.p0> weakHashMap = t0.i0.f33904a;
        new t0.g0(studio.scillarium.ottnavigator.R.id.tag_state_description, CharSequence.class, 64, 30).c(this, string);
    }

    public void setTextOn(CharSequence charSequence) {
        setTextOnInternal(charSequence);
        requestLayout();
        if (!isChecked() || Build.VERSION.SDK_INT < 30) {
            return;
        }
        Object string = this.f1924o;
        if (string == null) {
            string = getResources().getString(studio.scillarium.ottnavigator.R.string.abc_capital_on);
        }
        WeakHashMap<View, t0.p0> weakHashMap = t0.i0.f33904a;
        new t0.g0(studio.scillarium.ottnavigator.R.id.tag_state_description, CharSequence.class, 64, 30).c(this, string);
    }

    public void setThumbDrawable(Drawable drawable) {
        Drawable drawable2 = this.f1911a;
        if (drawable2 != null) {
            drawable2.setCallback(null);
        }
        this.f1911a = drawable;
        if (drawable != null) {
            drawable.setCallback(this);
        }
        requestLayout();
    }

    public void setThumbPosition(float f10) {
        this.f1934z = f10;
        invalidate();
    }

    public void setThumbResource(int i10) {
        setThumbDrawable(cc.f.d(i10, getContext()));
    }

    public void setThumbTextPadding(int i10) {
        this.f1920k = i10;
        requestLayout();
    }

    public void setThumbTintList(ColorStateList colorStateList) {
        this.f1912b = colorStateList;
        this.f1914d = true;
        a();
    }

    public void setThumbTintMode(PorterDuff.Mode mode) {
        this.f1913c = mode;
        this.f1915e = true;
        a();
    }

    public void setTrackDrawable(Drawable drawable) {
        Drawable drawable2 = this.f1916f;
        if (drawable2 != null) {
            drawable2.setCallback(null);
        }
        this.f1916f = drawable;
        if (drawable != null) {
            drawable.setCallback(this);
        }
        requestLayout();
    }

    public void setTrackResource(int i10) {
        setTrackDrawable(cc.f.d(i10, getContext()));
    }

    public void setTrackTintList(ColorStateList colorStateList) {
        this.f1917g = colorStateList;
        this.f1919i = true;
        b();
    }

    public void setTrackTintMode(PorterDuff.Mode mode) {
        this.f1918h = mode;
        this.j = true;
        b();
    }

    @Override // android.widget.CompoundButton, android.widget.Checkable
    public final void toggle() {
        setChecked(!isChecked());
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final boolean verifyDrawable(Drawable drawable) {
        return super.verifyDrawable(drawable) || drawable == this.f1911a || drawable == this.f1916f;
    }
}
