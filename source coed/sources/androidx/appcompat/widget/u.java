package androidx.appcompat.widget;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.RectF;
import android.os.Build;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextDirectionHeuristic;
import android.text.TextDirectionHeuristics;
import android.text.TextPaint;
import android.text.method.TransformationMethod;
import android.util.Log;
import android.util.TypedValue;
import android.widget.TextView;
import com.huawei.hms.framework.common.NetworkUtil;
import j$.util.concurrent.ConcurrentHashMap;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final class u {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final RectF f2142l = new RectF();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    @SuppressLint({"BanConcurrentHashMap"})
    public static final ConcurrentHashMap<String, Method> f2143m = new ConcurrentHashMap();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f2144a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f2145b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f2146c = -1.0f;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f2147d = -1.0f;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f2148e = -1.0f;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int[] f2149f = new int[0];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f2150g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public TextPaint f2151h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TextView f2152i;
    public final Context j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final d f2153k;

    public static final class a {
        public static StaticLayout a(CharSequence charSequence, Layout.Alignment alignment, int i10, int i11, TextView textView, TextPaint textPaint, d dVar) {
            StaticLayout.Builder builderObtain = StaticLayout.Builder.obtain(charSequence, 0, charSequence.length(), textPaint, i10);
            StaticLayout.Builder hyphenationFrequency = builderObtain.setAlignment(alignment).setLineSpacing(textView.getLineSpacingExtra(), textView.getLineSpacingMultiplier()).setIncludePad(textView.getIncludeFontPadding()).setBreakStrategy(textView.getBreakStrategy()).setHyphenationFrequency(textView.getHyphenationFrequency());
            if (i11 == -1) {
                i11 = NetworkUtil.UNAVAILABLE;
            }
            hyphenationFrequency.setMaxLines(i11);
            try {
                dVar.a(builderObtain, textView);
            } catch (ClassCastException unused) {
                Log.w("ACTVAutoSizeHelper", "Failed to obtain TextDirectionHeuristic, auto size may be incorrect");
            }
            return builderObtain.build();
        }
    }

    public static class b extends d {
        @Override // androidx.appcompat.widget.u.d
        public void a(StaticLayout.Builder builder, TextView textView) {
            builder.setTextDirection((TextDirectionHeuristic) u.e("getTextDirectionHeuristic", textView, TextDirectionHeuristics.FIRSTSTRONG_LTR));
        }
    }

    public static class c extends b {
        @Override // androidx.appcompat.widget.u.b, androidx.appcompat.widget.u.d
        public void a(StaticLayout.Builder builder, TextView textView) {
            builder.setTextDirection(textView.getTextDirectionHeuristic());
        }

        @Override // androidx.appcompat.widget.u.d
        public boolean b(TextView textView) {
            return textView.isHorizontallyScrollable();
        }
    }

    public static class d {
        public void a(StaticLayout.Builder builder, TextView textView) {
        }

        public boolean b(TextView textView) {
            return ((Boolean) u.e("getHorizontallyScrolling", textView, Boolean.FALSE)).booleanValue();
        }
    }

    public u(TextView textView) {
        this.f2152i = textView;
        this.j = textView.getContext();
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 29) {
            this.f2153k = new c();
        } else if (i10 >= 23) {
            this.f2153k = new b();
        } else {
            this.f2153k = new d();
        }
    }

    public static int[] b(int[] iArr) {
        int length = iArr.length;
        if (length != 0) {
            Arrays.sort(iArr);
            ArrayList arrayList = new ArrayList();
            for (int i10 : iArr) {
                if (i10 > 0 && Collections.binarySearch(arrayList, Integer.valueOf(i10)) < 0) {
                    arrayList.add(Integer.valueOf(i10));
                }
            }
            if (length != arrayList.size()) {
                int size = arrayList.size();
                int[] iArr2 = new int[size];
                for (int i11 = 0; i11 < size; i11++) {
                    iArr2[i11] = ((Integer) arrayList.get(i11)).intValue();
                }
                return iArr2;
            }
        }
        return iArr;
    }

    public static Method d(String str) {
        try {
            ConcurrentHashMap<String, Method> concurrentHashMap = f2143m;
            Method declaredMethod = (Method) concurrentHashMap.get(str);
            if (declaredMethod != null || (declaredMethod = TextView.class.getDeclaredMethod(str, null)) == null) {
                return declaredMethod;
            }
            declaredMethod.setAccessible(true);
            concurrentHashMap.put(str, declaredMethod);
            return declaredMethod;
        } catch (Exception e10) {
            Log.w("ACTVAutoSizeHelper", "Failed to retrieve TextView#" + str + "() method", e10);
            return null;
        }
    }

    @SuppressLint({"BanUncheckedReflection"})
    public static Object e(String str, Object obj, Object obj2) {
        try {
            return d(str).invoke(obj, null);
        } catch (Exception e10) {
            Log.w("ACTVAutoSizeHelper", "Failed to invoke TextView#" + str + "() method", e10);
            return obj2;
        }
    }

    public final void a() {
        if (f()) {
            if (this.f2145b) {
                if (this.f2152i.getMeasuredHeight() <= 0 || this.f2152i.getMeasuredWidth() <= 0) {
                    return;
                }
                int measuredWidth = this.f2153k.b(this.f2152i) ? 1048576 : (this.f2152i.getMeasuredWidth() - this.f2152i.getTotalPaddingLeft()) - this.f2152i.getTotalPaddingRight();
                int height = (this.f2152i.getHeight() - this.f2152i.getCompoundPaddingBottom()) - this.f2152i.getCompoundPaddingTop();
                if (measuredWidth <= 0 || height <= 0) {
                    return;
                }
                RectF rectF = f2142l;
                synchronized (rectF) {
                    try {
                        rectF.setEmpty();
                        rectF.right = measuredWidth;
                        rectF.bottom = height;
                        float fC = c(rectF);
                        if (fC != this.f2152i.getTextSize()) {
                            g(0, fC);
                        }
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
            }
            this.f2145b = true;
        }
    }

    public final int c(RectF rectF) {
        CharSequence charSequence;
        StaticLayout staticLayout;
        CharSequence transformation;
        int length = this.f2149f.length;
        if (length == 0) {
            throw new IllegalStateException("No available text sizes to choose from.");
        }
        int i10 = length - 1;
        int i11 = 1;
        int i12 = 0;
        while (i11 <= i10) {
            int i13 = (i11 + i10) / 2;
            int i14 = this.f2149f[i13];
            TextView textView = this.f2152i;
            CharSequence text = textView.getText();
            TransformationMethod transformationMethod = textView.getTransformationMethod();
            CharSequence charSequence2 = (transformationMethod == null || (transformation = transformationMethod.getTransformation(text, textView)) == null) ? text : transformation;
            int maxLines = textView.getMaxLines();
            TextPaint textPaint = this.f2151h;
            if (textPaint == null) {
                this.f2151h = new TextPaint();
            } else {
                textPaint.reset();
            }
            this.f2151h.set(textView.getPaint());
            this.f2151h.setTextSize(i14);
            Layout.Alignment alignment = (Layout.Alignment) e("getLayoutAlignment", textView, Layout.Alignment.ALIGN_NORMAL);
            int iRound = Math.round(rectF.right);
            int i15 = Build.VERSION.SDK_INT;
            TextView textView2 = this.f2152i;
            if (i15 >= 23) {
                staticLayout = a.a(charSequence2, alignment, iRound, maxLines, textView2, this.f2151h, this.f2153k);
                charSequence = charSequence2;
            } else {
                charSequence = charSequence2;
                staticLayout = new StaticLayout(charSequence, this.f2151h, iRound, alignment, textView2.getLineSpacingMultiplier(), textView2.getLineSpacingExtra(), textView2.getIncludeFontPadding());
            }
            if ((maxLines == -1 || (staticLayout.getLineCount() <= maxLines && staticLayout.getLineEnd(staticLayout.getLineCount() - 1) == charSequence.length())) && staticLayout.getHeight() <= rectF.bottom) {
                int i16 = i13 + 1;
                i12 = i11;
                i11 = i16;
            } else {
                i12 = i13 - 1;
                i10 = i12;
            }
        }
        return this.f2149f[i12];
    }

    public final boolean f() {
        return j() && this.f2144a != 0;
    }

    public final void g(int i10, float f10) {
        Context context = this.j;
        float fApplyDimension = TypedValue.applyDimension(i10, f10, (context == null ? Resources.getSystem() : context.getResources()).getDisplayMetrics());
        TextView textView = this.f2152i;
        if (fApplyDimension != textView.getPaint().getTextSize()) {
            textView.getPaint().setTextSize(fApplyDimension);
            boolean zIsInLayout = textView.isInLayout();
            if (textView.getLayout() != null) {
                this.f2145b = false;
                try {
                    Method methodD = d("nullLayouts");
                    if (methodD != null) {
                        methodD.invoke(textView, null);
                    }
                } catch (Exception e10) {
                    Log.w("ACTVAutoSizeHelper", "Failed to invoke TextView#nullLayouts() method", e10);
                }
                if (zIsInLayout) {
                    textView.forceLayout();
                } else {
                    textView.requestLayout();
                }
                textView.invalidate();
            }
        }
    }

    public final boolean h() {
        if (j() && this.f2144a == 1) {
            if (!this.f2150g || this.f2149f.length == 0) {
                int iFloor = ((int) Math.floor((this.f2148e - this.f2147d) / this.f2146c)) + 1;
                int[] iArr = new int[iFloor];
                for (int i10 = 0; i10 < iFloor; i10++) {
                    iArr[i10] = Math.round((i10 * this.f2146c) + this.f2147d);
                }
                this.f2149f = b(iArr);
            }
            this.f2145b = true;
        } else {
            this.f2145b = false;
        }
        return this.f2145b;
    }

    public final boolean i() {
        int[] iArr = this.f2149f;
        int length = iArr.length;
        boolean z10 = length > 0;
        this.f2150g = z10;
        if (z10) {
            this.f2144a = 1;
            this.f2147d = iArr[0];
            this.f2148e = iArr[length - 1];
            this.f2146c = -1.0f;
        }
        return z10;
    }

    public final boolean j() {
        return !(this.f2152i instanceof AppCompatEditText);
    }

    public final void k(float f10, float f11, float f12) throws IllegalArgumentException {
        if (f10 <= 0.0f) {
            throw new IllegalArgumentException("Minimum auto-size text size (" + f10 + "px) is less or equal to (0px)");
        }
        if (f11 <= f10) {
            throw new IllegalArgumentException("Maximum auto-size text size (" + f11 + "px) is less or equal to minimum auto-size text size (" + f10 + "px)");
        }
        if (f12 <= 0.0f) {
            throw new IllegalArgumentException("The auto-size step granularity (" + f12 + "px) is less or equal to (0px)");
        }
        this.f2144a = 1;
        this.f2147d = f10;
        this.f2148e = f11;
        this.f2146c = f12;
        this.f2150g = false;
    }
}
