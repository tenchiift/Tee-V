package d9;

import android.os.Build;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextDirectionHeuristic;
import android.text.TextDirectionHeuristics;
import android.text.TextPaint;
import android.text.TextUtils;
import c5.b0;
import com.google.android.material.textfield.TextInputLayout;
import com.huawei.hms.framework.common.NetworkUtil;
import java.lang.reflect.Constructor;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final int f21627n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static boolean f21628o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static Constructor<StaticLayout> f21629p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static TextDirectionHeuristic f21630q;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public CharSequence f21631a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final TextPaint f21632b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f21633c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f21634d;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f21640k;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public b0 f21642m;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Layout.Alignment f21635e = Layout.Alignment.ALIGN_NORMAL;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f21636f = NetworkUtil.UNAVAILABLE;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f21637g = 0.0f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f21638h = 1.0f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f21639i = f21627n;
    public boolean j = true;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public TextUtils.TruncateAt f21641l = null;

    public static class a extends Exception {
        public a(Exception exc) {
            super("Error thrown initializing StaticLayout " + exc.getMessage(), exc);
        }
    }

    static {
        f21627n = Build.VERSION.SDK_INT >= 23 ? 1 : 0;
    }

    public f(CharSequence charSequence, TextPaint textPaint, int i10) {
        this.f21631a = charSequence;
        this.f21632b = textPaint;
        this.f21633c = i10;
        this.f21634d = charSequence.length();
    }

    public final StaticLayout a() throws a {
        if (this.f21631a == null) {
            this.f21631a = "";
        }
        int iMax = Math.max(0, this.f21633c);
        CharSequence charSequenceEllipsize = this.f21631a;
        int i10 = this.f21636f;
        TextPaint textPaint = this.f21632b;
        if (i10 == 1) {
            charSequenceEllipsize = TextUtils.ellipsize(charSequenceEllipsize, textPaint, iMax, this.f21641l);
        }
        int iMin = Math.min(charSequenceEllipsize.length(), this.f21634d);
        this.f21634d = iMin;
        int i11 = Build.VERSION.SDK_INT;
        if (i11 < 23) {
            if (!f21628o) {
                try {
                    f21630q = this.f21640k && i11 >= 23 ? TextDirectionHeuristics.RTL : TextDirectionHeuristics.LTR;
                    Class cls = Integer.TYPE;
                    Class cls2 = Float.TYPE;
                    Constructor<StaticLayout> declaredConstructor = StaticLayout.class.getDeclaredConstructor(CharSequence.class, cls, cls, TextPaint.class, cls, Layout.Alignment.class, TextDirectionHeuristic.class, cls2, cls2, Boolean.TYPE, TextUtils.TruncateAt.class, cls, cls);
                    f21629p = declaredConstructor;
                    declaredConstructor.setAccessible(true);
                    f21628o = true;
                } catch (Exception e10) {
                    throw new a(e10);
                }
            }
            try {
                Constructor<StaticLayout> constructor = f21629p;
                constructor.getClass();
                Integer numValueOf = Integer.valueOf(this.f21634d);
                Integer numValueOf2 = Integer.valueOf(iMax);
                Layout.Alignment alignment = this.f21635e;
                TextDirectionHeuristic textDirectionHeuristic = f21630q;
                textDirectionHeuristic.getClass();
                return constructor.newInstance(charSequenceEllipsize, 0, numValueOf, textPaint, numValueOf2, alignment, textDirectionHeuristic, Float.valueOf(1.0f), Float.valueOf(0.0f), Boolean.valueOf(this.j), null, Integer.valueOf(iMax), Integer.valueOf(this.f21636f));
            } catch (Exception e11) {
                throw new a(e11);
            }
        }
        if (this.f21640k && this.f21636f == 1) {
            this.f21635e = Layout.Alignment.ALIGN_OPPOSITE;
        }
        StaticLayout.Builder builderObtain = StaticLayout.Builder.obtain(charSequenceEllipsize, 0, iMin, textPaint, iMax);
        builderObtain.setAlignment(this.f21635e);
        builderObtain.setIncludePad(this.j);
        builderObtain.setTextDirection(this.f21640k ? TextDirectionHeuristics.RTL : TextDirectionHeuristics.LTR);
        TextUtils.TruncateAt truncateAt = this.f21641l;
        if (truncateAt != null) {
            builderObtain.setEllipsize(truncateAt);
        }
        builderObtain.setMaxLines(this.f21636f);
        float f10 = this.f21637g;
        if (f10 != 0.0f || this.f21638h != 1.0f) {
            builderObtain.setLineSpacing(f10, this.f21638h);
        }
        if (this.f21636f > 1) {
            builderObtain.setHyphenationFrequency(this.f21639i);
        }
        b0 b0Var = this.f21642m;
        if (b0Var != null) {
            TextInputLayout textInputLayout = (TextInputLayout) b0Var.f4923a;
            if (i11 >= 23) {
                builderObtain.setBreakStrategy(textInputLayout.u.getBreakStrategy());
            } else {
                int[][] iArr = TextInputLayout.D0;
            }
        }
        return builderObtain.build();
    }
}
