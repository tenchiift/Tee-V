package com.google.android.material.textfield;

import ag.h0;
import android.R;
import android.animation.ValueAnimator;
import android.annotation.TargetApi;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.RippleDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.Editable;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseArray;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStructure;
import android.view.ViewTreeObserver;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.animation.LinearInterpolator;
import android.widget.AutoCompleteTextView;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.appcompat.widget.q0;
import androidx.appcompat.widget.z;
import androidx.customview.view.AbsSavedState;
import c5.b0;
import com.google.android.material.internal.CheckableImageButton;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Locale;
import org.iq80.snappy.SnappyFramed;
import t0.i0;

/* JADX INFO: loaded from: classes.dex */
public class TextInputLayout extends LinearLayout implements ViewTreeObserver.OnGlobalLayoutListener {
    public static final int[][] D0 = {new int[]{R.attr.state_pressed}, new int[0]};
    public ColorStateList A;
    public boolean A0;
    public ColorStateList B;
    public boolean B0;
    public ColorStateList C;
    public boolean C0;
    public boolean D;
    public CharSequence E;
    public boolean F;
    public l9.h G;
    public l9.h H;
    public StateListDrawable I;
    public boolean J;
    public l9.h K;
    public l9.h L;
    public l9.k M;
    public boolean N;
    public final int O;
    public int P;
    public int Q;
    public int R;
    public int S;
    public int T;
    public int U;
    public int V;
    public final Rect W;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final FrameLayout f12139a;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final Rect f12140a0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final StartCompoundLayout f12141b;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final RectF f12142b0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final EndCompoundLayout f12143c;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public Typeface f12144c0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f12145d;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public ColorDrawable f12146d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public EditText f12147e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public int f12148e0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public CharSequence f12149f;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public final LinkedHashSet<g> f12150f0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f12151g;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public ColorDrawable f12152g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f12153h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public int f12154h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f12155i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public Drawable f12156i0;
    public int j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public ColorStateList f12157j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final s f12158k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public ColorStateList f12159k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f12160l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public int f12161l0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f12162m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public int f12163m0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f12164n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public int f12165n0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public f f12166o;
    public ColorStateList o0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public AppCompatTextView f12167p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public int f12168p0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f12169q;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public int f12170q0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f12171r;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public int f12172r0;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public CharSequence f12173s;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public int f12174s0;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f12175t;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public int f12176t0;
    public AppCompatTextView u;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public int f12177u0;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public ColorStateList f12178v;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public boolean f12179v0;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public int f12180w;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public final d9.c f12181w0;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public androidx.transition.d f12182x;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public boolean f12183x0;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public androidx.transition.d f12184y;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public boolean f12185y0;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public ColorStateList f12186z;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public ValueAnimator f12187z0;

    public static class SavedState extends AbsSavedState {
        public static final Parcelable.Creator<SavedState> CREATOR = new a();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public CharSequence f12188c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f12189d;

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
            this.f12188c = (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
            this.f12189d = parcel.readInt() == 1;
        }

        public final String toString() {
            return "TextInputLayout.SavedState{" + Integer.toHexString(System.identityHashCode(this)) + " error=" + ((Object) this.f12188c) + "}";
        }

        @Override // androidx.customview.view.AbsSavedState, android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            super.writeToParcel(parcel, i10);
            TextUtils.writeToParcel(this.f12188c, parcel, i10);
            parcel.writeInt(this.f12189d ? 1 : 0);
        }
    }

    public class a implements TextWatcher {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f12190a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ EditText f12191b;

        public a(EditText editText) {
            this.f12191b = editText;
            this.f12190a = editText.getLineCount();
        }

        @Override // android.text.TextWatcher
        public final void afterTextChanged(Editable editable) {
            TextInputLayout textInputLayout = TextInputLayout.this;
            textInputLayout.w(!textInputLayout.B0, false);
            if (textInputLayout.f12160l) {
                textInputLayout.p(editable);
            }
            if (textInputLayout.f12175t) {
                textInputLayout.x(editable);
            }
            EditText editText = this.f12191b;
            int lineCount = editText.getLineCount();
            int i10 = this.f12190a;
            if (lineCount != i10) {
                if (lineCount < i10) {
                    int minimumHeight = editText.getMinimumHeight();
                    int i11 = textInputLayout.f12177u0;
                    if (minimumHeight != i11) {
                        editText.setMinimumHeight(i11);
                    }
                }
                this.f12190a = lineCount;
            }
        }

        @Override // android.text.TextWatcher
        public final void beforeTextChanged(CharSequence charSequence, int i10, int i11, int i12) {
        }

        @Override // android.text.TextWatcher
        public final void onTextChanged(CharSequence charSequence, int i10, int i11, int i12) {
        }
    }

    public class b extends t0.a {
        @Override // t0.a
        public final void d(View view, u0.b bVar) {
            AccessibilityNodeInfo accessibilityNodeInfo = bVar.f34539a;
            this.f33862a.onInitializeAccessibilityNodeInfo(view, accessibilityNodeInfo);
            accessibilityNodeInfo.setVisibleToUser(false);
        }
    }

    public class c implements Runnable {
        public c() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            CheckableImageButton checkableImageButton = TextInputLayout.this.f12143c.f12097g;
            checkableImageButton.performClick();
            checkableImageButton.jumpDrawablesToCurrentState();
        }
    }

    public class d implements ValueAnimator.AnimatorUpdateListener {
        public d() {
        }

        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public final void onAnimationUpdate(ValueAnimator valueAnimator) {
            TextInputLayout.this.f12181w0.o(((Float) valueAnimator.getAnimatedValue()).floatValue());
        }
    }

    public static class e extends t0.a {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final TextInputLayout f12195d;

        public e(TextInputLayout textInputLayout) {
            this.f12195d = textInputLayout;
        }

        @Override // t0.a
        public final void d(View view, u0.b bVar) {
            AccessibilityNodeInfo accessibilityNodeInfo = bVar.f34539a;
            this.f33862a.onInitializeAccessibilityNodeInfo(view, accessibilityNodeInfo);
            TextInputLayout textInputLayout = this.f12195d;
            EditText editText = textInputLayout.getEditText();
            CharSequence text = editText != null ? editText.getText() : null;
            CharSequence hint = textInputLayout.getHint();
            CharSequence error = textInputLayout.getError();
            CharSequence placeholderText = textInputLayout.getPlaceholderText();
            int counterMaxLength = textInputLayout.getCounterMaxLength();
            CharSequence counterOverflowDescription = textInputLayout.getCounterOverflowDescription();
            boolean zIsEmpty = TextUtils.isEmpty(text);
            boolean zIsEmpty2 = TextUtils.isEmpty(hint);
            boolean z10 = textInputLayout.f12179v0;
            boolean zIsEmpty3 = TextUtils.isEmpty(error);
            boolean z11 = (zIsEmpty3 && TextUtils.isEmpty(counterOverflowDescription)) ? false : true;
            String string = !zIsEmpty2 ? hint.toString() : "";
            StartCompoundLayout startCompoundLayout = textInputLayout.f12141b;
            View view2 = startCompoundLayout.f12129b;
            if (view2.getVisibility() == 0) {
                accessibilityNodeInfo.setLabelFor(view2);
                bVar.t(view2);
            } else {
                bVar.t(startCompoundLayout.f12131d);
            }
            if (!zIsEmpty) {
                bVar.s(text);
            } else if (!TextUtils.isEmpty(string)) {
                bVar.s(string);
                if (!z10 && placeholderText != null) {
                    bVar.s(string + ", " + ((Object) placeholderText));
                }
            } else if (placeholderText != null) {
                bVar.s(placeholderText);
            }
            if (!TextUtils.isEmpty(string)) {
                if (Build.VERSION.SDK_INT >= 26) {
                    bVar.n(string);
                } else {
                    if (!zIsEmpty) {
                        string = ((Object) text) + ", " + string;
                    }
                    bVar.s(string);
                }
                bVar.r(zIsEmpty);
            }
            if (text == null || text.length() != counterMaxLength) {
                counterMaxLength = -1;
            }
            accessibilityNodeInfo.setMaxTextLength(counterMaxLength);
            if (z11) {
                if (zIsEmpty3) {
                    error = counterOverflowDescription;
                }
                accessibilityNodeInfo.setError(error);
            }
            AppCompatTextView appCompatTextView = textInputLayout.f12158k.f12258y;
            if (appCompatTextView != null) {
                accessibilityNodeInfo.setLabelFor(appCompatTextView);
            }
            textInputLayout.f12143c.b().m(bVar);
        }

        @Override // t0.a
        public final void e(View view, AccessibilityEvent accessibilityEvent) {
            super.e(view, accessibilityEvent);
            this.f12195d.f12143c.b().n(accessibilityEvent);
        }
    }

    public interface f {
    }

    public interface g {
        void a(TextInputLayout textInputLayout);
    }

    public interface h {
        void a();
    }

    public TextInputLayout(Context context, AttributeSet attributeSet) {
        super(o9.a.a(context, attributeSet, studio.scillarium.ottnavigator.R.attr.textInputStyle, studio.scillarium.ottnavigator.R.style.Widget_Design_TextInputLayout), attributeSet, studio.scillarium.ottnavigator.R.attr.textInputStyle);
        this.f12151g = -1;
        this.f12153h = -1;
        this.f12155i = -1;
        this.j = -1;
        this.f12158k = new s(this);
        this.f12166o = new a3.c(6);
        this.W = new Rect();
        this.f12140a0 = new Rect();
        this.f12142b0 = new RectF();
        this.f12150f0 = new LinkedHashSet<>();
        d9.c cVar = new d9.c(this);
        this.f12181w0 = cVar;
        this.C0 = false;
        Context context2 = getContext();
        setOrientation(1);
        setWillNotDraw(false);
        setAddStatesFromChildren(true);
        FrameLayout frameLayout = new FrameLayout(context2);
        this.f12139a = frameLayout;
        frameLayout.setAddStatesFromChildren(true);
        LinearInterpolator linearInterpolator = o8.a.f29732a;
        cVar.R = linearInterpolator;
        cVar.j(false);
        cVar.Q = linearInterpolator;
        cVar.j(false);
        if (cVar.f21602g != 8388659) {
            cVar.f21602g = 8388659;
            cVar.j(false);
        }
        d9.i.a(context2, attributeSet, studio.scillarium.ottnavigator.R.attr.textInputStyle, studio.scillarium.ottnavigator.R.style.Widget_Design_TextInputLayout);
        int[] iArr = n8.a.G;
        d9.i.b(context2, attributeSet, iArr, studio.scillarium.ottnavigator.R.attr.textInputStyle, studio.scillarium.ottnavigator.R.style.Widget_Design_TextInputLayout, 22, 20, 40, 45, 50);
        TypedArray typedArrayObtainStyledAttributes = context2.obtainStyledAttributes(attributeSet, iArr, studio.scillarium.ottnavigator.R.attr.textInputStyle, studio.scillarium.ottnavigator.R.style.Widget_Design_TextInputLayout);
        q0 q0Var = new q0(context2, typedArrayObtainStyledAttributes);
        StartCompoundLayout startCompoundLayout = new StartCompoundLayout(this, q0Var);
        this.f12141b = startCompoundLayout;
        this.D = typedArrayObtainStyledAttributes.getBoolean(48, true);
        setHint(typedArrayObtainStyledAttributes.getText(4));
        this.f12185y0 = typedArrayObtainStyledAttributes.getBoolean(47, true);
        this.f12183x0 = typedArrayObtainStyledAttributes.getBoolean(42, true);
        if (typedArrayObtainStyledAttributes.hasValue(6)) {
            setMinEms(typedArrayObtainStyledAttributes.getInt(6, -1));
        } else if (typedArrayObtainStyledAttributes.hasValue(3)) {
            setMinWidth(typedArrayObtainStyledAttributes.getDimensionPixelSize(3, -1));
        }
        if (typedArrayObtainStyledAttributes.hasValue(5)) {
            setMaxEms(typedArrayObtainStyledAttributes.getInt(5, -1));
        } else if (typedArrayObtainStyledAttributes.hasValue(2)) {
            setMaxWidth(typedArrayObtainStyledAttributes.getDimensionPixelSize(2, -1));
        }
        this.M = l9.k.c(context2, attributeSet, studio.scillarium.ottnavigator.R.attr.textInputStyle, studio.scillarium.ottnavigator.R.style.Widget_Design_TextInputLayout).a();
        this.O = context2.getResources().getDimensionPixelOffset(studio.scillarium.ottnavigator.R.dimen.mtrl_textinput_box_label_cutout_padding);
        this.Q = typedArrayObtainStyledAttributes.getDimensionPixelOffset(9, 0);
        this.f12145d = getResources().getDimensionPixelSize(studio.scillarium.ottnavigator.R.dimen.m3_multiline_hint_filled_text_extra_space);
        this.S = typedArrayObtainStyledAttributes.getDimensionPixelSize(16, context2.getResources().getDimensionPixelSize(studio.scillarium.ottnavigator.R.dimen.mtrl_textinput_box_stroke_width_default));
        this.T = typedArrayObtainStyledAttributes.getDimensionPixelSize(17, context2.getResources().getDimensionPixelSize(studio.scillarium.ottnavigator.R.dimen.mtrl_textinput_box_stroke_width_focused));
        this.R = this.S;
        float dimension = typedArrayObtainStyledAttributes.getDimension(13, -1.0f);
        float dimension2 = typedArrayObtainStyledAttributes.getDimension(12, -1.0f);
        float dimension3 = typedArrayObtainStyledAttributes.getDimension(10, -1.0f);
        float dimension4 = typedArrayObtainStyledAttributes.getDimension(11, -1.0f);
        l9.k.a aVarG = this.M.g();
        if (dimension >= 0.0f) {
            aVarG.f27588e = new l9.a(dimension);
        }
        if (dimension2 >= 0.0f) {
            aVarG.f27589f = new l9.a(dimension2);
        }
        if (dimension3 >= 0.0f) {
            aVarG.f27590g = new l9.a(dimension3);
        }
        if (dimension4 >= 0.0f) {
            aVarG.f27591h = new l9.a(dimension4);
        }
        this.M = aVarG.a();
        ColorStateList colorStateListB = i9.c.b(context2, q0Var, 7);
        if (colorStateListB != null) {
            int defaultColor = colorStateListB.getDefaultColor();
            this.f12168p0 = defaultColor;
            this.V = defaultColor;
            if (colorStateListB.isStateful()) {
                this.f12170q0 = colorStateListB.getColorForState(new int[]{-16842910}, -1);
                this.f12172r0 = colorStateListB.getColorForState(new int[]{R.attr.state_focused, R.attr.state_enabled}, -1);
                this.f12174s0 = colorStateListB.getColorForState(new int[]{R.attr.state_hovered, R.attr.state_enabled}, -1);
            } else {
                this.f12172r0 = this.f12168p0;
                ColorStateList colorStateListC = j0.a.c(studio.scillarium.ottnavigator.R.color.mtrl_filled_background_color, context2);
                this.f12170q0 = colorStateListC.getColorForState(new int[]{-16842910}, -1);
                this.f12174s0 = colorStateListC.getColorForState(new int[]{R.attr.state_hovered}, -1);
            }
        } else {
            this.V = 0;
            this.f12168p0 = 0;
            this.f12170q0 = 0;
            this.f12172r0 = 0;
            this.f12174s0 = 0;
        }
        if (typedArrayObtainStyledAttributes.hasValue(1)) {
            ColorStateList colorStateListA = q0Var.a(1);
            this.f12159k0 = colorStateListA;
            this.f12157j0 = colorStateListA;
        }
        ColorStateList colorStateListB2 = i9.c.b(context2, q0Var, 14);
        this.f12165n0 = typedArrayObtainStyledAttributes.getColor(14, 0);
        this.f12161l0 = j0.a.b(studio.scillarium.ottnavigator.R.color.mtrl_textinput_default_box_stroke_color, context2);
        this.f12176t0 = j0.a.b(studio.scillarium.ottnavigator.R.color.mtrl_textinput_disabled_color, context2);
        this.f12163m0 = j0.a.b(studio.scillarium.ottnavigator.R.color.mtrl_textinput_hovered_box_stroke_color, context2);
        if (colorStateListB2 != null) {
            setBoxStrokeColorStateList(colorStateListB2);
        }
        if (typedArrayObtainStyledAttributes.hasValue(15)) {
            setBoxStrokeErrorColor(i9.c.b(context2, q0Var, 15));
        }
        if (typedArrayObtainStyledAttributes.getResourceId(50, -1) != -1) {
            setHintTextAppearance(typedArrayObtainStyledAttributes.getResourceId(50, 0));
        }
        this.B = q0Var.a(24);
        this.C = q0Var.a(25);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(40, 0);
        CharSequence text = typedArrayObtainStyledAttributes.getText(35);
        int i10 = typedArrayObtainStyledAttributes.getInt(34, 1);
        boolean z10 = typedArrayObtainStyledAttributes.getBoolean(36, false);
        int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(45, 0);
        boolean z11 = typedArrayObtainStyledAttributes.getBoolean(44, false);
        CharSequence text2 = typedArrayObtainStyledAttributes.getText(43);
        int resourceId3 = typedArrayObtainStyledAttributes.getResourceId(58, 0);
        CharSequence text3 = typedArrayObtainStyledAttributes.getText(57);
        boolean z12 = typedArrayObtainStyledAttributes.getBoolean(18, false);
        setCounterMaxLength(typedArrayObtainStyledAttributes.getInt(19, -1));
        this.f12171r = typedArrayObtainStyledAttributes.getResourceId(22, 0);
        this.f12169q = typedArrayObtainStyledAttributes.getResourceId(20, 0);
        setBoxBackgroundMode(typedArrayObtainStyledAttributes.getInt(8, 0));
        setErrorContentDescription(text);
        setErrorAccessibilityLiveRegion(i10);
        setCounterOverflowTextAppearance(this.f12169q);
        setHelperTextTextAppearance(resourceId2);
        setErrorTextAppearance(resourceId);
        setCounterTextAppearance(this.f12171r);
        setPlaceholderText(text3);
        setPlaceholderTextAppearance(resourceId3);
        if (typedArrayObtainStyledAttributes.hasValue(41)) {
            setErrorTextColor(q0Var.a(41));
        }
        if (typedArrayObtainStyledAttributes.hasValue(46)) {
            setHelperTextColor(q0Var.a(46));
        }
        if (typedArrayObtainStyledAttributes.hasValue(51)) {
            setHintTextColor(q0Var.a(51));
        }
        if (typedArrayObtainStyledAttributes.hasValue(23)) {
            setCounterTextColor(q0Var.a(23));
        }
        if (typedArrayObtainStyledAttributes.hasValue(21)) {
            setCounterOverflowTextColor(q0Var.a(21));
        }
        if (typedArrayObtainStyledAttributes.hasValue(59)) {
            setPlaceholderTextColor(q0Var.a(59));
        }
        EndCompoundLayout endCompoundLayout = new EndCompoundLayout(this, q0Var);
        this.f12143c = endCompoundLayout;
        boolean z13 = typedArrayObtainStyledAttributes.getBoolean(0, true);
        setHintMaxLines(typedArrayObtainStyledAttributes.getInt(49, 1));
        q0Var.f();
        setImportantForAccessibility(2);
        if (Build.VERSION.SDK_INT >= 26) {
            setImportantForAutofill(1);
        }
        frameLayout.addView(startCompoundLayout);
        frameLayout.addView(endCompoundLayout);
        addView(frameLayout);
        setEnabled(z13);
        setHelperTextEnabled(z11);
        setErrorEnabled(z10);
        setCounterEnabled(z12);
        setHelperText(text2);
    }

    private Drawable getEditTextBoxBackground() {
        EditText editText = this.f12147e;
        if (!(editText instanceof AutoCompleteTextView) || editText.getInputType() != 0) {
            return this.G;
        }
        int iD = ah.a.d(studio.scillarium.ottnavigator.R.attr.colorControlHighlight, this.f12147e);
        int i10 = this.P;
        int[][] iArr = D0;
        if (i10 != 2) {
            if (i10 != 1) {
                return null;
            }
            l9.h hVar = this.G;
            int i11 = this.V;
            return new RippleDrawable(new ColorStateList(iArr, new int[]{ah.a.g(iD, 0.1f, i11), i11}), hVar, hVar);
        }
        Context context = getContext();
        l9.h hVar2 = this.G;
        TypedValue typedValueC = i9.b.c(context, studio.scillarium.ottnavigator.R.attr.colorSurface, "TextInputLayout");
        int i12 = typedValueC.resourceId;
        int iB = i12 != 0 ? j0.a.b(i12, context) : typedValueC.data;
        l9.h hVar3 = new l9.h(hVar2.f27530b.f27555a);
        int iG = ah.a.g(iD, 0.1f, iB);
        hVar3.o(new ColorStateList(iArr, new int[]{iG, 0}));
        hVar3.setTint(iB);
        ColorStateList colorStateList = new ColorStateList(iArr, new int[]{iG, iB});
        l9.h hVar4 = new l9.h(hVar2.f27530b.f27555a);
        hVar4.setTint(-1);
        return new LayerDrawable(new Drawable[]{new RippleDrawable(colorStateList, hVar3, hVar4), hVar2});
    }

    private Drawable getOrCreateFilledDropDownMenuBackground() {
        if (this.I == null) {
            StateListDrawable stateListDrawable = new StateListDrawable();
            this.I = stateListDrawable;
            stateListDrawable.addState(new int[]{R.attr.state_above_anchor}, getOrCreateOutlinedDropDownMenuBackground());
            this.I.addState(new int[0], h(false));
        }
        return this.I;
    }

    private Drawable getOrCreateOutlinedDropDownMenuBackground() {
        if (this.H == null) {
            this.H = h(true);
        }
        return this.H;
    }

    public static void m(ViewGroup viewGroup, boolean z10) {
        int childCount = viewGroup.getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            View childAt = viewGroup.getChildAt(i10);
            childAt.setEnabled(z10);
            if (childAt instanceof ViewGroup) {
                m((ViewGroup) childAt, z10);
            }
        }
    }

    private void setEditText(EditText editText) {
        if (this.f12147e != null) {
            throw new IllegalArgumentException("We already have an EditText, can only have one");
        }
        if (getEndIconMode() != 3 && !(editText instanceof TextInputEditText)) {
            Log.i("TextInputLayout", "EditText added is not a TextInputEditText. Please switch to using that class instead.");
        }
        this.f12147e = editText;
        int i10 = this.f12151g;
        if (i10 != -1) {
            setMinEms(i10);
        } else {
            setMinWidth(this.f12155i);
        }
        int i11 = this.f12153h;
        if (i11 != -1) {
            setMaxEms(i11);
        } else {
            setMaxWidth(this.j);
        }
        this.J = false;
        k();
        setTextInputAccessibilityDelegate(new e(this));
        Typeface typeface = this.f12147e.getTypeface();
        d9.c cVar = this.f12181w0;
        boolean zM = cVar.m(typeface);
        boolean zN = cVar.n(typeface);
        if (zM || zN) {
            cVar.j(false);
        }
        float textSize = this.f12147e.getTextSize();
        if (cVar.f21604h != textSize) {
            cVar.f21604h = textSize;
            cVar.j(false);
        }
        float letterSpacing = this.f12147e.getLetterSpacing();
        if (cVar.X != letterSpacing) {
            cVar.X = letterSpacing;
            cVar.j(false);
        }
        int gravity = this.f12147e.getGravity();
        int i12 = (gravity & (-113)) | 48;
        if (cVar.f21602g != i12) {
            cVar.f21602g = i12;
            cVar.j(false);
        }
        if (cVar.f21600f != gravity) {
            cVar.f21600f = gravity;
            cVar.j(false);
        }
        this.f12177u0 = editText.getMinimumHeight();
        this.f12147e.addTextChangedListener(new a(editText));
        if (this.f12157j0 == null) {
            this.f12157j0 = this.f12147e.getHintTextColors();
        }
        if (this.D) {
            if (TextUtils.isEmpty(this.E)) {
                CharSequence hint = this.f12147e.getHint();
                this.f12149f = hint;
                setHint(hint);
                this.f12147e.setHint((CharSequence) null);
            }
            this.F = true;
        }
        if (Build.VERSION.SDK_INT >= 29) {
            r();
        }
        if (this.f12167p != null) {
            p(this.f12147e.getText());
        }
        t();
        this.f12158k.b();
        this.f12141b.bringToFront();
        EndCompoundLayout endCompoundLayout = this.f12143c;
        endCompoundLayout.bringToFront();
        Iterator<g> it = this.f12150f0.iterator();
        while (it.hasNext()) {
            it.next().a(this);
        }
        endCompoundLayout.m();
        if (!isEnabled()) {
            editText.setEnabled(false);
        }
        w(false, true);
    }

    private void setHintInternal(CharSequence charSequence) {
        if (TextUtils.equals(charSequence, this.E)) {
            return;
        }
        this.E = charSequence;
        d9.c cVar = this.f12181w0;
        if (charSequence == null || !TextUtils.equals(cVar.B, charSequence)) {
            cVar.B = charSequence;
            cVar.C = null;
            cVar.j(false);
        }
        if (this.f12179v0) {
            return;
        }
        l();
    }

    private void setPlaceholderTextEnabled(boolean z10) {
        if (this.f12175t == z10) {
            return;
        }
        if (z10) {
            AppCompatTextView appCompatTextView = this.u;
            if (appCompatTextView != null) {
                this.f12139a.addView(appCompatTextView);
                this.u.setVisibility(0);
            }
        } else {
            AppCompatTextView appCompatTextView2 = this.u;
            if (appCompatTextView2 != null) {
                appCompatTextView2.setVisibility(8);
            }
            this.u = null;
        }
        this.f12175t = z10;
    }

    public final void a() {
        if (this.f12147e == null || this.P != 1) {
            return;
        }
        if (getHintMaxLines() != 1) {
            EditText editText = this.f12147e;
            editText.setPaddingRelative(editText.getPaddingStart(), (int) (this.f12181w0.f() + this.f12145d), this.f12147e.getPaddingEnd(), getResources().getDimensionPixelSize(studio.scillarium.ottnavigator.R.dimen.material_filled_edittext_font_1_3_padding_bottom));
        } else if (getContext().getResources().getConfiguration().fontScale >= 2.0f) {
            EditText editText2 = this.f12147e;
            editText2.setPaddingRelative(editText2.getPaddingStart(), getResources().getDimensionPixelSize(studio.scillarium.ottnavigator.R.dimen.material_filled_edittext_font_2_0_padding_top), this.f12147e.getPaddingEnd(), getResources().getDimensionPixelSize(studio.scillarium.ottnavigator.R.dimen.material_filled_edittext_font_2_0_padding_bottom));
        } else if (i9.c.f(getContext())) {
            EditText editText3 = this.f12147e;
            editText3.setPaddingRelative(editText3.getPaddingStart(), getResources().getDimensionPixelSize(studio.scillarium.ottnavigator.R.dimen.material_filled_edittext_font_1_3_padding_top), this.f12147e.getPaddingEnd(), getResources().getDimensionPixelSize(studio.scillarium.ottnavigator.R.dimen.material_filled_edittext_font_1_3_padding_bottom));
        }
    }

    @Override // android.view.ViewGroup
    public final void addView(View view, int i10, ViewGroup.LayoutParams layoutParams) {
        if (!(view instanceof EditText)) {
            super.addView(view, i10, layoutParams);
            return;
        }
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(layoutParams);
        layoutParams2.gravity = (layoutParams2.gravity & (-113)) | 16;
        FrameLayout frameLayout = this.f12139a;
        frameLayout.addView(view, layoutParams2);
        frameLayout.setLayoutParams(layoutParams);
        v();
        setEditText((EditText) view);
    }

    public final void b(float f10) {
        d9.c cVar = this.f12181w0;
        if (cVar.f21592b == f10) {
            return;
        }
        if (this.f12187z0 == null) {
            ValueAnimator valueAnimator = new ValueAnimator();
            this.f12187z0 = valueAnimator;
            valueAnimator.setInterpolator(f9.c.d(getContext(), studio.scillarium.ottnavigator.R.attr.motionEasingEmphasizedInterpolator, o8.a.f29733b));
            this.f12187z0.setDuration(f9.c.c(getContext(), studio.scillarium.ottnavigator.R.attr.motionDurationMedium4, 167));
            this.f12187z0.addUpdateListener(new d());
        }
        this.f12187z0.setFloatValues(cVar.f21592b, f10);
        this.f12187z0.start();
    }

    public final void c() {
        int i10;
        int i11;
        l9.h hVar = this.G;
        if (hVar == null) {
            return;
        }
        l9.k kVar = hVar.f27530b.f27555a;
        l9.k kVar2 = this.M;
        if (kVar != kVar2) {
            hVar.setShapeAppearanceModel(kVar2);
        }
        if (this.P == 2 && (i10 = this.R) > -1 && (i11 = this.U) != 0) {
            l9.h hVar2 = this.G;
            hVar2.f27530b.f27564k = i10;
            hVar2.invalidateSelf();
            ColorStateList colorStateListValueOf = ColorStateList.valueOf(i11);
            l9.h.c cVar = hVar2.f27530b;
            if (cVar.f27559e != colorStateListValueOf) {
                cVar.f27559e = colorStateListValueOf;
                hVar2.onStateChange(hVar2.getState());
            }
        }
        int iG = this.V;
        if (this.P == 1) {
            iG = l0.a.g(this.V, ah.a.e(getContext(), studio.scillarium.ottnavigator.R.attr.colorSurface, 0));
        }
        this.V = iG;
        this.G.o(ColorStateList.valueOf(iG));
        l9.h hVar3 = this.K;
        if (hVar3 != null && this.L != null) {
            if (this.R > -1 && this.U != 0) {
                hVar3.o(this.f12147e.isFocused() ? ColorStateList.valueOf(this.f12161l0) : ColorStateList.valueOf(this.U));
                this.L.o(ColorStateList.valueOf(this.U));
            }
            invalidate();
        }
        u();
    }

    public final Rect d(Rect rect) {
        if (this.f12147e == null) {
            throw new IllegalStateException();
        }
        boolean z10 = getLayoutDirection() == 1;
        int i10 = rect.bottom;
        Rect rect2 = this.f12140a0;
        rect2.bottom = i10;
        int i11 = this.P;
        if (i11 == 1) {
            rect2.left = i(rect.left, z10);
            rect2.top = rect.top + this.Q;
            rect2.right = j(rect.right, z10);
            return rect2;
        }
        if (i11 != 2) {
            rect2.left = i(rect.left, z10);
            rect2.top = getPaddingTop();
            rect2.right = j(rect.right, z10);
            return rect2;
        }
        rect2.left = this.f12147e.getPaddingLeft() + rect.left;
        rect2.top = rect.top - e();
        rect2.right = rect.right - this.f12147e.getPaddingRight();
        return rect2;
    }

    @Override // android.view.ViewGroup, android.view.View
    @TargetApi(26)
    public final void dispatchProvideAutofillStructure(ViewStructure viewStructure, int i10) {
        EditText editText = this.f12147e;
        if (editText == null) {
            super.dispatchProvideAutofillStructure(viewStructure, i10);
            return;
        }
        if (this.f12149f != null) {
            boolean z10 = this.F;
            this.F = false;
            CharSequence hint = editText.getHint();
            this.f12147e.setHint(this.f12149f);
            try {
                super.dispatchProvideAutofillStructure(viewStructure, i10);
                return;
            } finally {
                this.f12147e.setHint(hint);
                this.F = z10;
            }
        }
        viewStructure.setAutofillId(getAutofillId());
        onProvideAutofillStructure(viewStructure, i10);
        onProvideAutofillVirtualStructure(viewStructure, i10);
        FrameLayout frameLayout = this.f12139a;
        viewStructure.setChildCount(frameLayout.getChildCount());
        for (int i11 = 0; i11 < frameLayout.getChildCount(); i11++) {
            View childAt = frameLayout.getChildAt(i11);
            ViewStructure viewStructureNewChild = viewStructure.newChild(i11);
            childAt.dispatchProvideAutofillStructure(viewStructureNewChild, i10);
            if (childAt == this.f12147e) {
                viewStructureNewChild.setHint(getHint());
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void dispatchRestoreInstanceState(SparseArray<Parcelable> sparseArray) {
        this.B0 = true;
        super.dispatchRestoreInstanceState(sparseArray);
        this.B0 = false;
    }

    @Override // android.view.View
    public final void draw(Canvas canvas) {
        l9.h hVar;
        Canvas canvas2 = canvas;
        super.draw(canvas);
        boolean z10 = this.D;
        d9.c cVar = this.f12181w0;
        if (z10) {
            TextPaint textPaint = cVar.O;
            RectF rectF = cVar.f21598e;
            int iSave = canvas2.save();
            if (cVar.C != null && rectF.width() > 0.0f && rectF.height() > 0.0f) {
                textPaint.setTextSize(cVar.G);
                float f10 = cVar.f21616q;
                float f11 = cVar.f21617r;
                float f12 = cVar.F;
                if (f12 != 1.0f) {
                    canvas2.scale(f12, f12, f10, f11);
                }
                if ((cVar.f21599e0 > 1 || cVar.f21601f0 > 1) && !cVar.D && cVar.p()) {
                    float lineStart = cVar.f21616q - cVar.Z.getLineStart(0);
                    int alpha = textPaint.getAlpha();
                    canvas2.translate(lineStart, f11);
                    float f13 = alpha;
                    textPaint.setAlpha((int) (cVar.f21595c0 * f13));
                    int i10 = Build.VERSION.SDK_INT;
                    if (i10 >= 31) {
                        float f14 = cVar.H;
                        float f15 = cVar.I;
                        float f16 = cVar.J;
                        int i11 = cVar.K;
                        textPaint.setShadowLayer(f14, f15, f16, l0.a.i(i11, (textPaint.getAlpha() * Color.alpha(i11)) / SnappyFramed.STREAM_IDENTIFIER_FLAG));
                    }
                    cVar.Z.draw(canvas2);
                    textPaint.setAlpha((int) (cVar.f21593b0 * f13));
                    if (i10 >= 31) {
                        float f17 = cVar.H;
                        float f18 = cVar.I;
                        float f19 = cVar.J;
                        int i12 = cVar.K;
                        textPaint.setShadowLayer(f17, f18, f19, l0.a.i(i12, (Color.alpha(i12) * textPaint.getAlpha()) / SnappyFramed.STREAM_IDENTIFIER_FLAG));
                    }
                    int lineBaseline = cVar.Z.getLineBaseline(0);
                    CharSequence charSequence = cVar.f21597d0;
                    float f20 = lineBaseline;
                    canvas2.drawText(charSequence, 0, charSequence.length(), 0.0f, f20, textPaint);
                    if (i10 >= 31) {
                        textPaint.setShadowLayer(cVar.H, cVar.I, cVar.J, cVar.K);
                    }
                    String strTrim = cVar.f21597d0.toString().trim();
                    if (strTrim.endsWith("…")) {
                        strTrim = z.d(1, 0, strTrim);
                    }
                    String str = strTrim;
                    textPaint.setAlpha(alpha);
                    canvas2 = canvas;
                    canvas2.drawText(str, 0, Math.min(cVar.Z.getLineEnd(0), str.length()), 0.0f, f20, (Paint) textPaint);
                } else {
                    canvas2.translate(f10, f11);
                    cVar.Z.draw(canvas2);
                }
                canvas2.restoreToCount(iSave);
            }
        }
        if (this.L == null || (hVar = this.K) == null) {
            return;
        }
        hVar.draw(canvas2);
        if (this.f12147e.isFocused()) {
            Rect bounds = this.L.getBounds();
            Rect bounds2 = this.K.getBounds();
            float f21 = cVar.f21592b;
            int iCenterX = bounds2.centerX();
            bounds.left = o8.a.c(iCenterX, f21, bounds2.left);
            bounds.right = o8.a.c(iCenterX, f21, bounds2.right);
            this.L.draw(canvas2);
        }
    }

    /* JADX WARN: Code duplicated, block: B:16:0x002f  */
    @Override // android.view.ViewGroup, android.view.View
    public final void drawableStateChanged() {
        boolean z10;
        ColorStateList colorStateList;
        if (this.A0) {
            return;
        }
        this.A0 = true;
        super.drawableStateChanged();
        int[] drawableState = getDrawableState();
        d9.c cVar = this.f12181w0;
        if (cVar != null) {
            cVar.M = drawableState;
            ColorStateList colorStateList2 = cVar.f21609k;
            if ((colorStateList2 == null || !colorStateList2.isStateful()) && ((colorStateList = cVar.j) == null || !colorStateList.isStateful())) {
                z10 = false;
            } else {
                cVar.j(false);
                z10 = true;
            }
        } else {
            z10 = false;
        }
        if (this.f12147e != null) {
            w(isLaidOut() && isEnabled(), false);
        }
        t();
        z();
        if (z10) {
            invalidate();
        }
        this.A0 = false;
    }

    public final int e() {
        if (this.D) {
            int i10 = this.P;
            d9.c cVar = this.f12181w0;
            if (i10 == 0) {
                return (int) cVar.f();
            }
            if (i10 == 2) {
                if (getHintMaxLines() == 1) {
                    return (int) (cVar.f() / 2.0f);
                }
                float f10 = cVar.f();
                TextPaint textPaint = cVar.P;
                textPaint.setTextSize(cVar.f21606i);
                textPaint.setTypeface(cVar.f21618s);
                textPaint.setLetterSpacing(cVar.W);
                return Math.max(0, (int) (f10 - ((-textPaint.ascent()) / 2.0f)));
            }
        }
        return 0;
    }

    public final androidx.transition.d f() {
        androidx.transition.d dVar = new androidx.transition.d();
        dVar.f4116c = f9.c.c(getContext(), studio.scillarium.ottnavigator.R.attr.motionDurationShort2, 87);
        dVar.f4117d = f9.c.d(getContext(), studio.scillarium.ottnavigator.R.attr.motionEasingLinearInterpolator, o8.a.f29732a);
        return dVar;
    }

    public final boolean g() {
        return this.D && !TextUtils.isEmpty(this.E) && (this.G instanceof i);
    }

    @Override // android.widget.LinearLayout, android.view.View
    public int getBaseline() {
        EditText editText = this.f12147e;
        if (editText == null) {
            return super.getBaseline();
        }
        return e() + getPaddingTop() + editText.getBaseline();
    }

    public l9.h getBoxBackground() {
        int i10 = this.P;
        if (i10 == 1 || i10 == 2) {
            return this.G;
        }
        throw new IllegalStateException();
    }

    public int getBoxBackgroundColor() {
        return this.V;
    }

    public int getBoxBackgroundMode() {
        return this.P;
    }

    public int getBoxCollapsedPaddingTop() {
        return this.Q;
    }

    public float getBoxCornerRadiusBottomEnd() {
        int layoutDirection = getLayoutDirection();
        RectF rectF = this.f12142b0;
        return layoutDirection == 1 ? this.M.f27580h.a(rectF) : this.M.f27579g.a(rectF);
    }

    public float getBoxCornerRadiusBottomStart() {
        int layoutDirection = getLayoutDirection();
        RectF rectF = this.f12142b0;
        return layoutDirection == 1 ? this.M.f27579g.a(rectF) : this.M.f27580h.a(rectF);
    }

    public float getBoxCornerRadiusTopEnd() {
        int layoutDirection = getLayoutDirection();
        RectF rectF = this.f12142b0;
        return layoutDirection == 1 ? this.M.f27577e.a(rectF) : this.M.f27578f.a(rectF);
    }

    public float getBoxCornerRadiusTopStart() {
        int layoutDirection = getLayoutDirection();
        RectF rectF = this.f12142b0;
        return layoutDirection == 1 ? this.M.f27578f.a(rectF) : this.M.f27577e.a(rectF);
    }

    public int getBoxStrokeColor() {
        return this.f12165n0;
    }

    public ColorStateList getBoxStrokeErrorColor() {
        return this.o0;
    }

    public int getBoxStrokeWidth() {
        return this.S;
    }

    public int getBoxStrokeWidthFocused() {
        return this.T;
    }

    public int getCounterMaxLength() {
        return this.f12162m;
    }

    public CharSequence getCounterOverflowDescription() {
        AppCompatTextView appCompatTextView;
        if (this.f12160l && this.f12164n && (appCompatTextView = this.f12167p) != null) {
            return appCompatTextView.getContentDescription();
        }
        return null;
    }

    public ColorStateList getCounterOverflowTextColor() {
        return this.A;
    }

    public ColorStateList getCounterTextColor() {
        return this.f12186z;
    }

    public ColorStateList getCursorColor() {
        return this.B;
    }

    public ColorStateList getCursorErrorColor() {
        return this.C;
    }

    public ColorStateList getDefaultHintTextColor() {
        return this.f12157j0;
    }

    public EditText getEditText() {
        return this.f12147e;
    }

    public CharSequence getEndIconContentDescription() {
        return this.f12143c.f12097g.getContentDescription();
    }

    public Drawable getEndIconDrawable() {
        return this.f12143c.f12097g.getDrawable();
    }

    public int getEndIconMinSize() {
        return this.f12143c.f12102m;
    }

    public int getEndIconMode() {
        return this.f12143c.f12099i;
    }

    public ImageView.ScaleType getEndIconScaleType() {
        return this.f12143c.f12103n;
    }

    public CheckableImageButton getEndIconView() {
        return this.f12143c.f12097g;
    }

    public CharSequence getError() {
        s sVar = this.f12158k;
        if (sVar.f12251q) {
            return sVar.f12250p;
        }
        return null;
    }

    public int getErrorAccessibilityLiveRegion() {
        return this.f12158k.f12254t;
    }

    public CharSequence getErrorContentDescription() {
        return this.f12158k.f12253s;
    }

    public int getErrorCurrentTextColors() {
        AppCompatTextView appCompatTextView = this.f12158k.f12252r;
        if (appCompatTextView != null) {
            return appCompatTextView.getCurrentTextColor();
        }
        return -1;
    }

    public Drawable getErrorIconDrawable() {
        return this.f12143c.f12093c.getDrawable();
    }

    public CharSequence getHelperText() {
        s sVar = this.f12158k;
        if (sVar.f12257x) {
            return sVar.f12256w;
        }
        return null;
    }

    public int getHelperTextCurrentTextColor() {
        AppCompatTextView appCompatTextView = this.f12158k.f12258y;
        if (appCompatTextView != null) {
            return appCompatTextView.getCurrentTextColor();
        }
        return -1;
    }

    public CharSequence getHint() {
        if (this.D) {
            return this.E;
        }
        return null;
    }

    public final float getHintCollapsedTextHeight() {
        return this.f12181w0.f();
    }

    public final int getHintCurrentCollapsedTextColor() {
        d9.c cVar = this.f12181w0;
        return cVar.g(cVar.f21609k);
    }

    public int getHintMaxLines() {
        return this.f12181w0.f21599e0;
    }

    public ColorStateList getHintTextColor() {
        return this.f12159k0;
    }

    public f getLengthCounter() {
        return this.f12166o;
    }

    public int getMaxEms() {
        return this.f12153h;
    }

    public int getMaxWidth() {
        return this.j;
    }

    public int getMinEms() {
        return this.f12151g;
    }

    public int getMinWidth() {
        return this.f12155i;
    }

    @Deprecated
    public CharSequence getPasswordVisibilityToggleContentDescription() {
        return this.f12143c.f12097g.getContentDescription();
    }

    @Deprecated
    public Drawable getPasswordVisibilityToggleDrawable() {
        return this.f12143c.f12097g.getDrawable();
    }

    public CharSequence getPlaceholderText() {
        if (this.f12175t) {
            return this.f12173s;
        }
        return null;
    }

    public int getPlaceholderTextAppearance() {
        return this.f12180w;
    }

    public ColorStateList getPlaceholderTextColor() {
        return this.f12178v;
    }

    public CharSequence getPrefixText() {
        return this.f12141b.f12130c;
    }

    public ColorStateList getPrefixTextColor() {
        return this.f12141b.f12129b.getTextColors();
    }

    public TextView getPrefixTextView() {
        return this.f12141b.f12129b;
    }

    public l9.k getShapeAppearanceModel() {
        return this.M;
    }

    public CharSequence getStartIconContentDescription() {
        return this.f12141b.f12131d.getContentDescription();
    }

    public Drawable getStartIconDrawable() {
        return this.f12141b.f12131d.getDrawable();
    }

    public int getStartIconMinSize() {
        return this.f12141b.f12134g;
    }

    public ImageView.ScaleType getStartIconScaleType() {
        return this.f12141b.f12135h;
    }

    public CharSequence getSuffixText() {
        return this.f12143c.f12105p;
    }

    public ColorStateList getSuffixTextColor() {
        return this.f12143c.f12106q.getTextColors();
    }

    public TextView getSuffixTextView() {
        return this.f12143c.f12106q;
    }

    public Typeface getTypeface() {
        return this.f12144c0;
    }

    public final l9.h h(boolean z10) {
        float dimensionPixelOffset = getResources().getDimensionPixelOffset(studio.scillarium.ottnavigator.R.dimen.mtrl_shape_corner_size_small_component);
        float f10 = z10 ? dimensionPixelOffset : 0.0f;
        EditText editText = this.f12147e;
        float popupElevation = editText instanceof MaterialAutoCompleteTextView ? ((MaterialAutoCompleteTextView) editText).getPopupElevation() : getResources().getDimensionPixelOffset(studio.scillarium.ottnavigator.R.dimen.m3_comp_outlined_autocomplete_menu_container_elevation);
        int dimensionPixelOffset2 = getResources().getDimensionPixelOffset(studio.scillarium.ottnavigator.R.dimen.mtrl_exposed_dropdown_menu_popup_vertical_padding);
        l9.j jVar = new l9.j();
        l9.j jVar2 = new l9.j();
        l9.j jVar3 = new l9.j();
        l9.j jVar4 = new l9.j();
        l9.f fVar = new l9.f();
        l9.f fVar2 = new l9.f();
        l9.f fVar3 = new l9.f();
        l9.f fVar4 = new l9.f();
        l9.a aVar = new l9.a(f10);
        l9.a aVar2 = new l9.a(f10);
        l9.a aVar3 = new l9.a(dimensionPixelOffset);
        l9.a aVar4 = new l9.a(dimensionPixelOffset);
        l9.k kVar = new l9.k();
        kVar.f27573a = jVar;
        kVar.f27574b = jVar2;
        kVar.f27575c = jVar3;
        kVar.f27576d = jVar4;
        kVar.f27577e = aVar;
        kVar.f27578f = aVar2;
        kVar.f27579g = aVar4;
        kVar.f27580h = aVar3;
        kVar.f27581i = fVar;
        kVar.j = fVar2;
        kVar.f27582k = fVar3;
        kVar.f27583l = fVar4;
        EditText editText2 = this.f12147e;
        ColorStateList dropDownBackgroundTintList = editText2 instanceof MaterialAutoCompleteTextView ? ((MaterialAutoCompleteTextView) editText2).getDropDownBackgroundTintList() : null;
        Context context = getContext();
        if (dropDownBackgroundTintList == null) {
            Paint paint = l9.h.F;
            TypedValue typedValueC = i9.b.c(context, studio.scillarium.ottnavigator.R.attr.colorSurface, l9.h.class.getSimpleName());
            int i10 = typedValueC.resourceId;
            dropDownBackgroundTintList = ColorStateList.valueOf(i10 != 0 ? j0.a.b(i10, context) : typedValueC.data);
        }
        l9.h hVar = new l9.h();
        hVar.l(context);
        hVar.o(dropDownBackgroundTintList);
        hVar.n(popupElevation);
        hVar.setShapeAppearanceModel(kVar);
        l9.h.c cVar = hVar.f27530b;
        if (cVar.f27562h == null) {
            cVar.f27562h = new Rect();
        }
        hVar.f27530b.f27562h.set(0, dimensionPixelOffset2, 0, dimensionPixelOffset2);
        hVar.invalidateSelf();
        return hVar;
    }

    public final int i(int i10, boolean z10) {
        int iC;
        if (!z10 && getPrefixText() != null) {
            iC = this.f12141b.a();
        } else {
            if (!z10 || getSuffixText() == null) {
                return this.f12147e.getCompoundPaddingLeft() + i10;
            }
            iC = this.f12143c.c();
        }
        return i10 + iC;
    }

    public final int j(int i10, boolean z10) {
        int compoundPaddingRight;
        if (z10 || getSuffixText() == null) {
            compoundPaddingRight = (!z10 || getPrefixText() == null) ? this.f12147e.getCompoundPaddingRight() : this.f12141b.a();
        } else {
            compoundPaddingRight = this.f12143c.c();
        }
        return i10 - compoundPaddingRight;
    }

    public final void k() {
        int i10 = this.P;
        if (i10 == 0) {
            this.G = null;
            this.K = null;
            this.L = null;
        } else if (i10 == 1) {
            this.G = new l9.h(this.M);
            this.K = new l9.h();
            this.L = new l9.h();
        } else {
            if (i10 != 2) {
                throw new IllegalArgumentException(a0.g.c(new StringBuilder(), this.P, " is illegal; only @BoxBackgroundMode constants are supported."));
            }
            if (!this.D || (this.G instanceof i)) {
                this.G = new l9.h(this.M);
            } else {
                l9.k kVar = this.M;
                int i11 = i.I;
                if (kVar == null) {
                    kVar = new l9.k();
                }
                i.a aVar = new i.a(kVar, new RectF());
                i.b bVar = new i.b(aVar);
                bVar.H = aVar;
                this.G = bVar;
            }
            this.K = null;
            this.L = null;
        }
        u();
        z();
        if (this.P == 1) {
            if (getContext().getResources().getConfiguration().fontScale >= 2.0f) {
                this.Q = getResources().getDimensionPixelSize(studio.scillarium.ottnavigator.R.dimen.material_font_2_0_box_collapsed_padding_top);
            } else if (i9.c.f(getContext())) {
                this.Q = getResources().getDimensionPixelSize(studio.scillarium.ottnavigator.R.dimen.material_font_1_3_box_collapsed_padding_top);
            }
        }
        a();
        if (this.P != 0) {
            v();
        }
        EditText editText = this.f12147e;
        if (editText instanceof AutoCompleteTextView) {
            AutoCompleteTextView autoCompleteTextView = (AutoCompleteTextView) editText;
            if (autoCompleteTextView.getDropDownBackground() == null) {
                int i12 = this.P;
                if (i12 == 2) {
                    autoCompleteTextView.setDropDownBackgroundDrawable(getOrCreateOutlinedDropDownMenuBackground());
                } else if (i12 == 1) {
                    autoCompleteTextView.setDropDownBackgroundDrawable(getOrCreateFilledDropDownMenuBackground());
                }
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:44:0x008d  */
    /* JADX WARN: Code duplicated, block: B:51:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:52:0x00cc  */
    public final void l() {
        float f10;
        float f11;
        float f12;
        RectF rectF;
        float f13;
        float lineWidth;
        int i10;
        float f14;
        int i11;
        if (g()) {
            int width = this.f12147e.getWidth();
            int gravity = this.f12147e.getGravity();
            d9.c cVar = this.f12181w0;
            boolean zC = cVar.c(cVar.B);
            cVar.D = zC;
            Rect rect = cVar.f21596d;
            if (gravity != 17 && (gravity & 7) != 1) {
                if ((gravity & 8388613) == 8388613 || (gravity & 5) == 5) {
                    if (zC) {
                        i11 = rect.left;
                        f12 = i11;
                    } else {
                        f10 = rect.right;
                        f11 = cVar.f21591a0;
                    }
                } else if (zC) {
                    f10 = rect.right;
                    f11 = cVar.f21591a0;
                } else {
                    i11 = rect.left;
                    f12 = i11;
                }
                float fMax = Math.max(f12, rect.left);
                rectF = this.f12142b0;
                rectF.left = fMax;
                rectF.top = rect.top;
                if (gravity != 17 || (gravity & 7) == 1) {
                    f13 = (width / 2.0f) + (cVar.f21591a0 / 2.0f);
                } else if ((gravity & 8388613) == 8388613 || (gravity & 5) == 5) {
                    if (cVar.D) {
                        f14 = cVar.f21591a0;
                        f13 = f14 + fMax;
                    } else {
                        i10 = rect.right;
                        f13 = i10;
                    }
                } else if (cVar.D) {
                    i10 = rect.right;
                    f13 = i10;
                } else {
                    f14 = cVar.f21591a0;
                    f13 = f14 + fMax;
                }
                rectF.right = Math.min(f13, rect.right);
                rectF.bottom = cVar.f() + rect.top;
                if (cVar.Z != null && !cVar.p()) {
                    StaticLayout staticLayout = cVar.Z;
                    lineWidth = (cVar.f21606i / cVar.f21604h) * staticLayout.getLineWidth(staticLayout.getLineCount() - 1);
                    if (cVar.D) {
                        rectF.left = rectF.right - lineWidth;
                    } else {
                        rectF.right = rectF.left + lineWidth;
                    }
                }
                if (rectF.width() > 0.0f || rectF.height() <= 0.0f) {
                }
                float f15 = rectF.left;
                float f16 = this.O;
                rectF.left = f15 - f16;
                rectF.right += f16;
                rectF.offset(-getPaddingLeft(), ((-getPaddingTop()) - (rectF.height() / 2.0f)) + this.R);
                rectF.top = 0.0f;
                i iVar = (i) this.G;
                iVar.getClass();
                iVar.u(rectF.left, rectF.top, rectF.right, rectF.bottom);
                return;
            }
            f10 = width / 2.0f;
            f11 = cVar.f21591a0 / 2.0f;
            f12 = f10 - f11;
            float fMax2 = Math.max(f12, rect.left);
            rectF = this.f12142b0;
            rectF.left = fMax2;
            rectF.top = rect.top;
            if (gravity != 17) {
                f13 = (width / 2.0f) + (cVar.f21591a0 / 2.0f);
            } else {
                f13 = (width / 2.0f) + (cVar.f21591a0 / 2.0f);
            }
            rectF.right = Math.min(f13, rect.right);
            rectF.bottom = cVar.f() + rect.top;
            if (cVar.Z != null) {
                StaticLayout staticLayout2 = cVar.Z;
                lineWidth = (cVar.f21606i / cVar.f21604h) * staticLayout2.getLineWidth(staticLayout2.getLineCount() - 1);
                if (cVar.D) {
                    rectF.left = rectF.right - lineWidth;
                } else {
                    rectF.right = rectF.left + lineWidth;
                }
            }
            if (rectF.width() > 0.0f) {
            }
        }
    }

    public final void n(AppCompatTextView appCompatTextView, int i10) {
        try {
            w0.f.f(appCompatTextView, i10);
            if (Build.VERSION.SDK_INT < 23 || appCompatTextView.getTextColors().getDefaultColor() != -65281) {
                return;
            }
        } catch (Exception unused) {
        }
        w0.f.f(appCompatTextView, 2132017826);
        appCompatTextView.setTextColor(j0.a.b(studio.scillarium.ottnavigator.R.color.design_error, getContext()));
    }

    public final boolean o() {
        s sVar = this.f12158k;
        return (sVar.f12249o != 1 || sVar.f12252r == null || TextUtils.isEmpty(sVar.f12250p)) ? false : true;
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        this.f12181w0.i(configuration);
    }

    @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
    public final void onGlobalLayout() {
        int iMax;
        EndCompoundLayout endCompoundLayout = this.f12143c;
        endCompoundLayout.getViewTreeObserver().removeOnGlobalLayoutListener(this);
        boolean z10 = false;
        this.C0 = false;
        if (this.f12147e != null && this.f12147e.getMeasuredHeight() < (iMax = Math.max(endCompoundLayout.getMeasuredHeight(), this.f12141b.getMeasuredHeight()))) {
            this.f12147e.setMinimumHeight(iMax);
            z10 = true;
        }
        boolean zS = s();
        if (z10 || zS) {
            this.f12147e.post(new com.applovin.impl.adview.r(this, 7));
        }
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        float fDescent;
        int i14;
        int compoundPaddingTop;
        super.onLayout(z10, i10, i11, i12, i13);
        EditText editText = this.f12147e;
        if (editText != null) {
            Rect rect = this.W;
            d9.d.a(this, editText, rect);
            l9.h hVar = this.K;
            if (hVar != null) {
                int i15 = rect.bottom;
                hVar.setBounds(rect.left, i15 - this.S, rect.right, i15);
            }
            l9.h hVar2 = this.L;
            if (hVar2 != null) {
                int i16 = rect.bottom;
                hVar2.setBounds(rect.left, i16 - this.T, rect.right, i16);
            }
            if (this.D) {
                float textSize = this.f12147e.getTextSize();
                d9.c cVar = this.f12181w0;
                float f10 = cVar.f21604h;
                TextPaint textPaint = cVar.P;
                if (f10 != textSize) {
                    cVar.f21604h = textSize;
                    cVar.j(false);
                }
                int gravity = this.f12147e.getGravity();
                int i17 = (gravity & (-113)) | 48;
                if (cVar.f21602g != i17) {
                    cVar.f21602g = i17;
                    cVar.j(false);
                }
                if (cVar.f21600f != gravity) {
                    cVar.f21600f = gravity;
                    cVar.j(false);
                }
                Rect rectD = d(rect);
                int i18 = rectD.left;
                int i19 = rectD.top;
                int i20 = rectD.right;
                int i21 = rectD.bottom;
                Rect rect2 = cVar.f21596d;
                if (!d9.c.k(rect2, i18, i19, i20, i21)) {
                    rect2.set(i18, i19, i20, i21);
                    cVar.N = true;
                }
                if (this.f12147e == null) {
                    throw new IllegalStateException();
                }
                if (getHintMaxLines() == 1) {
                    textPaint.setTextSize(cVar.f21604h);
                    textPaint.setTypeface(cVar.f21620v);
                    textPaint.setLetterSpacing(cVar.X);
                    fDescent = -textPaint.ascent();
                } else {
                    textPaint.setTextSize(cVar.f21604h);
                    textPaint.setTypeface(cVar.f21620v);
                    textPaint.setLetterSpacing(cVar.X);
                    fDescent = cVar.f21611l * (textPaint.descent() + (-textPaint.ascent()));
                }
                int compoundPaddingLeft = this.f12147e.getCompoundPaddingLeft() + rect.left;
                Rect rect3 = this.f12140a0;
                rect3.left = compoundPaddingLeft;
                if (this.P != 1 || this.f12147e.getMinLines() > 1) {
                    if (this.P != 0 || getHintMaxLines() == 1) {
                        i14 = 0;
                    } else {
                        textPaint.setTextSize(cVar.f21604h);
                        textPaint.setTypeface(cVar.f21620v);
                        textPaint.setLetterSpacing(cVar.X);
                        i14 = (int) ((-textPaint.ascent()) / 2.0f);
                    }
                    compoundPaddingTop = (this.f12147e.getCompoundPaddingTop() + rect.top) - i14;
                } else {
                    compoundPaddingTop = (int) (rect.centerY() - (fDescent / 2.0f));
                }
                rect3.top = compoundPaddingTop;
                rect3.right = rect.right - this.f12147e.getCompoundPaddingRight();
                int compoundPaddingBottom = (this.P != 1 || this.f12147e.getMinLines() > 1) ? rect.bottom - this.f12147e.getCompoundPaddingBottom() : (int) (rect3.top + fDescent);
                rect3.bottom = compoundPaddingBottom;
                int i22 = rect3.left;
                int i23 = rect3.top;
                int i24 = rect3.right;
                Rect rect4 = cVar.f21594c;
                if (!d9.c.k(rect4, i22, i23, i24, compoundPaddingBottom) || true != cVar.f21610k0) {
                    rect4.set(i22, i23, i24, compoundPaddingBottom);
                    cVar.N = true;
                    cVar.f21610k0 = true;
                }
                cVar.j(false);
                if (!g() || this.f12179v0) {
                    return;
                }
                l();
            }
        }
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onMeasure(int i10, int i11) {
        float f10;
        EditText editText;
        super.onMeasure(i10, i11);
        boolean z10 = this.C0;
        EndCompoundLayout endCompoundLayout = this.f12143c;
        if (!z10) {
            endCompoundLayout.getViewTreeObserver().addOnGlobalLayoutListener(this);
            this.C0 = true;
        }
        if (this.u != null && (editText = this.f12147e) != null) {
            this.u.setGravity(editText.getGravity());
            this.u.setPadding(this.f12147e.getCompoundPaddingLeft(), this.f12147e.getCompoundPaddingTop(), this.f12147e.getCompoundPaddingRight(), this.f12147e.getCompoundPaddingBottom());
        }
        endCompoundLayout.m();
        if (getHintMaxLines() == 1) {
            return;
        }
        int measuredWidth = (this.f12147e.getMeasuredWidth() - this.f12147e.getCompoundPaddingLeft()) - this.f12147e.getCompoundPaddingRight();
        d9.c cVar = this.f12181w0;
        TextPaint textPaint = cVar.P;
        textPaint.setTextSize(cVar.f21606i);
        textPaint.setTypeface(cVar.f21618s);
        textPaint.setLetterSpacing(cVar.W);
        float f11 = measuredWidth;
        cVar.f21607i0 = cVar.e(cVar.f21601f0, textPaint, cVar.B, (cVar.f21606i / cVar.f21604h) * f11, cVar.D).getHeight();
        textPaint.setTextSize(cVar.f21604h);
        textPaint.setTypeface(cVar.f21620v);
        textPaint.setLetterSpacing(cVar.X);
        cVar.f21608j0 = cVar.e(cVar.f21599e0, textPaint, cVar.B, f11, cVar.D).getHeight();
        EditText editText2 = this.f12147e;
        Rect rect = this.W;
        d9.d.a(this, editText2, rect);
        Rect rectD = d(rect);
        int i12 = rectD.left;
        int i13 = rectD.top;
        int i14 = rectD.right;
        int i15 = rectD.bottom;
        Rect rect2 = cVar.f21596d;
        if (!d9.c.k(rect2, i12, i13, i14, i15)) {
            rect2.set(i12, i13, i14, i15);
            cVar.N = true;
        }
        v();
        a();
        if (this.f12147e == null) {
            return;
        }
        int i16 = cVar.f21608j0;
        if (i16 != -1) {
            f10 = i16;
        } else {
            TextPaint textPaint2 = cVar.P;
            textPaint2.setTextSize(cVar.f21604h);
            textPaint2.setTypeface(cVar.f21620v);
            textPaint2.setLetterSpacing(cVar.X);
            f10 = -textPaint2.ascent();
        }
        float height = 0.0f;
        if (this.f12173s != null) {
            TextPaint textPaint3 = new TextPaint(129);
            textPaint3.set(this.u.getPaint());
            textPaint3.setTextSize(this.u.getTextSize());
            textPaint3.setTypeface(this.u.getTypeface());
            textPaint3.setLetterSpacing(this.u.getLetterSpacing());
            try {
                d9.f fVar = new d9.f(this.f12173s, textPaint3, measuredWidth);
                fVar.f21640k = getLayoutDirection() == 1;
                fVar.j = true;
                float lineSpacingExtra = this.u.getLineSpacingExtra();
                float lineSpacingMultiplier = this.u.getLineSpacingMultiplier();
                fVar.f21637g = lineSpacingExtra;
                fVar.f21638h = lineSpacingMultiplier;
                fVar.f21642m = new b0(this);
                height = fVar.a().getHeight() + (this.P == 1 ? cVar.f() + this.Q + this.f12145d : 0.0f);
            } catch (d9.f.a e10) {
                Log.e("TextInputLayout", e10.getCause().getMessage(), e10);
            }
        }
        float fMax = Math.max(f10, height);
        if (this.f12147e.getMeasuredHeight() < fMax) {
            this.f12147e.setMinimumHeight(Math.round(fMax));
        }
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof SavedState)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        SavedState savedState = (SavedState) parcelable;
        super.onRestoreInstanceState(savedState.f2622a);
        setError(savedState.f12188c);
        if (savedState.f12189d) {
            post(new c());
        }
        requestLayout();
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onRtlPropertiesChanged(int i10) {
        super.onRtlPropertiesChanged(i10);
        boolean z10 = i10 == 1;
        if (z10 != this.N) {
            l9.d dVar = this.M.f27577e;
            RectF rectF = this.f12142b0;
            float fA = dVar.a(rectF);
            float fA2 = this.M.f27578f.a(rectF);
            float fA3 = this.M.f27580h.a(rectF);
            float fA4 = this.M.f27579g.a(rectF);
            l9.k kVar = this.M;
            h0 h0Var = kVar.f27573a;
            h0 h0Var2 = kVar.f27574b;
            h0 h0Var3 = kVar.f27576d;
            h0 h0Var4 = kVar.f27575c;
            new l9.j();
            new l9.j();
            new l9.j();
            new l9.j();
            l9.f fVar = new l9.f();
            l9.f fVar2 = new l9.f();
            l9.f fVar3 = new l9.f();
            l9.f fVar4 = new l9.f();
            l9.a aVar = new l9.a(fA2);
            l9.a aVar2 = new l9.a(fA);
            l9.a aVar3 = new l9.a(fA4);
            l9.a aVar4 = new l9.a(fA3);
            l9.k kVar2 = new l9.k();
            kVar2.f27573a = h0Var2;
            kVar2.f27574b = h0Var;
            kVar2.f27575c = h0Var3;
            kVar2.f27576d = h0Var4;
            kVar2.f27577e = aVar;
            kVar2.f27578f = aVar2;
            kVar2.f27579g = aVar4;
            kVar2.f27580h = aVar3;
            kVar2.f27581i = fVar;
            kVar2.j = fVar2;
            kVar2.f27582k = fVar3;
            kVar2.f27583l = fVar4;
            this.N = z10;
            setShapeAppearanceModel(kVar2);
        }
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        SavedState savedState = new SavedState(super.onSaveInstanceState());
        if (o()) {
            savedState.f12188c = getError();
        }
        EndCompoundLayout endCompoundLayout = this.f12143c;
        savedState.f12189d = endCompoundLayout.f12099i != 0 && endCompoundLayout.f12097g.f11804d;
        return savedState;
    }

    public final void p(Editable editable) {
        ((a3.c) this.f12166o).getClass();
        int length = editable != null ? editable.length() : 0;
        boolean z10 = this.f12164n;
        int i10 = this.f12162m;
        if (i10 == -1) {
            this.f12167p.setText(String.valueOf(length));
            this.f12167p.setContentDescription(null);
            this.f12164n = false;
        } else {
            this.f12164n = length > i10;
            Context context = getContext();
            this.f12167p.setContentDescription(context.getString(this.f12164n ? studio.scillarium.ottnavigator.R.string.character_counter_overflowed_content_description : studio.scillarium.ottnavigator.R.string.character_counter_content_description, Integer.valueOf(length), Integer.valueOf(this.f12162m)));
            if (z10 != this.f12164n) {
                q();
            }
            String str = r0.a.f31836b;
            r0.a aVar = TextUtils.getLayoutDirectionFromLocale(Locale.getDefault()) == 1 ? r0.a.f31839e : r0.a.f31838d;
            AppCompatTextView appCompatTextView = this.f12167p;
            String string = getContext().getString(studio.scillarium.ottnavigator.R.string.character_counter_pattern, Integer.valueOf(length), Integer.valueOf(this.f12162m));
            aVar.getClass();
            r0.c.d dVar = r0.c.f31850a;
            appCompatTextView.setText(string != null ? aVar.c(string).toString() : null);
        }
        if (this.f12147e == null || z10 == this.f12164n) {
            return;
        }
        w(false, false);
        z();
        t();
    }

    public final void q() {
        ColorStateList colorStateList;
        ColorStateList colorStateList2;
        AppCompatTextView appCompatTextView = this.f12167p;
        if (appCompatTextView != null) {
            n(appCompatTextView, this.f12164n ? this.f12169q : this.f12171r);
            if (!this.f12164n && (colorStateList2 = this.f12186z) != null) {
                this.f12167p.setTextColor(colorStateList2);
            }
            if (!this.f12164n || (colorStateList = this.A) == null) {
                return;
            }
            this.f12167p.setTextColor(colorStateList);
        }
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0025  */
    public final void r() {
        ColorStateList colorStateList;
        ColorStateList colorStateListValueOf = this.B;
        if (colorStateListValueOf == null) {
            Context context = getContext();
            TypedValue typedValueA = i9.b.a(studio.scillarium.ottnavigator.R.attr.colorControlActivated, context);
            if (typedValueA != null) {
                int i10 = typedValueA.resourceId;
                if (i10 != 0) {
                    colorStateListValueOf = j0.a.c(i10, context);
                } else {
                    int i11 = typedValueA.data;
                    if (i11 != 0) {
                        colorStateListValueOf = ColorStateList.valueOf(i11);
                    } else {
                        colorStateListValueOf = null;
                    }
                }
            } else {
                colorStateListValueOf = null;
            }
        }
        EditText editText = this.f12147e;
        if (editText == null || editText.getTextCursorDrawable() == null) {
            return;
        }
        Drawable drawableMutate = m0.a.g(this.f12147e.getTextCursorDrawable()).mutate();
        if ((o() || (this.f12167p != null && this.f12164n)) && (colorStateList = this.C) != null) {
            colorStateListValueOf = colorStateList;
        }
        drawableMutate.setTintList(colorStateListValueOf);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x005f  */
    /* JADX WARN: Code duplicated, block: B:23:0x0063  */
    /* JADX WARN: Code duplicated, block: B:25:0x0078  */
    public final boolean s() {
        boolean z10;
        if (this.f12147e == null) {
            return false;
        }
        CheckableImageButton checkableImageButton = null;
        boolean z11 = true;
        if (getStartIconDrawable() != null || (getPrefixText() != null && getPrefixTextView().getVisibility() == 0)) {
            StartCompoundLayout startCompoundLayout = this.f12141b;
            if (startCompoundLayout.getMeasuredWidth() > 0) {
                int measuredWidth = startCompoundLayout.getMeasuredWidth() - this.f12147e.getPaddingLeft();
                if (this.f12146d0 == null || this.f12148e0 != measuredWidth) {
                    ColorDrawable colorDrawable = new ColorDrawable();
                    this.f12146d0 = colorDrawable;
                    this.f12148e0 = measuredWidth;
                    colorDrawable.setBounds(0, 0, measuredWidth, 1);
                }
                Drawable[] compoundDrawablesRelative = this.f12147e.getCompoundDrawablesRelative();
                Drawable drawable = compoundDrawablesRelative[0];
                ColorDrawable colorDrawable2 = this.f12146d0;
                if (drawable != colorDrawable2) {
                    this.f12147e.setCompoundDrawablesRelative(colorDrawable2, compoundDrawablesRelative[1], compoundDrawablesRelative[2], compoundDrawablesRelative[3]);
                    z10 = true;
                } else {
                    z10 = false;
                }
            } else if (this.f12146d0 != null) {
                Drawable[] compoundDrawablesRelative2 = this.f12147e.getCompoundDrawablesRelative();
                this.f12147e.setCompoundDrawablesRelative(null, compoundDrawablesRelative2[1], compoundDrawablesRelative2[2], compoundDrawablesRelative2[3]);
                this.f12146d0 = null;
                z10 = true;
            } else {
                z10 = false;
            }
        } else if (this.f12146d0 != null) {
            Drawable[] compoundDrawablesRelative3 = this.f12147e.getCompoundDrawablesRelative();
            this.f12147e.setCompoundDrawablesRelative(null, compoundDrawablesRelative3[1], compoundDrawablesRelative3[2], compoundDrawablesRelative3[3]);
            this.f12146d0 = null;
            z10 = true;
        } else {
            z10 = false;
        }
        EndCompoundLayout endCompoundLayout = this.f12143c;
        if ((endCompoundLayout.e() || ((endCompoundLayout.f12099i != 0 && endCompoundLayout.d()) || endCompoundLayout.f12105p != null)) && endCompoundLayout.getMeasuredWidth() > 0) {
            int measuredWidth2 = endCompoundLayout.f12106q.getMeasuredWidth() - this.f12147e.getPaddingRight();
            if (endCompoundLayout.e()) {
                checkableImageButton = endCompoundLayout.f12093c;
            } else if (endCompoundLayout.f12099i != 0 && endCompoundLayout.d()) {
                checkableImageButton = endCompoundLayout.f12097g;
            }
            if (checkableImageButton != null) {
                measuredWidth2 = ((ViewGroup.MarginLayoutParams) checkableImageButton.getLayoutParams()).getMarginStart() + checkableImageButton.getMeasuredWidth() + measuredWidth2;
            }
            Drawable[] compoundDrawablesRelative4 = this.f12147e.getCompoundDrawablesRelative();
            ColorDrawable colorDrawable3 = this.f12152g0;
            if (colorDrawable3 != null && this.f12154h0 != measuredWidth2) {
                this.f12154h0 = measuredWidth2;
                colorDrawable3.setBounds(0, 0, measuredWidth2, 1);
                this.f12147e.setCompoundDrawablesRelative(compoundDrawablesRelative4[0], compoundDrawablesRelative4[1], this.f12152g0, compoundDrawablesRelative4[3]);
                return true;
            }
            if (colorDrawable3 == null) {
                ColorDrawable colorDrawable4 = new ColorDrawable();
                this.f12152g0 = colorDrawable4;
                this.f12154h0 = measuredWidth2;
                colorDrawable4.setBounds(0, 0, measuredWidth2, 1);
            }
            Drawable drawable2 = compoundDrawablesRelative4[2];
            ColorDrawable colorDrawable5 = this.f12152g0;
            if (drawable2 != colorDrawable5) {
                this.f12156i0 = drawable2;
                this.f12147e.setCompoundDrawablesRelative(compoundDrawablesRelative4[0], compoundDrawablesRelative4[1], colorDrawable5, compoundDrawablesRelative4[3]);
                return true;
            }
        } else if (this.f12152g0 != null) {
            Drawable[] compoundDrawablesRelative5 = this.f12147e.getCompoundDrawablesRelative();
            if (compoundDrawablesRelative5[2] == this.f12152g0) {
                this.f12147e.setCompoundDrawablesRelative(compoundDrawablesRelative5[0], compoundDrawablesRelative5[1], this.f12156i0, compoundDrawablesRelative5[3]);
            } else {
                z11 = z10;
            }
            this.f12152g0 = null;
            return z11;
        }
        return z10;
    }

    public void setBoxBackgroundColor(int i10) {
        if (this.V != i10) {
            this.V = i10;
            this.f12168p0 = i10;
            this.f12172r0 = i10;
            this.f12174s0 = i10;
            c();
        }
    }

    public void setBoxBackgroundColorResource(int i10) {
        setBoxBackgroundColor(j0.a.b(i10, getContext()));
    }

    public void setBoxBackgroundColorStateList(ColorStateList colorStateList) {
        int defaultColor = colorStateList.getDefaultColor();
        this.f12168p0 = defaultColor;
        this.V = defaultColor;
        this.f12170q0 = colorStateList.getColorForState(new int[]{-16842910}, -1);
        this.f12172r0 = colorStateList.getColorForState(new int[]{R.attr.state_focused, R.attr.state_enabled}, -1);
        this.f12174s0 = colorStateList.getColorForState(new int[]{R.attr.state_hovered, R.attr.state_enabled}, -1);
        c();
    }

    public void setBoxBackgroundMode(int i10) {
        if (i10 == this.P) {
            return;
        }
        this.P = i10;
        if (this.f12147e != null) {
            k();
        }
    }

    public void setBoxCollapsedPaddingTop(int i10) {
        this.Q = i10;
    }

    public void setBoxCornerFamily(int i10) {
        l9.k.a aVarG = this.M.g();
        l9.d dVar = this.M.f27577e;
        aVarG.f27584a = a4.b.h(i10);
        aVarG.f27588e = dVar;
        l9.d dVar2 = this.M.f27578f;
        aVarG.f27585b = a4.b.h(i10);
        aVarG.f27589f = dVar2;
        l9.d dVar3 = this.M.f27580h;
        aVarG.f27587d = a4.b.h(i10);
        aVarG.f27591h = dVar3;
        l9.d dVar4 = this.M.f27579g;
        aVarG.f27586c = a4.b.h(i10);
        aVarG.f27590g = dVar4;
        this.M = aVarG.a();
        c();
    }

    public void setBoxStrokeColor(int i10) {
        if (this.f12165n0 != i10) {
            this.f12165n0 = i10;
            z();
        }
    }

    public void setBoxStrokeColorStateList(ColorStateList colorStateList) {
        if (colorStateList.isStateful()) {
            this.f12161l0 = colorStateList.getDefaultColor();
            this.f12176t0 = colorStateList.getColorForState(new int[]{-16842910}, -1);
            this.f12163m0 = colorStateList.getColorForState(new int[]{R.attr.state_hovered, R.attr.state_enabled}, -1);
            this.f12165n0 = colorStateList.getColorForState(new int[]{R.attr.state_focused, R.attr.state_enabled}, -1);
        } else if (this.f12165n0 != colorStateList.getDefaultColor()) {
            this.f12165n0 = colorStateList.getDefaultColor();
        }
        z();
    }

    public void setBoxStrokeErrorColor(ColorStateList colorStateList) {
        if (this.o0 != colorStateList) {
            this.o0 = colorStateList;
            z();
        }
    }

    public void setBoxStrokeWidth(int i10) {
        this.S = i10;
        z();
    }

    public void setBoxStrokeWidthFocused(int i10) {
        this.T = i10;
        z();
    }

    public void setBoxStrokeWidthFocusedResource(int i10) {
        setBoxStrokeWidthFocused(getResources().getDimensionPixelSize(i10));
    }

    public void setBoxStrokeWidthResource(int i10) {
        setBoxStrokeWidth(getResources().getDimensionPixelSize(i10));
    }

    public void setCounterEnabled(boolean z10) {
        if (this.f12160l != z10) {
            s sVar = this.f12158k;
            if (z10) {
                AppCompatTextView appCompatTextView = new AppCompatTextView(getContext(), null);
                this.f12167p = appCompatTextView;
                appCompatTextView.setId(studio.scillarium.ottnavigator.R.id.textinput_counter);
                Typeface typeface = this.f12144c0;
                if (typeface != null) {
                    this.f12167p.setTypeface(typeface);
                }
                this.f12167p.setMaxLines(1);
                sVar.a(this.f12167p, 2);
                ((ViewGroup.MarginLayoutParams) this.f12167p.getLayoutParams()).setMarginStart(getResources().getDimensionPixelOffset(studio.scillarium.ottnavigator.R.dimen.mtrl_textinput_counter_margin_start));
                q();
                if (this.f12167p != null) {
                    EditText editText = this.f12147e;
                    p(editText != null ? editText.getText() : null);
                }
            } else {
                sVar.g(this.f12167p, 2);
                this.f12167p = null;
            }
            this.f12160l = z10;
        }
    }

    public void setCounterMaxLength(int i10) {
        if (this.f12162m != i10) {
            if (i10 > 0) {
                this.f12162m = i10;
            } else {
                this.f12162m = -1;
            }
            if (!this.f12160l || this.f12167p == null) {
                return;
            }
            EditText editText = this.f12147e;
            p(editText == null ? null : editText.getText());
        }
    }

    public void setCounterOverflowTextAppearance(int i10) {
        if (this.f12169q != i10) {
            this.f12169q = i10;
            q();
        }
    }

    public void setCounterOverflowTextColor(ColorStateList colorStateList) {
        if (this.A != colorStateList) {
            this.A = colorStateList;
            q();
        }
    }

    public void setCounterTextAppearance(int i10) {
        if (this.f12171r != i10) {
            this.f12171r = i10;
            q();
        }
    }

    public void setCounterTextColor(ColorStateList colorStateList) {
        if (this.f12186z != colorStateList) {
            this.f12186z = colorStateList;
            q();
        }
    }

    public void setCursorColor(ColorStateList colorStateList) {
        if (this.B != colorStateList) {
            this.B = colorStateList;
            r();
        }
    }

    public void setCursorErrorColor(ColorStateList colorStateList) {
        if (this.C != colorStateList) {
            this.C = colorStateList;
            if (o() || (this.f12167p != null && this.f12164n)) {
                r();
            }
        }
    }

    public void setDefaultHintTextColor(ColorStateList colorStateList) {
        this.f12157j0 = colorStateList;
        this.f12159k0 = colorStateList;
        if (this.f12147e != null) {
            w(false, false);
        }
    }

    @Override // android.view.View
    public void setEnabled(boolean z10) {
        m(this, z10);
        super.setEnabled(z10);
    }

    public void setEndIconActivated(boolean z10) {
        this.f12143c.f12097g.setActivated(z10);
    }

    public void setEndIconCheckable(boolean z10) {
        this.f12143c.f12097g.setCheckable(z10);
    }

    public void setEndIconContentDescription(int i10) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        CharSequence text = i10 != 0 ? endCompoundLayout.getResources().getText(i10) : null;
        CheckableImageButton checkableImageButton = endCompoundLayout.f12097g;
        if (checkableImageButton.getContentDescription() != text) {
            checkableImageButton.setContentDescription(text);
        }
    }

    public void setEndIconContentDescription(CharSequence charSequence) {
        CheckableImageButton checkableImageButton = this.f12143c.f12097g;
        if (checkableImageButton.getContentDescription() != charSequence) {
            checkableImageButton.setContentDescription(charSequence);
        }
    }

    public void setEndIconDrawable(int i10) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        Drawable drawableD = i10 != 0 ? cc.f.d(i10, endCompoundLayout.getContext()) : null;
        TextInputLayout textInputLayout = endCompoundLayout.f12091a;
        CheckableImageButton checkableImageButton = endCompoundLayout.f12097g;
        checkableImageButton.setImageDrawable(drawableD);
        if (drawableD != null) {
            r.a(textInputLayout, checkableImageButton, endCompoundLayout.f12100k, endCompoundLayout.f12101l);
            r.c(textInputLayout, checkableImageButton, endCompoundLayout.f12100k);
        }
    }

    public void setEndIconDrawable(Drawable drawable) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        TextInputLayout textInputLayout = endCompoundLayout.f12091a;
        CheckableImageButton checkableImageButton = endCompoundLayout.f12097g;
        checkableImageButton.setImageDrawable(drawable);
        if (drawable != null) {
            r.a(textInputLayout, checkableImageButton, endCompoundLayout.f12100k, endCompoundLayout.f12101l);
            r.c(textInputLayout, checkableImageButton, endCompoundLayout.f12100k);
        }
    }

    public void setEndIconMinSize(int i10) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        if (i10 < 0) {
            endCompoundLayout.getClass();
            throw new IllegalArgumentException("endIconSize cannot be less than 0");
        }
        if (i10 != endCompoundLayout.f12102m) {
            endCompoundLayout.f12102m = i10;
            CheckableImageButton checkableImageButton = endCompoundLayout.f12097g;
            checkableImageButton.setMinimumWidth(i10);
            checkableImageButton.setMinimumHeight(i10);
            CheckableImageButton checkableImageButton2 = endCompoundLayout.f12093c;
            checkableImageButton2.setMinimumWidth(i10);
            checkableImageButton2.setMinimumHeight(i10);
        }
    }

    public void setEndIconMode(int i10) {
        this.f12143c.g(i10);
    }

    public void setEndIconOnClickListener(View.OnClickListener onClickListener) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        CheckableImageButton checkableImageButton = endCompoundLayout.f12097g;
        View.OnLongClickListener onLongClickListener = endCompoundLayout.f12104o;
        checkableImageButton.setOnClickListener(onClickListener);
        r.d(checkableImageButton, onLongClickListener);
    }

    public void setEndIconOnLongClickListener(View.OnLongClickListener onLongClickListener) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        endCompoundLayout.f12104o = onLongClickListener;
        CheckableImageButton checkableImageButton = endCompoundLayout.f12097g;
        checkableImageButton.setOnLongClickListener(onLongClickListener);
        r.d(checkableImageButton, onLongClickListener);
    }

    public void setEndIconScaleType(ImageView.ScaleType scaleType) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        endCompoundLayout.f12103n = scaleType;
        endCompoundLayout.f12097g.setScaleType(scaleType);
        endCompoundLayout.f12093c.setScaleType(scaleType);
    }

    public void setEndIconTintList(ColorStateList colorStateList) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        if (endCompoundLayout.f12100k != colorStateList) {
            endCompoundLayout.f12100k = colorStateList;
            r.a(endCompoundLayout.f12091a, endCompoundLayout.f12097g, colorStateList, endCompoundLayout.f12101l);
        }
    }

    public void setEndIconTintMode(PorterDuff.Mode mode) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        if (endCompoundLayout.f12101l != mode) {
            endCompoundLayout.f12101l = mode;
            r.a(endCompoundLayout.f12091a, endCompoundLayout.f12097g, endCompoundLayout.f12100k, mode);
        }
    }

    public void setEndIconVisible(boolean z10) {
        this.f12143c.h(z10);
    }

    public void setError(CharSequence charSequence) {
        s sVar = this.f12158k;
        if (!sVar.f12251q) {
            if (TextUtils.isEmpty(charSequence)) {
                return;
            } else {
                setErrorEnabled(true);
            }
        }
        if (TextUtils.isEmpty(charSequence)) {
            sVar.f();
            return;
        }
        sVar.c();
        sVar.f12250p = charSequence;
        sVar.f12252r.setText(charSequence);
        int i10 = sVar.f12248n;
        if (i10 != 1) {
            sVar.f12249o = 1;
        }
        sVar.i(i10, sVar.f12249o, sVar.h(sVar.f12252r, charSequence));
    }

    public void setErrorAccessibilityLiveRegion(int i10) {
        s sVar = this.f12158k;
        sVar.f12254t = i10;
        AppCompatTextView appCompatTextView = sVar.f12252r;
        if (appCompatTextView != null) {
            appCompatTextView.setAccessibilityLiveRegion(i10);
        }
    }

    public void setErrorContentDescription(CharSequence charSequence) {
        s sVar = this.f12158k;
        sVar.f12253s = charSequence;
        AppCompatTextView appCompatTextView = sVar.f12252r;
        if (appCompatTextView != null) {
            appCompatTextView.setContentDescription(charSequence);
        }
    }

    public void setErrorEnabled(boolean z10) {
        s sVar = this.f12158k;
        TextInputLayout textInputLayout = sVar.f12243h;
        if (sVar.f12251q == z10) {
            return;
        }
        sVar.c();
        if (z10) {
            AppCompatTextView appCompatTextView = new AppCompatTextView(sVar.f12242g, null);
            sVar.f12252r = appCompatTextView;
            appCompatTextView.setId(studio.scillarium.ottnavigator.R.id.textinput_error);
            sVar.f12252r.setTextAlignment(5);
            Typeface typeface = sVar.B;
            if (typeface != null) {
                sVar.f12252r.setTypeface(typeface);
            }
            int i10 = sVar.u;
            sVar.u = i10;
            AppCompatTextView appCompatTextView2 = sVar.f12252r;
            if (appCompatTextView2 != null) {
                sVar.f12243h.n(appCompatTextView2, i10);
            }
            ColorStateList colorStateList = sVar.f12255v;
            sVar.f12255v = colorStateList;
            AppCompatTextView appCompatTextView3 = sVar.f12252r;
            if (appCompatTextView3 != null && colorStateList != null) {
                appCompatTextView3.setTextColor(colorStateList);
            }
            CharSequence charSequence = sVar.f12253s;
            sVar.f12253s = charSequence;
            AppCompatTextView appCompatTextView4 = sVar.f12252r;
            if (appCompatTextView4 != null) {
                appCompatTextView4.setContentDescription(charSequence);
            }
            int i11 = sVar.f12254t;
            sVar.f12254t = i11;
            AppCompatTextView appCompatTextView5 = sVar.f12252r;
            if (appCompatTextView5 != null) {
                appCompatTextView5.setAccessibilityLiveRegion(i11);
            }
            sVar.f12252r.setVisibility(4);
            sVar.a(sVar.f12252r, 0);
        } else {
            sVar.f();
            sVar.g(sVar.f12252r, 0);
            sVar.f12252r = null;
            textInputLayout.t();
            textInputLayout.z();
        }
        sVar.f12251q = z10;
    }

    public void setErrorIconDrawable(int i10) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        endCompoundLayout.i(i10 != 0 ? cc.f.d(i10, endCompoundLayout.getContext()) : null);
        r.c(endCompoundLayout.f12091a, endCompoundLayout.f12093c, endCompoundLayout.f12094d);
    }

    public void setErrorIconDrawable(Drawable drawable) {
        this.f12143c.i(drawable);
    }

    public void setErrorIconOnClickListener(View.OnClickListener onClickListener) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        CheckableImageButton checkableImageButton = endCompoundLayout.f12093c;
        View.OnLongClickListener onLongClickListener = endCompoundLayout.f12096f;
        checkableImageButton.setOnClickListener(onClickListener);
        r.d(checkableImageButton, onLongClickListener);
    }

    public void setErrorIconOnLongClickListener(View.OnLongClickListener onLongClickListener) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        endCompoundLayout.f12096f = onLongClickListener;
        CheckableImageButton checkableImageButton = endCompoundLayout.f12093c;
        checkableImageButton.setOnLongClickListener(onLongClickListener);
        r.d(checkableImageButton, onLongClickListener);
    }

    public void setErrorIconTintList(ColorStateList colorStateList) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        if (endCompoundLayout.f12094d != colorStateList) {
            endCompoundLayout.f12094d = colorStateList;
            r.a(endCompoundLayout.f12091a, endCompoundLayout.f12093c, colorStateList, endCompoundLayout.f12095e);
        }
    }

    public void setErrorIconTintMode(PorterDuff.Mode mode) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        if (endCompoundLayout.f12095e != mode) {
            endCompoundLayout.f12095e = mode;
            r.a(endCompoundLayout.f12091a, endCompoundLayout.f12093c, endCompoundLayout.f12094d, mode);
        }
    }

    public void setErrorTextAppearance(int i10) {
        s sVar = this.f12158k;
        sVar.u = i10;
        AppCompatTextView appCompatTextView = sVar.f12252r;
        if (appCompatTextView != null) {
            sVar.f12243h.n(appCompatTextView, i10);
        }
    }

    public void setErrorTextColor(ColorStateList colorStateList) {
        s sVar = this.f12158k;
        sVar.f12255v = colorStateList;
        AppCompatTextView appCompatTextView = sVar.f12252r;
        if (appCompatTextView == null || colorStateList == null) {
            return;
        }
        appCompatTextView.setTextColor(colorStateList);
    }

    public void setExpandedHintEnabled(boolean z10) {
        if (this.f12183x0 != z10) {
            this.f12183x0 = z10;
            w(false, false);
        }
    }

    public void setHelperText(CharSequence charSequence) {
        boolean zIsEmpty = TextUtils.isEmpty(charSequence);
        s sVar = this.f12158k;
        if (zIsEmpty) {
            if (sVar.f12257x) {
                setHelperTextEnabled(false);
                return;
            }
            return;
        }
        if (!sVar.f12257x) {
            setHelperTextEnabled(true);
        }
        sVar.c();
        sVar.f12256w = charSequence;
        sVar.f12258y.setText(charSequence);
        int i10 = sVar.f12248n;
        if (i10 != 2) {
            sVar.f12249o = 2;
        }
        sVar.i(i10, sVar.f12249o, sVar.h(sVar.f12258y, charSequence));
    }

    public void setHelperTextColor(ColorStateList colorStateList) {
        s sVar = this.f12158k;
        sVar.A = colorStateList;
        AppCompatTextView appCompatTextView = sVar.f12258y;
        if (appCompatTextView == null || colorStateList == null) {
            return;
        }
        appCompatTextView.setTextColor(colorStateList);
    }

    public void setHelperTextEnabled(boolean z10) {
        s sVar = this.f12158k;
        TextInputLayout textInputLayout = sVar.f12243h;
        if (sVar.f12257x == z10) {
            return;
        }
        sVar.c();
        if (z10) {
            AppCompatTextView appCompatTextView = new AppCompatTextView(sVar.f12242g, null);
            sVar.f12258y = appCompatTextView;
            appCompatTextView.setId(studio.scillarium.ottnavigator.R.id.textinput_helper_text);
            sVar.f12258y.setTextAlignment(5);
            Typeface typeface = sVar.B;
            if (typeface != null) {
                sVar.f12258y.setTypeface(typeface);
            }
            sVar.f12258y.setVisibility(4);
            sVar.f12258y.setAccessibilityLiveRegion(1);
            int i10 = sVar.f12259z;
            sVar.f12259z = i10;
            AppCompatTextView appCompatTextView2 = sVar.f12258y;
            if (appCompatTextView2 != null) {
                w0.f.f(appCompatTextView2, i10);
            }
            ColorStateList colorStateList = sVar.A;
            sVar.A = colorStateList;
            AppCompatTextView appCompatTextView3 = sVar.f12258y;
            if (appCompatTextView3 != null && colorStateList != null) {
                appCompatTextView3.setTextColor(colorStateList);
            }
            sVar.a(sVar.f12258y, 1);
            sVar.f12258y.setAccessibilityDelegate(new t(sVar));
        } else {
            sVar.c();
            int i11 = sVar.f12248n;
            if (i11 == 2) {
                sVar.f12249o = 0;
            }
            sVar.i(i11, sVar.f12249o, sVar.h(sVar.f12258y, ""));
            sVar.g(sVar.f12258y, 1);
            sVar.f12258y = null;
            textInputLayout.t();
            textInputLayout.z();
        }
        sVar.f12257x = z10;
    }

    public void setHelperTextTextAppearance(int i10) {
        s sVar = this.f12158k;
        sVar.f12259z = i10;
        AppCompatTextView appCompatTextView = sVar.f12258y;
        if (appCompatTextView != null) {
            w0.f.f(appCompatTextView, i10);
        }
    }

    public void setHint(int i10) {
        setHint(i10 != 0 ? getResources().getText(i10) : null);
    }

    public void setHint(CharSequence charSequence) {
        if (this.D) {
            setHintInternal(charSequence);
            sendAccessibilityEvent(2048);
        }
    }

    public void setHintAnimationEnabled(boolean z10) {
        this.f12185y0 = z10;
    }

    public void setHintEnabled(boolean z10) {
        if (z10 != this.D) {
            this.D = z10;
            if (z10) {
                CharSequence hint = this.f12147e.getHint();
                if (!TextUtils.isEmpty(hint)) {
                    if (TextUtils.isEmpty(this.E)) {
                        setHint(hint);
                    }
                    this.f12147e.setHint((CharSequence) null);
                }
                this.F = true;
            } else {
                this.F = false;
                if (!TextUtils.isEmpty(this.E) && TextUtils.isEmpty(this.f12147e.getHint())) {
                    this.f12147e.setHint(this.E);
                }
                setHintInternal(null);
            }
            if (this.f12147e != null) {
                v();
            }
        }
    }

    public void setHintMaxLines(int i10) {
        d9.c cVar = this.f12181w0;
        if (i10 != cVar.f21601f0) {
            cVar.f21601f0 = i10;
            cVar.j(false);
        }
        if (i10 != cVar.f21599e0) {
            cVar.f21599e0 = i10;
            cVar.j(false);
        }
        requestLayout();
    }

    public void setHintTextAppearance(int i10) {
        d9.c cVar = this.f12181w0;
        TextInputLayout textInputLayout = cVar.f21590a;
        i9.d dVar = new i9.d(textInputLayout.getContext(), i10);
        ColorStateList colorStateList = dVar.f24493k;
        if (colorStateList != null) {
            cVar.f21609k = colorStateList;
        }
        float f10 = dVar.f24494l;
        if (f10 != 0.0f) {
            cVar.f21606i = f10;
        }
        ColorStateList colorStateList2 = dVar.f24484a;
        if (colorStateList2 != null) {
            cVar.V = colorStateList2;
        }
        cVar.T = dVar.f24489f;
        cVar.U = dVar.f24490g;
        cVar.S = dVar.f24491h;
        cVar.W = dVar.j;
        i9.a aVar = cVar.f21624z;
        if (aVar != null) {
            aVar.f24483c = true;
        }
        d9.b bVar = new d9.b(cVar);
        dVar.a();
        cVar.f21624z = new i9.a(bVar, dVar.f24498p);
        dVar.b(textInputLayout.getContext(), cVar.f21624z);
        cVar.j(false);
        this.f12159k0 = cVar.f21609k;
        if (this.f12147e != null) {
            w(false, false);
            v();
        }
    }

    public void setHintTextColor(ColorStateList colorStateList) {
        if (this.f12159k0 != colorStateList) {
            if (this.f12157j0 == null) {
                d9.c cVar = this.f12181w0;
                if (cVar.f21609k != colorStateList) {
                    cVar.f21609k = colorStateList;
                    cVar.j(false);
                }
            }
            this.f12159k0 = colorStateList;
            if (this.f12147e != null) {
                w(false, false);
            }
        }
    }

    public void setLengthCounter(f fVar) {
        this.f12166o = fVar;
    }

    public void setMaxEms(int i10) {
        this.f12153h = i10;
        EditText editText = this.f12147e;
        if (editText == null || i10 == -1) {
            return;
        }
        editText.setMaxEms(i10);
    }

    public void setMaxWidth(int i10) {
        this.j = i10;
        EditText editText = this.f12147e;
        if (editText == null || i10 == -1) {
            return;
        }
        editText.setMaxWidth(i10);
    }

    public void setMaxWidthResource(int i10) {
        setMaxWidth(getContext().getResources().getDimensionPixelSize(i10));
    }

    public void setMinEms(int i10) {
        this.f12151g = i10;
        EditText editText = this.f12147e;
        if (editText == null || i10 == -1) {
            return;
        }
        editText.setMinEms(i10);
    }

    public void setMinWidth(int i10) {
        this.f12155i = i10;
        EditText editText = this.f12147e;
        if (editText == null || i10 == -1) {
            return;
        }
        editText.setMinWidth(i10);
    }

    public void setMinWidthResource(int i10) {
        setMinWidth(getContext().getResources().getDimensionPixelSize(i10));
    }

    @Deprecated
    public void setPasswordVisibilityToggleContentDescription(int i10) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        endCompoundLayout.f12097g.setContentDescription(i10 != 0 ? endCompoundLayout.getResources().getText(i10) : null);
    }

    @Deprecated
    public void setPasswordVisibilityToggleContentDescription(CharSequence charSequence) {
        this.f12143c.f12097g.setContentDescription(charSequence);
    }

    @Deprecated
    public void setPasswordVisibilityToggleDrawable(int i10) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        endCompoundLayout.f12097g.setImageDrawable(i10 != 0 ? cc.f.d(i10, endCompoundLayout.getContext()) : null);
    }

    @Deprecated
    public void setPasswordVisibilityToggleDrawable(Drawable drawable) {
        this.f12143c.f12097g.setImageDrawable(drawable);
    }

    @Deprecated
    public void setPasswordVisibilityToggleEnabled(boolean z10) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        if (z10 && endCompoundLayout.f12099i != 1) {
            endCompoundLayout.g(1);
        } else if (z10) {
            endCompoundLayout.getClass();
        } else {
            endCompoundLayout.g(0);
        }
    }

    @Deprecated
    public void setPasswordVisibilityToggleTintList(ColorStateList colorStateList) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        endCompoundLayout.f12100k = colorStateList;
        r.a(endCompoundLayout.f12091a, endCompoundLayout.f12097g, colorStateList, endCompoundLayout.f12101l);
    }

    @Deprecated
    public void setPasswordVisibilityToggleTintMode(PorterDuff.Mode mode) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        endCompoundLayout.f12101l = mode;
        r.a(endCompoundLayout.f12091a, endCompoundLayout.f12097g, endCompoundLayout.f12100k, mode);
    }

    public void setPlaceholderText(CharSequence charSequence) {
        if (this.u == null) {
            AppCompatTextView appCompatTextView = new AppCompatTextView(getContext(), null);
            this.u = appCompatTextView;
            appCompatTextView.setId(studio.scillarium.ottnavigator.R.id.textinput_placeholder);
            this.u.setImportantForAccessibility(1);
            this.u.setAccessibilityLiveRegion(1);
            androidx.transition.d dVarF = f();
            this.f12182x = dVarF;
            dVarF.f4115b = 67L;
            this.f12184y = f();
            setPlaceholderTextAppearance(this.f12180w);
            setPlaceholderTextColor(this.f12178v);
            i0.q(this.u, new b());
        }
        if (TextUtils.isEmpty(charSequence)) {
            setPlaceholderTextEnabled(false);
        } else {
            if (!this.f12175t) {
                setPlaceholderTextEnabled(true);
            }
            this.f12173s = charSequence;
        }
        EditText editText = this.f12147e;
        x(editText != null ? editText.getText() : null);
    }

    public void setPlaceholderTextAppearance(int i10) {
        this.f12180w = i10;
        AppCompatTextView appCompatTextView = this.u;
        if (appCompatTextView != null) {
            w0.f.f(appCompatTextView, i10);
        }
    }

    public void setPlaceholderTextColor(ColorStateList colorStateList) {
        if (this.f12178v != colorStateList) {
            this.f12178v = colorStateList;
            AppCompatTextView appCompatTextView = this.u;
            if (appCompatTextView == null || colorStateList == null) {
                return;
            }
            appCompatTextView.setTextColor(colorStateList);
        }
    }

    public void setPrefixText(CharSequence charSequence) {
        StartCompoundLayout startCompoundLayout = this.f12141b;
        startCompoundLayout.getClass();
        startCompoundLayout.f12130c = TextUtils.isEmpty(charSequence) ? null : charSequence;
        startCompoundLayout.f12129b.setText(charSequence);
        startCompoundLayout.e();
    }

    public void setPrefixTextAppearance(int i10) {
        w0.f.f(this.f12141b.f12129b, i10);
    }

    public void setPrefixTextColor(ColorStateList colorStateList) {
        this.f12141b.f12129b.setTextColor(colorStateList);
    }

    public void setShapeAppearanceModel(l9.k kVar) {
        l9.h hVar = this.G;
        if (hVar == null || hVar.f27530b.f27555a == kVar) {
            return;
        }
        this.M = kVar;
        c();
    }

    public void setStartIconCheckable(boolean z10) {
        this.f12141b.f12131d.setCheckable(z10);
    }

    public void setStartIconContentDescription(int i10) {
        setStartIconContentDescription(i10 != 0 ? getResources().getText(i10) : null);
    }

    public void setStartIconContentDescription(CharSequence charSequence) {
        CheckableImageButton checkableImageButton = this.f12141b.f12131d;
        if (checkableImageButton.getContentDescription() != charSequence) {
            checkableImageButton.setContentDescription(charSequence);
        }
    }

    public void setStartIconDrawable(int i10) {
        setStartIconDrawable(i10 != 0 ? cc.f.d(i10, getContext()) : null);
    }

    public void setStartIconDrawable(Drawable drawable) {
        this.f12141b.b(drawable);
    }

    public void setStartIconMinSize(int i10) {
        StartCompoundLayout startCompoundLayout = this.f12141b;
        if (i10 < 0) {
            startCompoundLayout.getClass();
            throw new IllegalArgumentException("startIconSize cannot be less than 0");
        }
        if (i10 != startCompoundLayout.f12134g) {
            startCompoundLayout.f12134g = i10;
            CheckableImageButton checkableImageButton = startCompoundLayout.f12131d;
            checkableImageButton.setMinimumWidth(i10);
            checkableImageButton.setMinimumHeight(i10);
        }
    }

    public void setStartIconOnClickListener(View.OnClickListener onClickListener) {
        StartCompoundLayout startCompoundLayout = this.f12141b;
        CheckableImageButton checkableImageButton = startCompoundLayout.f12131d;
        View.OnLongClickListener onLongClickListener = startCompoundLayout.f12136i;
        checkableImageButton.setOnClickListener(onClickListener);
        r.d(checkableImageButton, onLongClickListener);
    }

    public void setStartIconOnLongClickListener(View.OnLongClickListener onLongClickListener) {
        StartCompoundLayout startCompoundLayout = this.f12141b;
        startCompoundLayout.f12136i = onLongClickListener;
        CheckableImageButton checkableImageButton = startCompoundLayout.f12131d;
        checkableImageButton.setOnLongClickListener(onLongClickListener);
        r.d(checkableImageButton, onLongClickListener);
    }

    public void setStartIconScaleType(ImageView.ScaleType scaleType) {
        StartCompoundLayout startCompoundLayout = this.f12141b;
        startCompoundLayout.f12135h = scaleType;
        startCompoundLayout.f12131d.setScaleType(scaleType);
    }

    public void setStartIconTintList(ColorStateList colorStateList) {
        StartCompoundLayout startCompoundLayout = this.f12141b;
        if (startCompoundLayout.f12132e != colorStateList) {
            startCompoundLayout.f12132e = colorStateList;
            r.a(startCompoundLayout.f12128a, startCompoundLayout.f12131d, colorStateList, startCompoundLayout.f12133f);
        }
    }

    public void setStartIconTintMode(PorterDuff.Mode mode) {
        StartCompoundLayout startCompoundLayout = this.f12141b;
        if (startCompoundLayout.f12133f != mode) {
            startCompoundLayout.f12133f = mode;
            r.a(startCompoundLayout.f12128a, startCompoundLayout.f12131d, startCompoundLayout.f12132e, mode);
        }
    }

    public void setStartIconVisible(boolean z10) {
        this.f12141b.c(z10);
    }

    public void setSuffixText(CharSequence charSequence) {
        EndCompoundLayout endCompoundLayout = this.f12143c;
        endCompoundLayout.getClass();
        endCompoundLayout.f12105p = TextUtils.isEmpty(charSequence) ? null : charSequence;
        endCompoundLayout.f12106q.setText(charSequence);
        endCompoundLayout.n();
    }

    public void setSuffixTextAppearance(int i10) {
        w0.f.f(this.f12143c.f12106q, i10);
    }

    public void setSuffixTextColor(ColorStateList colorStateList) {
        this.f12143c.f12106q.setTextColor(colorStateList);
    }

    public void setTextInputAccessibilityDelegate(e eVar) {
        EditText editText = this.f12147e;
        if (editText != null) {
            i0.q(editText, eVar);
        }
    }

    public void setTypeface(Typeface typeface) {
        if (typeface != this.f12144c0) {
            this.f12144c0 = typeface;
            d9.c cVar = this.f12181w0;
            boolean zM = cVar.m(typeface);
            boolean zN = cVar.n(typeface);
            if (zM || zN) {
                cVar.j(false);
            }
            s sVar = this.f12158k;
            if (typeface != sVar.B) {
                sVar.B = typeface;
                AppCompatTextView appCompatTextView = sVar.f12252r;
                if (appCompatTextView != null) {
                    appCompatTextView.setTypeface(typeface);
                }
                AppCompatTextView appCompatTextView2 = sVar.f12258y;
                if (appCompatTextView2 != null) {
                    appCompatTextView2.setTypeface(typeface);
                }
            }
            AppCompatTextView appCompatTextView3 = this.f12167p;
            if (appCompatTextView3 != null) {
                appCompatTextView3.setTypeface(typeface);
            }
        }
    }

    public final void t() {
        Drawable background;
        AppCompatTextView appCompatTextView;
        EditText editText = this.f12147e;
        if (editText == null || this.P != 0 || (background = editText.getBackground()) == null) {
            return;
        }
        int[] iArr = androidx.appcompat.widget.b0.f1983a;
        Drawable drawableMutate = background.mutate();
        if (o()) {
            drawableMutate.setColorFilter(androidx.appcompat.widget.f.c(getErrorCurrentTextColors(), PorterDuff.Mode.SRC_IN));
        } else if (this.f12164n && (appCompatTextView = this.f12167p) != null) {
            drawableMutate.setColorFilter(androidx.appcompat.widget.f.c(appCompatTextView.getCurrentTextColor(), PorterDuff.Mode.SRC_IN));
        } else {
            m0.a.a(drawableMutate);
            this.f12147e.refreshDrawableState();
        }
    }

    public final void u() {
        EditText editText = this.f12147e;
        if (editText == null || this.G == null) {
            return;
        }
        if ((this.J || editText.getBackground() == null) && this.P != 0) {
            this.f12147e.setBackground(getEditTextBoxBackground());
            this.J = true;
        }
    }

    public final void v() {
        if (this.P != 1) {
            FrameLayout frameLayout = this.f12139a;
            LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) frameLayout.getLayoutParams();
            int iE = e();
            if (iE != layoutParams.topMargin) {
                layoutParams.topMargin = iE;
                frameLayout.requestLayout();
            }
        }
    }

    public final void w(boolean z10, boolean z11) {
        ColorStateList colorStateList;
        AppCompatTextView appCompatTextView;
        boolean zIsEnabled = isEnabled();
        EditText editText = this.f12147e;
        boolean z12 = (editText == null || TextUtils.isEmpty(editText.getText())) ? false : true;
        EditText editText2 = this.f12147e;
        boolean z13 = editText2 != null && editText2.hasFocus();
        ColorStateList colorStateList2 = this.f12157j0;
        d9.c cVar = this.f12181w0;
        if (colorStateList2 != null) {
            cVar.l(colorStateList2);
        }
        if (!zIsEnabled) {
            ColorStateList colorStateList3 = this.f12157j0;
            cVar.l(ColorStateList.valueOf(colorStateList3 != null ? colorStateList3.getColorForState(new int[]{-16842910}, this.f12176t0) : this.f12176t0));
        } else if (o()) {
            AppCompatTextView appCompatTextView2 = this.f12158k.f12252r;
            cVar.l(appCompatTextView2 != null ? appCompatTextView2.getTextColors() : null);
        } else if (this.f12164n && (appCompatTextView = this.f12167p) != null) {
            cVar.l(appCompatTextView.getTextColors());
        } else if (z13 && (colorStateList = this.f12159k0) != null && cVar.f21609k != colorStateList) {
            cVar.f21609k = colorStateList;
            cVar.j(false);
        }
        EndCompoundLayout endCompoundLayout = this.f12143c;
        StartCompoundLayout startCompoundLayout = this.f12141b;
        if (z12 || !this.f12183x0 || (isEnabled() && z13)) {
            if (z11 || this.f12179v0) {
                ValueAnimator valueAnimator = this.f12187z0;
                if (valueAnimator != null && valueAnimator.isRunning()) {
                    this.f12187z0.cancel();
                }
                if (z10 && this.f12185y0) {
                    b(1.0f);
                } else {
                    cVar.o(1.0f);
                }
                this.f12179v0 = false;
                if (g()) {
                    l();
                }
                EditText editText3 = this.f12147e;
                x(editText3 != null ? editText3.getText() : null);
                startCompoundLayout.j = false;
                startCompoundLayout.e();
                endCompoundLayout.f12107r = false;
                endCompoundLayout.n();
                return;
            }
            return;
        }
        if (z11 || !this.f12179v0) {
            ValueAnimator valueAnimator2 = this.f12187z0;
            if (valueAnimator2 != null && valueAnimator2.isRunning()) {
                this.f12187z0.cancel();
            }
            if (z10 && this.f12185y0) {
                b(0.0f);
            } else {
                cVar.o(0.0f);
            }
            if (g() && !((i) this.G).H.f12211r.isEmpty() && g()) {
                ((i) this.G).u(0.0f, 0.0f, 0.0f, 0.0f);
            }
            this.f12179v0 = true;
            AppCompatTextView appCompatTextView3 = this.u;
            if (appCompatTextView3 != null && this.f12175t) {
                appCompatTextView3.setText((CharSequence) null);
                androidx.transition.l.a(this.f12139a, this.f12184y);
                this.u.setVisibility(4);
            }
            startCompoundLayout.j = true;
            startCompoundLayout.e();
            endCompoundLayout.f12107r = true;
            endCompoundLayout.n();
        }
    }

    public final void x(Editable editable) {
        ((a3.c) this.f12166o).getClass();
        int length = editable != null ? editable.length() : 0;
        FrameLayout frameLayout = this.f12139a;
        if (length != 0 || this.f12179v0) {
            AppCompatTextView appCompatTextView = this.u;
            if (appCompatTextView == null || !this.f12175t) {
                return;
            }
            appCompatTextView.setText((CharSequence) null);
            androidx.transition.l.a(frameLayout, this.f12184y);
            this.u.setVisibility(4);
            return;
        }
        if (this.u == null || !this.f12175t || TextUtils.isEmpty(this.f12173s)) {
            return;
        }
        this.u.setText(this.f12173s);
        androidx.transition.l.a(frameLayout, this.f12182x);
        this.u.setVisibility(0);
        this.u.bringToFront();
    }

    public final void y(boolean z10, boolean z11) {
        int defaultColor = this.o0.getDefaultColor();
        int colorForState = this.o0.getColorForState(new int[]{R.attr.state_hovered, R.attr.state_enabled}, defaultColor);
        int colorForState2 = this.o0.getColorForState(new int[]{R.attr.state_activated, R.attr.state_enabled}, defaultColor);
        if (z10) {
            this.U = colorForState2;
        } else if (z11) {
            this.U = colorForState;
        } else {
            this.U = defaultColor;
        }
    }

    public final void z() {
        AppCompatTextView appCompatTextView;
        EditText editText;
        EditText editText2;
        if (this.G == null || this.P == 0) {
            return;
        }
        boolean z10 = false;
        boolean z11 = isFocused() || ((editText2 = this.f12147e) != null && editText2.hasFocus());
        if (isHovered() || ((editText = this.f12147e) != null && editText.isHovered())) {
            z10 = true;
        }
        if (!isEnabled()) {
            this.U = this.f12176t0;
        } else if (o()) {
            if (this.o0 != null) {
                y(z11, z10);
            } else {
                this.U = getErrorCurrentTextColors();
            }
        } else if (!this.f12164n || (appCompatTextView = this.f12167p) == null) {
            if (z11) {
                this.U = this.f12165n0;
            } else if (z10) {
                this.U = this.f12163m0;
            } else {
                this.U = this.f12161l0;
            }
        } else if (this.o0 != null) {
            y(z11, z10);
        } else {
            this.U = appCompatTextView.getCurrentTextColor();
        }
        if (Build.VERSION.SDK_INT >= 29) {
            r();
        }
        EndCompoundLayout endCompoundLayout = this.f12143c;
        TextInputLayout textInputLayout = endCompoundLayout.f12091a;
        CheckableImageButton checkableImageButton = endCompoundLayout.f12097g;
        TextInputLayout textInputLayout2 = endCompoundLayout.f12091a;
        endCompoundLayout.l();
        r.c(textInputLayout2, endCompoundLayout.f12093c, endCompoundLayout.f12094d);
        r.c(textInputLayout2, checkableImageButton, endCompoundLayout.f12100k);
        if (endCompoundLayout.b() instanceof p) {
            if (!textInputLayout.o() || checkableImageButton.getDrawable() == null) {
                r.a(textInputLayout, checkableImageButton, endCompoundLayout.f12100k, endCompoundLayout.f12101l);
            } else {
                Drawable drawableMutate = m0.a.g(checkableImageButton.getDrawable()).mutate();
                drawableMutate.setTint(textInputLayout.getErrorCurrentTextColors());
                checkableImageButton.setImageDrawable(drawableMutate);
            }
        }
        StartCompoundLayout startCompoundLayout = this.f12141b;
        r.c(startCompoundLayout.f12128a, startCompoundLayout.f12131d, startCompoundLayout.f12132e);
        if (this.P == 2) {
            int i10 = this.R;
            if (z11 && isEnabled()) {
                this.R = this.T;
            } else {
                this.R = this.S;
            }
            if (this.R != i10 && g() && !this.f12179v0) {
                if (g()) {
                    ((i) this.G).u(0.0f, 0.0f, 0.0f, 0.0f);
                }
                l();
            }
        }
        if (this.P == 1) {
            if (!isEnabled()) {
                this.V = this.f12170q0;
            } else if (z10 && !z11) {
                this.V = this.f12174s0;
            } else if (z11) {
                this.V = this.f12172r0;
            } else {
                this.V = this.f12168p0;
            }
        }
        c();
    }
}
