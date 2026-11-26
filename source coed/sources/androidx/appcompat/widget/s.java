package androidx.appcompat.widget;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.LocaleList;
import android.text.TextUtils;
import android.text.method.PasswordTransformationMethod;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.util.Arrays;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class s {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TextView f2120a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public o0 f2121b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public o0 f2122c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public o0 f2123d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public o0 f2124e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public o0 f2125f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public o0 f2126g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public o0 f2127h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final u f2128i;
    public int j = 0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f2129k = -1;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Typeface f2130l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f2131m;

    public class a extends k0.h.d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ int f2132a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f2133b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ WeakReference f2134c;

        public a(int i10, int i11, WeakReference weakReference) {
            this.f2132a = i10;
            this.f2133b = i11;
            this.f2134c = weakReference;
        }

        @Override // k0.h.d
        public final void b(int i10) {
        }

        @Override // k0.h.d
        public final void c(Typeface typeface) {
            int i10;
            if (Build.VERSION.SDK_INT >= 28 && (i10 = this.f2132a) != -1) {
                typeface = e.a(typeface, i10, (this.f2133b & 2) != 0);
            }
            s sVar = s.this;
            if (sVar.f2131m) {
                sVar.f2130l = typeface;
                TextView textView = (TextView) this.f2134c.get();
                if (textView != null) {
                    if (textView.isAttachedToWindow()) {
                        textView.post(new t(textView, typeface, sVar.j));
                    } else {
                        textView.setTypeface(typeface, sVar.j);
                    }
                }
            }
        }
    }

    public static class b {
        public static Locale a(String str) {
            return Locale.forLanguageTag(str);
        }
    }

    public static class c {
        public static LocaleList a(String str) {
            return LocaleList.forLanguageTags(str);
        }

        public static void b(TextView textView, LocaleList localeList) {
            textView.setTextLocales(localeList);
        }
    }

    public static class d {
        public static int a(TextView textView) {
            return textView.getAutoSizeStepGranularity();
        }

        public static void b(TextView textView, int i10, int i11, int i12, int i13) {
            textView.setAutoSizeTextTypeUniformWithConfiguration(i10, i11, i12, i13);
        }

        public static void c(TextView textView, int[] iArr, int i10) {
            textView.setAutoSizeTextTypeUniformWithPresetSizes(iArr, i10);
        }

        public static boolean d(TextView textView, String str) {
            return textView.setFontVariationSettings(str);
        }
    }

    public static class e {
        public static Typeface a(Typeface typeface, int i10, boolean z10) {
            return Typeface.create(typeface, i10, z10);
        }
    }

    public s(TextView textView) {
        this.f2120a = textView;
        this.f2128i = new u(textView);
    }

    public static o0 c(Context context, f fVar, int i10) {
        ColorStateList colorStateListI;
        synchronized (fVar) {
            colorStateListI = fVar.f2028a.i(i10, context);
        }
        if (colorStateListI == null) {
            return null;
        }
        o0 o0Var = new o0();
        o0Var.f2110d = true;
        o0Var.f2107a = colorStateListI;
        return o0Var;
    }

    public static void h(EditorInfo editorInfo, InputConnection inputConnection, TextView textView) {
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 30 || inputConnection == null) {
            return;
        }
        CharSequence text = textView.getText();
        if (i10 >= 30) {
            v0.a.C0374a.a(editorInfo, text);
            return;
        }
        text.getClass();
        if (i10 >= 30) {
            v0.a.C0374a.a(editorInfo, text);
            return;
        }
        int i11 = editorInfo.initialSelStart;
        int i12 = editorInfo.initialSelEnd;
        int i13 = i11 > i12 ? i12 : i11;
        if (i11 <= i12) {
            i11 = i12;
        }
        int length = text.length();
        if (i13 < 0 || i11 > length) {
            v0.a.c(editorInfo, null, 0, 0);
            return;
        }
        int i14 = editorInfo.inputType & 4095;
        if (i14 == 129 || i14 == 225 || i14 == 18) {
            v0.a.c(editorInfo, null, 0, 0);
            return;
        }
        if (length <= 2048) {
            v0.a.c(editorInfo, text, i13, i11);
            return;
        }
        int i15 = i11 - i13;
        int i16 = i15 > 1024 ? 0 : i15;
        int i17 = 2048 - i16;
        int iMin = Math.min(text.length() - i11, i17 - Math.min(i13, (int) (((double) i17) * 0.8d)));
        int iMin2 = Math.min(i13, i17 - iMin);
        int i18 = i13 - iMin2;
        if (Character.isLowSurrogate(text.charAt(i18))) {
            i18++;
            iMin2--;
        }
        if (Character.isHighSurrogate(text.charAt((i11 + iMin) - 1))) {
            iMin--;
        }
        int i19 = iMin2 + i16;
        v0.a.c(editorInfo, i16 != i15 ? TextUtils.concat(text.subSequence(i18, i18 + iMin2), text.subSequence(i11, iMin + i11)) : text.subSequence(i18, i19 + iMin + i18), iMin2, i19);
    }

    public final void a(Drawable drawable, o0 o0Var) {
        if (drawable == null || o0Var == null) {
            return;
        }
        f.e(drawable, o0Var, this.f2120a.getDrawableState());
    }

    public final void b() {
        o0 o0Var = this.f2121b;
        TextView textView = this.f2120a;
        if (o0Var != null || this.f2122c != null || this.f2123d != null || this.f2124e != null) {
            Drawable[] compoundDrawables = textView.getCompoundDrawables();
            a(compoundDrawables[0], this.f2121b);
            a(compoundDrawables[1], this.f2122c);
            a(compoundDrawables[2], this.f2123d);
            a(compoundDrawables[3], this.f2124e);
        }
        if (this.f2125f == null && this.f2126g == null) {
            return;
        }
        Drawable[] compoundDrawablesRelative = textView.getCompoundDrawablesRelative();
        a(compoundDrawablesRelative[0], this.f2125f);
        a(compoundDrawablesRelative[2], this.f2126g);
    }

    public final ColorStateList d() {
        o0 o0Var = this.f2127h;
        if (o0Var != null) {
            return o0Var.f2107a;
        }
        return null;
    }

    public final PorterDuff.Mode e() {
        o0 o0Var = this.f2127h;
        if (o0Var != null) {
            return o0Var.f2108b;
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:279:0x045c  */
    /* JADX WARN: Code duplicated, block: B:281:0x0461  */
    /* JADX WARN: Code duplicated, block: B:284:0x0468 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:285:0x046a  */
    /* JADX WARN: Code duplicated, block: B:287:0x046f  */
    /* JADX WARN: Code duplicated, block: B:289:0x0475  */
    /* JADX WARN: Code duplicated, block: B:291:0x0479  */
    /* JADX WARN: Code duplicated, block: B:294:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:47:0x00ff  */
    /* JADX WARN: Code duplicated, block: B:49:0x0106  */
    /* JADX WARN: Code duplicated, block: B:54:0x0118  */
    /* JADX WARN: Multi-variable type inference failed */
    @SuppressLint({"NewApi"})
    public final void f(AttributeSet attributeSet, int i10) {
        String string;
        boolean z10;
        boolean z11;
        ColorStateList colorStateListA;
        ColorStateList colorStateListA2;
        ColorStateList colorStateListA3;
        String string2;
        f fVar;
        int i11;
        int i12;
        float dimensionPixelSize;
        int i13;
        ColorStateList colorStateList;
        int resourceId;
        int resourceId2;
        int i14;
        TextView textView = this.f2120a;
        Context context = textView.getContext();
        f fVarA = f.a();
        int[] iArr = i.a.f24164h;
        q0 q0VarE = q0.e(context, attributeSet, iArr, i10);
        t0.i0.p(textView, textView.getContext(), iArr, attributeSet, q0VarE.f2114b, i10);
        TypedArray typedArray = q0VarE.f2114b;
        int resourceId3 = typedArray.getResourceId(0, -1);
        if (typedArray.hasValue(3)) {
            this.f2121b = c(context, fVarA, typedArray.getResourceId(3, 0));
        }
        if (typedArray.hasValue(1)) {
            this.f2122c = c(context, fVarA, typedArray.getResourceId(1, 0));
        }
        if (typedArray.hasValue(4)) {
            this.f2123d = c(context, fVarA, typedArray.getResourceId(4, 0));
        }
        if (typedArray.hasValue(2)) {
            this.f2124e = c(context, fVarA, typedArray.getResourceId(2, 0));
        }
        if (typedArray.hasValue(5)) {
            this.f2125f = c(context, fVarA, typedArray.getResourceId(5, 0));
        }
        if (typedArray.hasValue(6)) {
            this.f2126g = c(context, fVarA, typedArray.getResourceId(6, 0));
        }
        q0VarE.f();
        boolean z12 = textView.getTransformationMethod() instanceof PasswordTransformationMethod;
        int[] iArr2 = i.a.f24177w;
        if (resourceId3 != -1) {
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(resourceId3, iArr2);
            q0 q0Var = new q0(context, typedArrayObtainStyledAttributes);
            if (z12 || !typedArrayObtainStyledAttributes.hasValue(14)) {
                z10 = false;
                z11 = false;
            } else {
                z11 = typedArrayObtainStyledAttributes.getBoolean(14, false);
                z10 = true;
            }
            n(context, q0Var);
            int i15 = Build.VERSION.SDK_INT;
            if (i15 < 23) {
                colorStateListA = typedArrayObtainStyledAttributes.hasValue(3) ? q0Var.a(3) : null;
                colorStateListA2 = typedArrayObtainStyledAttributes.hasValue(4) ? q0Var.a(4) : null;
                if (typedArrayObtainStyledAttributes.hasValue(5)) {
                    colorStateListA3 = q0Var.a(5);
                    i14 = 15;
                } else {
                    i14 = 15;
                }
                if (typedArrayObtainStyledAttributes.hasValue(i14)) {
                    string2 = typedArrayObtainStyledAttributes.getString(i14);
                } else {
                    string2 = null;
                }
                if (i15 >= 26 || !typedArrayObtainStyledAttributes.hasValue(13)) {
                    string = null;
                } else {
                    string = typedArrayObtainStyledAttributes.getString(13);
                }
                q0Var.f();
            } else {
                i14 = 15;
                colorStateListA = null;
                colorStateListA2 = null;
            }
            colorStateListA3 = null;
            if (typedArrayObtainStyledAttributes.hasValue(i14)) {
                string2 = typedArrayObtainStyledAttributes.getString(i14);
            } else {
                string2 = null;
            }
            if (i15 >= 26) {
                string = null;
            } else {
                string = null;
            }
            q0Var.f();
        } else {
            string = null;
            z10 = false;
            z11 = false;
            colorStateListA = null;
            colorStateListA2 = null;
            colorStateListA3 = null;
            string2 = null;
        }
        TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, iArr2, i10, 0);
        q0 q0Var2 = new q0(context, typedArrayObtainStyledAttributes2);
        if (!z12 && typedArrayObtainStyledAttributes2.hasValue(14)) {
            z11 = typedArrayObtainStyledAttributes2.getBoolean(14, false);
            z10 = true;
        }
        boolean z13 = z11;
        int i16 = Build.VERSION.SDK_INT;
        if (i16 < 23) {
            if (typedArrayObtainStyledAttributes2.hasValue(3)) {
                colorStateListA = q0Var2.a(3);
            }
            if (typedArrayObtainStyledAttributes2.hasValue(4)) {
                colorStateListA2 = q0Var2.a(4);
            }
            if (typedArrayObtainStyledAttributes2.hasValue(5)) {
                colorStateListA3 = q0Var2.a(5);
            }
        }
        ColorStateList colorStateList2 = colorStateListA;
        ColorStateList colorStateList3 = colorStateListA2;
        ColorStateList colorStateList4 = colorStateListA3;
        if (typedArrayObtainStyledAttributes2.hasValue(15)) {
            string2 = typedArrayObtainStyledAttributes2.getString(15);
        }
        String str = string2;
        if (i16 >= 26 && typedArrayObtainStyledAttributes2.hasValue(13)) {
            string = typedArrayObtainStyledAttributes2.getString(13);
        }
        if (i16 < 28 || !typedArrayObtainStyledAttributes2.hasValue(0)) {
            fVar = fVarA;
        } else {
            fVar = fVarA;
            if (typedArrayObtainStyledAttributes2.getDimensionPixelSize(0, -1) == 0) {
                textView.setTextSize(0, 0.0f);
            }
        }
        n(context, q0Var2);
        q0Var2.f();
        if (colorStateList2 != null) {
            textView.setTextColor(colorStateList2);
        }
        if (colorStateList3 != null) {
            textView.setHintTextColor(colorStateList3);
        }
        if (colorStateList4 != null) {
            textView.setLinkTextColor(colorStateList4);
        }
        if (!z12 && z10) {
            textView.setAllCaps(z13);
        }
        Typeface typeface = this.f2130l;
        if (typeface != null) {
            if (this.f2129k == -1) {
                textView.setTypeface(typeface, this.j);
            } else {
                textView.setTypeface(typeface);
            }
        }
        if (string != null) {
            d.d(textView, string);
        }
        if (str == null) {
            i11 = 0;
        } else if (i16 >= 24) {
            c.b(textView, c.a(str));
            i11 = 0;
        } else {
            i11 = 0;
            textView.setTextLocale(b.a(str.split(",")[0]));
        }
        u uVar = this.f2128i;
        Context context2 = uVar.j;
        int[] iArr3 = i.a.f24165i;
        TypedArray typedArrayObtainStyledAttributes3 = context2.obtainStyledAttributes(attributeSet, iArr3, i10, i11);
        TextView textView2 = uVar.f2152i;
        t0.i0.p(textView2, textView2.getContext(), iArr3, attributeSet, typedArrayObtainStyledAttributes3, i10);
        if (typedArrayObtainStyledAttributes3.hasValue(5)) {
            uVar.f2144a = typedArrayObtainStyledAttributes3.getInt(5, i11);
        }
        float dimension = typedArrayObtainStyledAttributes3.hasValue(4) ? typedArrayObtainStyledAttributes3.getDimension(4, -1.0f) : -1.0f;
        float dimension2 = typedArrayObtainStyledAttributes3.hasValue(2) ? typedArrayObtainStyledAttributes3.getDimension(2, -1.0f) : -1.0f;
        float dimension3 = typedArrayObtainStyledAttributes3.hasValue(1) ? typedArrayObtainStyledAttributes3.getDimension(1, -1.0f) : -1.0f;
        if (typedArrayObtainStyledAttributes3.hasValue(3) && (resourceId2 = typedArrayObtainStyledAttributes3.getResourceId(3, 0)) > 0) {
            TypedArray typedArrayObtainTypedArray = typedArrayObtainStyledAttributes3.getResources().obtainTypedArray(resourceId2);
            int length = typedArrayObtainTypedArray.length();
            int[] iArr4 = new int[length];
            if (length > 0) {
                for (int i17 = 0; i17 < length; i17++) {
                    iArr4[i17] = typedArrayObtainTypedArray.getDimensionPixelSize(i17, -1);
                }
                uVar.f2149f = u.b(iArr4);
                uVar.i();
            }
            typedArrayObtainTypedArray.recycle();
        }
        typedArrayObtainStyledAttributes3.recycle();
        if (!uVar.j()) {
            uVar.f2144a = 0;
        } else if (uVar.f2144a == 1) {
            if (!uVar.f2150g) {
                DisplayMetrics displayMetrics = context2.getResources().getDisplayMetrics();
                if (dimension2 == -1.0f) {
                    dimension2 = TypedValue.applyDimension(2, 12.0f, displayMetrics);
                }
                if (dimension3 == -1.0f) {
                    dimension3 = TypedValue.applyDimension(2, 112.0f, displayMetrics);
                }
                float f10 = dimension3;
                if (dimension == -1.0f) {
                    dimension = 1.0f;
                }
                uVar.k(dimension2, f10, dimension);
            }
            uVar.h();
        }
        if (c1.f2001c && uVar.f2144a != 0) {
            int[] iArr5 = uVar.f2149f;
            if (iArr5.length > 0) {
                if (d.a(textView) != -1.0f) {
                    d.b(textView, Math.round(uVar.f2147d), Math.round(uVar.f2148e), Math.round(uVar.f2146c), 0);
                } else {
                    d.c(textView, iArr5, 0);
                }
            }
        }
        TypedArray typedArrayObtainStyledAttributes4 = context.obtainStyledAttributes(attributeSet, iArr3);
        int resourceId4 = typedArrayObtainStyledAttributes4.getResourceId(8, -1);
        f fVar2 = fVar;
        Drawable drawableB = resourceId4 != -1 ? fVar2.b(resourceId4, context) : null;
        int resourceId5 = typedArrayObtainStyledAttributes4.getResourceId(13, -1);
        Drawable drawableB2 = resourceId5 != -1 ? fVar2.b(resourceId5, context) : null;
        int resourceId6 = typedArrayObtainStyledAttributes4.getResourceId(9, -1);
        Drawable drawableB3 = resourceId6 != -1 ? fVar2.b(resourceId6, context) : null;
        int resourceId7 = typedArrayObtainStyledAttributes4.getResourceId(6, -1);
        Drawable drawableB4 = resourceId7 != -1 ? fVar2.b(resourceId7, context) : null;
        int resourceId8 = typedArrayObtainStyledAttributes4.getResourceId(10, -1);
        Drawable drawableB5 = resourceId8 != -1 ? fVar2.b(resourceId8, context) : null;
        int resourceId9 = typedArrayObtainStyledAttributes4.getResourceId(7, -1);
        Drawable drawableB6 = resourceId9 != -1 ? fVar2.b(resourceId9, context) : null;
        if (drawableB5 != null || drawableB6 != null) {
            Drawable[] compoundDrawablesRelative = textView.getCompoundDrawablesRelative();
            if (drawableB5 == null) {
                drawableB5 = compoundDrawablesRelative[0];
            }
            if (drawableB2 == null) {
                drawableB2 = compoundDrawablesRelative[1];
            }
            if (drawableB6 == null) {
                drawableB6 = compoundDrawablesRelative[2];
            }
            if (drawableB4 == null) {
                drawableB4 = compoundDrawablesRelative[3];
            }
            textView.setCompoundDrawablesRelativeWithIntrinsicBounds(drawableB5, drawableB2, drawableB6, drawableB4);
        } else if (drawableB != null || drawableB2 != null || drawableB3 != null || drawableB4 != null) {
            Drawable[] compoundDrawablesRelative2 = textView.getCompoundDrawablesRelative();
            Drawable drawable = compoundDrawablesRelative2[0];
            if (drawable == null && compoundDrawablesRelative2[2] == null) {
                Drawable[] compoundDrawables = textView.getCompoundDrawables();
                if (drawableB == null) {
                    drawableB = compoundDrawables[0];
                }
                if (drawableB2 == null) {
                    drawableB2 = compoundDrawables[1];
                }
                if (drawableB3 == null) {
                    drawableB3 = compoundDrawables[2];
                }
                if (drawableB4 == null) {
                    drawableB4 = compoundDrawables[3];
                }
                textView.setCompoundDrawablesWithIntrinsicBounds(drawableB, drawableB2, drawableB3, drawableB4);
            } else {
                if (drawableB2 == null) {
                    drawableB2 = compoundDrawablesRelative2[1];
                }
                if (drawableB4 == null) {
                    drawableB4 = compoundDrawablesRelative2[3];
                }
                textView.setCompoundDrawablesRelativeWithIntrinsicBounds(drawable, drawableB2, compoundDrawablesRelative2[2], drawableB4);
            }
        }
        if (typedArrayObtainStyledAttributes4.hasValue(11)) {
            if (!typedArrayObtainStyledAttributes4.hasValue(11) || (resourceId = typedArrayObtainStyledAttributes4.getResourceId(11, 0)) == 0 || (colorStateList = j0.a.c(resourceId, context)) == null) {
                colorStateList = typedArrayObtainStyledAttributes4.getColorStateList(11);
            }
            if (Build.VERSION.SDK_INT >= 24) {
                w0.f.a.d(textView, colorStateList);
            } else if (textView instanceof w0.i) {
                ((w0.i) textView).setSupportCompoundDrawablesTintList(colorStateList);
            }
        }
        if (typedArrayObtainStyledAttributes4.hasValue(12)) {
            PorterDuff.Mode modeC = b0.c(typedArrayObtainStyledAttributes4.getInt(12, -1), null);
            if (Build.VERSION.SDK_INT >= 24) {
                w0.f.a.e(textView, modeC);
            } else if (textView instanceof w0.i) {
                ((w0.i) textView).setSupportCompoundDrawablesTintMode(modeC);
            }
        }
        int dimensionPixelSize2 = typedArrayObtainStyledAttributes4.getDimensionPixelSize(15, -1);
        int dimensionPixelSize3 = typedArrayObtainStyledAttributes4.getDimensionPixelSize(18, -1);
        if (typedArrayObtainStyledAttributes4.hasValue(19)) {
            TypedValue typedValuePeekValue = typedArrayObtainStyledAttributes4.peekValue(19);
            if (typedValuePeekValue == null || typedValuePeekValue.type != 5) {
                i12 = -1;
                dimensionPixelSize = typedArrayObtainStyledAttributes4.getDimensionPixelSize(19, -1);
            } else {
                int i18 = typedValuePeekValue.data;
                int i19 = i18 & 15;
                dimensionPixelSize = TypedValue.complexToFloat(i18);
                i13 = i19;
                i12 = -1;
            }
            typedArrayObtainStyledAttributes4.recycle();
            if (dimensionPixelSize2 != i12) {
                w0.f.b(textView, dimensionPixelSize2);
            }
            if (dimensionPixelSize3 != i12) {
                w0.f.c(textView, dimensionPixelSize3);
            }
            if (dimensionPixelSize != -1.0f) {
                if (i13 == i12) {
                    w0.f.d(textView, (int) dimensionPixelSize);
                } else if (Build.VERSION.SDK_INT >= 34) {
                    w0.f.d.a(textView, i13, dimensionPixelSize);
                } else {
                    w0.f.d(textView, Math.round(TypedValue.applyDimension(i13, dimensionPixelSize, textView.getResources().getDisplayMetrics())));
                }
            }
        }
        i12 = -1;
        dimensionPixelSize = -1.0f;
        i13 = -1;
        typedArrayObtainStyledAttributes4.recycle();
        if (dimensionPixelSize2 != i12) {
            w0.f.b(textView, dimensionPixelSize2);
        }
        if (dimensionPixelSize3 != i12) {
            w0.f.c(textView, dimensionPixelSize3);
        }
        if (dimensionPixelSize != -1.0f) {
            if (i13 == i12) {
                w0.f.d(textView, (int) dimensionPixelSize);
            } else if (Build.VERSION.SDK_INT >= 34) {
                w0.f.d.a(textView, i13, dimensionPixelSize);
            } else {
                w0.f.d(textView, Math.round(TypedValue.applyDimension(i13, dimensionPixelSize, textView.getResources().getDisplayMetrics())));
            }
        }
    }

    public final void g(int i10, Context context) {
        String string;
        ColorStateList colorStateListA;
        ColorStateList colorStateListA2;
        ColorStateList colorStateListA3;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(i10, i.a.f24177w);
        q0 q0Var = new q0(context, typedArrayObtainStyledAttributes);
        boolean zHasValue = typedArrayObtainStyledAttributes.hasValue(14);
        TextView textView = this.f2120a;
        if (zHasValue) {
            textView.setAllCaps(typedArrayObtainStyledAttributes.getBoolean(14, false));
        }
        int i11 = Build.VERSION.SDK_INT;
        if (i11 < 23) {
            if (typedArrayObtainStyledAttributes.hasValue(3) && (colorStateListA3 = q0Var.a(3)) != null) {
                textView.setTextColor(colorStateListA3);
            }
            if (typedArrayObtainStyledAttributes.hasValue(5) && (colorStateListA2 = q0Var.a(5)) != null) {
                textView.setLinkTextColor(colorStateListA2);
            }
            if (typedArrayObtainStyledAttributes.hasValue(4) && (colorStateListA = q0Var.a(4)) != null) {
                textView.setHintTextColor(colorStateListA);
            }
        }
        if (typedArrayObtainStyledAttributes.hasValue(0) && typedArrayObtainStyledAttributes.getDimensionPixelSize(0, -1) == 0) {
            textView.setTextSize(0, 0.0f);
        }
        n(context, q0Var);
        if (i11 >= 26 && typedArrayObtainStyledAttributes.hasValue(13) && (string = typedArrayObtainStyledAttributes.getString(13)) != null) {
            d.d(textView, string);
        }
        q0Var.f();
        Typeface typeface = this.f2130l;
        if (typeface != null) {
            textView.setTypeface(typeface, this.j);
        }
    }

    public final void i(int i10, int i11, int i12, int i13) throws IllegalArgumentException {
        u uVar = this.f2128i;
        if (uVar.j()) {
            DisplayMetrics displayMetrics = uVar.j.getResources().getDisplayMetrics();
            uVar.k(TypedValue.applyDimension(i13, i10, displayMetrics), TypedValue.applyDimension(i13, i11, displayMetrics), TypedValue.applyDimension(i13, i12, displayMetrics));
            if (uVar.h()) {
                uVar.a();
            }
        }
    }

    public final void j(int[] iArr, int i10) throws IllegalArgumentException {
        u uVar = this.f2128i;
        if (uVar.j()) {
            int length = iArr.length;
            if (length > 0) {
                int[] iArrCopyOf = new int[length];
                if (i10 == 0) {
                    iArrCopyOf = Arrays.copyOf(iArr, length);
                } else {
                    DisplayMetrics displayMetrics = uVar.j.getResources().getDisplayMetrics();
                    for (int i11 = 0; i11 < length; i11++) {
                        iArrCopyOf[i11] = Math.round(TypedValue.applyDimension(i10, iArr[i11], displayMetrics));
                    }
                }
                uVar.f2149f = u.b(iArrCopyOf);
                if (!uVar.i()) {
                    throw new IllegalArgumentException("None of the preset sizes is valid: " + Arrays.toString(iArr));
                }
            } else {
                uVar.f2150g = false;
            }
            if (uVar.h()) {
                uVar.a();
            }
        }
    }

    public final void k(int i10) {
        u uVar = this.f2128i;
        if (uVar.j()) {
            if (i10 == 0) {
                uVar.f2144a = 0;
                uVar.f2147d = -1.0f;
                uVar.f2148e = -1.0f;
                uVar.f2146c = -1.0f;
                uVar.f2149f = new int[0];
                uVar.f2145b = false;
                return;
            }
            if (i10 != 1) {
                throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i10, "Unknown auto-size text type: "));
            }
            DisplayMetrics displayMetrics = uVar.j.getResources().getDisplayMetrics();
            uVar.k(TypedValue.applyDimension(2, 12.0f, displayMetrics), TypedValue.applyDimension(2, 112.0f, displayMetrics), 1.0f);
            if (uVar.h()) {
                uVar.a();
            }
        }
    }

    public final void l(ColorStateList colorStateList) {
        if (this.f2127h == null) {
            this.f2127h = new o0();
        }
        o0 o0Var = this.f2127h;
        o0Var.f2107a = colorStateList;
        o0Var.f2110d = colorStateList != null;
        this.f2121b = o0Var;
        this.f2122c = o0Var;
        this.f2123d = o0Var;
        this.f2124e = o0Var;
        this.f2125f = o0Var;
        this.f2126g = o0Var;
    }

    public final void m(PorterDuff.Mode mode) {
        if (this.f2127h == null) {
            this.f2127h = new o0();
        }
        o0 o0Var = this.f2127h;
        o0Var.f2108b = mode;
        o0Var.f2109c = mode != null;
        this.f2121b = o0Var;
        this.f2122c = o0Var;
        this.f2123d = o0Var;
        this.f2124e = o0Var;
        this.f2125f = o0Var;
        this.f2126g = o0Var;
    }

    public final void n(Context context, q0 q0Var) {
        String string;
        int i10 = this.j;
        TypedArray typedArray = q0Var.f2114b;
        this.j = typedArray.getInt(2, i10);
        int i11 = Build.VERSION.SDK_INT;
        if (i11 >= 28) {
            int i12 = typedArray.getInt(11, -1);
            this.f2129k = i12;
            if (i12 != -1) {
                this.j &= 2;
            }
        }
        if (!typedArray.hasValue(10) && !typedArray.hasValue(12)) {
            if (typedArray.hasValue(1)) {
                this.f2131m = false;
                int i13 = typedArray.getInt(1, 1);
                if (i13 == 1) {
                    this.f2130l = Typeface.SANS_SERIF;
                    return;
                } else if (i13 == 2) {
                    this.f2130l = Typeface.SERIF;
                    return;
                } else {
                    if (i13 != 3) {
                        return;
                    }
                    this.f2130l = Typeface.MONOSPACE;
                    return;
                }
            }
            return;
        }
        this.f2130l = null;
        int i14 = typedArray.hasValue(12) ? 12 : 10;
        int i15 = this.f2129k;
        int i16 = this.j;
        if (!context.isRestricted()) {
            try {
                Typeface typefaceD = q0Var.d(i14, this.j, new a(i15, i16, new WeakReference(this.f2120a)));
                if (typefaceD != null) {
                    if (i11 < 28 || this.f2129k == -1) {
                        this.f2130l = typefaceD;
                    } else {
                        this.f2130l = e.a(Typeface.create(typefaceD, 0), this.f2129k, (this.j & 2) != 0);
                    }
                }
                this.f2131m = this.f2130l == null;
            } catch (Resources.NotFoundException | UnsupportedOperationException unused) {
            }
        }
        if (this.f2130l != null || (string = typedArray.getString(i14)) == null) {
            return;
        }
        if (Build.VERSION.SDK_INT < 28 || this.f2129k == -1) {
            this.f2130l = Typeface.create(string, this.j);
        } else {
            this.f2130l = e.a(Typeface.create(string, 0), this.f2129k, (this.j & 2) != 0);
        }
    }
}
