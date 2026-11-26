package d9;

import android.animation.TimeInterpolator;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.os.Build;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.Log;
import android.view.Gravity;
import com.google.android.material.textfield.TextInputLayout;

/* JADX INFO: loaded from: classes.dex */
public final class c {
    public CharSequence B;
    public CharSequence C;
    public boolean D;
    public float F;
    public float G;
    public float H;
    public float I;
    public float J;
    public int K;
    public int L;
    public int[] M;
    public boolean N;
    public final TextPaint O;
    public final TextPaint P;
    public TimeInterpolator Q;
    public TimeInterpolator R;
    public float S;
    public float T;
    public float U;
    public ColorStateList V;
    public float W;
    public float X;
    public float Y;
    public StaticLayout Z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TextInputLayout f21590a;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public float f21591a0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f21592b;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public float f21593b0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Rect f21594c;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public float f21595c0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Rect f21596d;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public CharSequence f21597d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final RectF f21598e;
    public ColorStateList j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ColorStateList f21609k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public boolean f21610k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f21611l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public float f21612m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public float f21613n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f21614o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public float f21615p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public float f21616q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public float f21617r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public Typeface f21618s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public Typeface f21619t;
    public Typeface u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public Typeface f21620v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public Typeface f21621w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public Typeface f21622x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public Typeface f21623y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public i9.a f21624z;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f21600f = 16;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f21602g = 16;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f21604h = 15.0f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f21606i = 15.0f;
    public final TextUtils.TruncateAt A = TextUtils.TruncateAt.END;
    public final boolean E = true;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public int f21599e0 = 1;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public int f21601f0 = 1;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public final float f21603g0 = 1.0f;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public final int f21605h0 = f.f21627n;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public int f21607i0 = -1;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public int f21608j0 = -1;

    public c(TextInputLayout textInputLayout) {
        this.f21590a = textInputLayout;
        TextPaint textPaint = new TextPaint(129);
        this.O = textPaint;
        this.P = new TextPaint(textPaint);
        this.f21596d = new Rect();
        this.f21594c = new Rect();
        this.f21598e = new RectF();
        i(textInputLayout.getContext().getResources().getConfiguration());
    }

    public static int a(int i10, float f10, int i11) {
        float f11 = 1.0f - f10;
        return Color.argb(Math.round((Color.alpha(i11) * f10) + (Color.alpha(i10) * f11)), Math.round((Color.red(i11) * f10) + (Color.red(i10) * f11)), Math.round((Color.green(i11) * f10) + (Color.green(i10) * f11)), Math.round((Color.blue(i11) * f10) + (Color.blue(i10) * f11)));
    }

    public static float h(float f10, float f11, float f12, TimeInterpolator timeInterpolator) {
        if (timeInterpolator != null) {
            f12 = timeInterpolator.getInterpolation(f12);
        }
        return o8.a.a(f10, f11, f12);
    }

    public static boolean k(Rect rect, int i10, int i11, int i12, int i13) {
        return rect.left == i10 && rect.top == i11 && rect.right == i12 && rect.bottom == i13;
    }

    public final void b() {
        float f10 = this.f21592b;
        Rect rect = this.f21594c;
        float f11 = rect.left;
        Rect rect2 = this.f21596d;
        float fH = h(f11, rect2.left, f10, this.Q);
        RectF rectF = this.f21598e;
        rectF.left = fH;
        rectF.top = h(this.f21612m, this.f21613n, f10, this.Q);
        rectF.right = h(rect.right, rect2.right, f10, this.Q);
        rectF.bottom = h(rect.bottom, rect2.bottom, f10, this.Q);
        this.f21616q = h(this.f21614o, this.f21615p, f10, this.Q);
        this.f21617r = h(this.f21612m, this.f21613n, f10, this.Q);
        d(f10, false);
        TextInputLayout textInputLayout = this.f21590a;
        textInputLayout.postInvalidateOnAnimation();
        l1.b bVar = o8.a.f29733b;
        this.f21593b0 = 1.0f - h(0.0f, 1.0f, 1.0f - f10, bVar);
        textInputLayout.postInvalidateOnAnimation();
        this.f21595c0 = h(1.0f, 0.0f, f10, bVar);
        textInputLayout.postInvalidateOnAnimation();
        ColorStateList colorStateList = this.f21609k;
        ColorStateList colorStateList2 = this.j;
        TextPaint textPaint = this.O;
        if (colorStateList != colorStateList2) {
            textPaint.setColor(a(g(colorStateList2), f10, g(this.f21609k)));
        } else {
            textPaint.setColor(g(colorStateList));
        }
        float f12 = this.W;
        float f13 = this.X;
        if (f12 != f13) {
            textPaint.setLetterSpacing(h(f13, f12, f10, bVar));
        } else {
            textPaint.setLetterSpacing(f12);
        }
        this.H = o8.a.a(0.0f, this.S, f10);
        this.I = o8.a.a(0.0f, this.T, f10);
        this.J = o8.a.a(0.0f, this.U, f10);
        int iA = a(0, f10, g(this.V));
        this.K = iA;
        textPaint.setShadowLayer(this.H, this.I, this.J, iA);
        textInputLayout.postInvalidateOnAnimation();
    }

    public final boolean c(CharSequence charSequence) {
        boolean z10 = this.f21590a.getLayoutDirection() == 1;
        if (this.E) {
            return (z10 ? r0.c.f31853d : r0.c.f31852c).b(charSequence, charSequence.length());
        }
        return z10;
    }

    public final void d(float f10, boolean z10) {
        float f11;
        Typeface typeface;
        float f12;
        if (this.B == null) {
            return;
        }
        float fWidth = this.f21596d.width();
        float fWidth2 = this.f21594c.width();
        if (Math.abs(f10 - 1.0f) < 1.0E-5f) {
            f11 = p() ? this.f21606i : this.f21604h;
            f12 = p() ? this.W : this.X;
            this.F = p() ? 1.0f : h(this.f21604h, this.f21606i, f10, this.R) / this.f21604h;
            if (!p()) {
                fWidth = fWidth2;
            }
            typeface = this.f21618s;
            fWidth2 = fWidth;
        } else {
            f11 = this.f21604h;
            float f13 = this.X;
            typeface = this.f21620v;
            if (Math.abs(f10 - 0.0f) < 1.0E-5f) {
                this.F = 1.0f;
            } else {
                this.F = h(this.f21604h, this.f21606i, f10, this.R) / this.f21604h;
            }
            float f14 = this.f21606i / this.f21604h;
            float f15 = fWidth2 * f14;
            if (!z10 && f15 > fWidth && p()) {
                fWidth2 = Math.min(fWidth / f14, fWidth2);
            }
            f12 = f13;
        }
        int i10 = f10 < 0.5f ? this.f21599e0 : this.f21601f0;
        TextPaint textPaint = this.O;
        boolean z11 = false;
        if (fWidth2 > 0.0f) {
            boolean z12 = this.G != f11;
            boolean z13 = this.Y != f12;
            boolean z14 = this.f21623y != typeface;
            StaticLayout staticLayout = this.Z;
            boolean z15 = z12 || z13 || (staticLayout != null && (fWidth2 > ((float) staticLayout.getWidth()) ? 1 : (fWidth2 == ((float) staticLayout.getWidth()) ? 0 : -1)) != 0) || z14 || (this.L != i10) || this.N;
            this.G = f11;
            this.Y = f12;
            this.f21623y = typeface;
            this.N = false;
            this.L = i10;
            textPaint.setLinearText(this.F != 1.0f);
            z11 = z15;
        }
        if (this.C == null || z11) {
            textPaint.setTextSize(this.G);
            textPaint.setTypeface(this.f21623y);
            textPaint.setLetterSpacing(this.Y);
            boolean zC = c(this.B);
            this.D = zC;
            StaticLayout staticLayoutE = e(((this.f21599e0 > 1 || this.f21601f0 > 1) && !zC) ? i10 : 1, textPaint, this.B, fWidth2 * (p() ? 1.0f : this.F), this.D);
            this.Z = staticLayoutE;
            this.C = staticLayoutE.getText();
        }
    }

    public final StaticLayout e(int i10, TextPaint textPaint, CharSequence charSequence, float f10, boolean z10) {
        Layout.Alignment alignment;
        StaticLayout staticLayoutA = null;
        try {
            if (i10 == 1) {
                alignment = Layout.Alignment.ALIGN_NORMAL;
            } else {
                int absoluteGravity = Gravity.getAbsoluteGravity(this.f21600f, this.D ? 1 : 0) & 7;
                if (absoluteGravity == 1) {
                    alignment = Layout.Alignment.ALIGN_CENTER;
                } else if (absoluteGravity != 5) {
                    alignment = this.D ? Layout.Alignment.ALIGN_OPPOSITE : Layout.Alignment.ALIGN_NORMAL;
                } else {
                    alignment = this.D ? Layout.Alignment.ALIGN_NORMAL : Layout.Alignment.ALIGN_OPPOSITE;
                }
            }
            f fVar = new f(charSequence, textPaint, (int) f10);
            fVar.f21641l = this.A;
            fVar.f21640k = z10;
            fVar.f21635e = alignment;
            fVar.j = false;
            fVar.f21636f = i10;
            float f11 = this.f21603g0;
            fVar.f21637g = 0.0f;
            fVar.f21638h = f11;
            fVar.f21639i = this.f21605h0;
            fVar.f21642m = null;
            staticLayoutA = fVar.a();
        } catch (f.a e10) {
            Log.e("CollapsingTextHelper", e10.getCause().getMessage(), e10);
        }
        staticLayoutA.getClass();
        return staticLayoutA;
    }

    public final float f() {
        int i10 = this.f21607i0;
        if (i10 != -1) {
            return i10;
        }
        float f10 = this.f21606i;
        TextPaint textPaint = this.P;
        textPaint.setTextSize(f10);
        textPaint.setTypeface(this.f21618s);
        textPaint.setLetterSpacing(this.W);
        return -textPaint.ascent();
    }

    public final int g(ColorStateList colorStateList) {
        if (colorStateList == null) {
            return 0;
        }
        int[] iArr = this.M;
        return iArr != null ? colorStateList.getColorForState(iArr, 0) : colorStateList.getDefaultColor();
    }

    public final void i(Configuration configuration) {
        if (Build.VERSION.SDK_INT >= 31) {
            Typeface typeface = this.u;
            if (typeface != null) {
                this.f21619t = i9.f.a(configuration, typeface);
            }
            Typeface typeface2 = this.f21622x;
            if (typeface2 != null) {
                this.f21621w = i9.f.a(configuration, typeface2);
            }
            Typeface typeface3 = this.f21619t;
            if (typeface3 == null) {
                typeface3 = this.u;
            }
            this.f21618s = typeface3;
            Typeface typeface4 = this.f21621w;
            if (typeface4 == null) {
                typeface4 = this.f21622x;
            }
            this.f21620v = typeface4;
            j(true);
        }
    }

    public final void j(boolean z10) {
        float fMeasureText;
        TextInputLayout textInputLayout = this.f21590a;
        if ((textInputLayout.getHeight() <= 0 || textInputLayout.getWidth() <= 0) && !z10) {
            return;
        }
        d(1.0f, z10);
        CharSequence charSequence = this.C;
        TextPaint textPaint = this.O;
        if (charSequence != null && this.Z != null) {
            this.f21597d0 = p() ? TextUtils.ellipsize(this.C, textPaint, this.Z.getWidth(), this.A) : this.C;
        }
        CharSequence charSequence2 = this.f21597d0;
        if (charSequence2 != null) {
            this.f21591a0 = textPaint.measureText(charSequence2, 0, charSequence2.length());
        } else {
            this.f21591a0 = 0.0f;
        }
        int absoluteGravity = Gravity.getAbsoluteGravity(this.f21602g, this.D ? 1 : 0);
        int i10 = absoluteGravity & 112;
        Rect rect = this.f21596d;
        if (i10 == 48) {
            this.f21613n = rect.top;
        } else if (i10 != 80) {
            this.f21613n = rect.centerY() - ((textPaint.descent() - textPaint.ascent()) / 2.0f);
        } else {
            this.f21613n = textPaint.ascent() + rect.bottom;
        }
        int i11 = absoluteGravity & 8388615;
        if (i11 == 1) {
            this.f21615p = rect.centerX() - (this.f21591a0 / 2.0f);
        } else if (i11 != 5) {
            this.f21615p = rect.left;
        } else {
            this.f21615p = rect.right - this.f21591a0;
        }
        if (this.f21591a0 <= rect.width()) {
            float f10 = this.f21615p;
            float fMax = Math.max(0.0f, rect.left - f10) + f10;
            this.f21615p = fMax;
            this.f21615p = Math.min(0.0f, rect.right - (this.f21591a0 + fMax)) + fMax;
        }
        float f11 = this.f21606i;
        TextPaint textPaint2 = this.P;
        textPaint2.setTextSize(f11);
        textPaint2.setTypeface(this.f21618s);
        textPaint2.setLetterSpacing(this.W);
        if (textPaint2.descent() + (-textPaint2.ascent()) <= rect.height()) {
            float f12 = this.f21613n;
            float fMax2 = Math.max(0.0f, rect.top - f12) + f12;
            this.f21613n = fMax2;
            this.f21613n = Math.min(0.0f, rect.bottom - (f() + fMax2)) + fMax2;
        }
        d(0.0f, z10);
        StaticLayout staticLayout = this.Z;
        float height = staticLayout != null ? staticLayout.getHeight() : 0.0f;
        StaticLayout staticLayout2 = this.Z;
        if (staticLayout2 == null || this.f21599e0 <= 1) {
            CharSequence charSequence3 = this.C;
            fMeasureText = charSequence3 != null ? textPaint.measureText(charSequence3, 0, charSequence3.length()) : 0.0f;
        } else {
            fMeasureText = staticLayout2.getWidth();
        }
        StaticLayout staticLayout3 = this.Z;
        this.f21611l = staticLayout3 != null ? staticLayout3.getLineCount() : 0;
        int absoluteGravity2 = Gravity.getAbsoluteGravity(this.f21600f, this.D ? 1 : 0);
        int i12 = absoluteGravity2 & 112;
        Rect rect2 = this.f21594c;
        if (i12 == 48) {
            this.f21612m = rect2.top;
        } else if (i12 != 80) {
            this.f21612m = rect2.centerY() - (height / 2.0f);
        } else {
            this.f21612m = (rect2.bottom - height) + (this.f21610k0 ? textPaint.descent() : 0.0f);
        }
        int i13 = absoluteGravity2 & 8388615;
        if (i13 == 1) {
            this.f21614o = rect2.centerX() - (fMeasureText / 2.0f);
        } else if (i13 != 5) {
            this.f21614o = rect2.left;
        } else {
            this.f21614o = rect2.right - fMeasureText;
        }
        d(this.f21592b, false);
        textInputLayout.postInvalidateOnAnimation();
        b();
    }

    public final void l(ColorStateList colorStateList) {
        if (this.f21609k == colorStateList && this.j == colorStateList) {
            return;
        }
        this.f21609k = colorStateList;
        this.j = colorStateList;
        j(false);
    }

    public final boolean m(Typeface typeface) {
        i9.a aVar = this.f21624z;
        if (aVar != null) {
            aVar.f24483c = true;
        }
        if (this.u == typeface) {
            return false;
        }
        this.u = typeface;
        Typeface typefaceA = i9.f.a(this.f21590a.getContext().getResources().getConfiguration(), typeface);
        this.f21619t = typefaceA;
        if (typefaceA == null) {
            typefaceA = this.u;
        }
        this.f21618s = typefaceA;
        return true;
    }

    public final boolean n(Typeface typeface) {
        if (this.f21622x == typeface) {
            return false;
        }
        this.f21622x = typeface;
        Typeface typefaceA = i9.f.a(this.f21590a.getContext().getResources().getConfiguration(), typeface);
        this.f21621w = typefaceA;
        if (typefaceA == null) {
            typefaceA = this.f21622x;
        }
        this.f21620v = typefaceA;
        return true;
    }

    public final void o(float f10) {
        float fG = androidx.appcompat.widget.i.g(f10, 0.0f, 1.0f);
        if (fG != this.f21592b) {
            this.f21592b = fG;
            b();
        }
    }

    public final boolean p() {
        return this.f21601f0 == 1;
    }
}
