package com.huawei.openalliance.ad.views;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.LinearInterpolator;
import com.huawei.hms.ads.base.R;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.utils.w;

/* JADX INFO: loaded from: classes3.dex */
public class PPSCircleProgressBar extends View {
    private static final int B = 2;
    private static final int C = 100;
    private static final String Code = "PPSCircleProgressBar";
    private static final String F = "...";
    private static final int I = 18;
    private static final int S = 1000;
    private static final int V = 10;
    private final byte[] D;
    private int L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private float f20512a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f20513b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f20514c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f20515d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private float f20516e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private float f20517f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f20518g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private float f20519h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f20520i;
    private Paint j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private String f20521k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private Rect f20522l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private int f20523m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private ValueAnimator f20524n;

    public enum a {
        LEFT(0, 180.0f),
        TOP(1, 270.0f),
        RIGHT(2, 0.0f),
        BOTTOM(3, 90.0f);

        private final int B;
        private final float C;

        a(int i10, float f10) {
            this.B = i10;
            this.C = f10;
        }

        public static float I(int i10) {
            a aVarV = V(i10);
            if (aVarV == null) {
                return 0.0f;
            }
            return aVarV.V();
        }

        public static a V(int i10) {
            for (a aVar : values()) {
                if (aVar.Code(i10)) {
                    return aVar;
                }
            }
            return RIGHT;
        }

        public int Code() {
            return this.B;
        }

        public boolean Code(int i10) {
            return this.B == i10;
        }

        public float V() {
            return this.C;
        }
    }

    public PPSCircleProgressBar(Context context) {
        this(context, null);
    }

    public PPSCircleProgressBar(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.D = new byte[0];
        Code(context, attributeSet);
        Code();
    }

    public PPSCircleProgressBar(Context context, AttributeSet attributeSet, int i10) {
        this(context, attributeSet);
        Code(context, attributeSet);
        Code();
    }

    public PPSCircleProgressBar(Context context, AttributeSet attributeSet, int i10, int i11) {
        this(context, attributeSet);
        Code(context, attributeSet);
        Code();
    }

    private float Code(CharSequence charSequence, float f10) {
        int paddingSize = getPaddingSize();
        int progressBarSize = getProgressBarSize();
        int iCode = w.Code(getContext(), f10);
        while (iCode > 10 && !Code(charSequence, iCode, paddingSize, progressBarSize)) {
            iCode--;
        }
        if (iCode <= 10 && !Code(charSequence, iCode, paddingSize, progressBarSize)) {
            this.f20521k = (String) Code(this.f20521k, this.f20522l.width() + getPaddingSize(), getProgressBarSize());
            this.j.getTextBounds(charSequence.toString(), 0, charSequence.length(), this.f20522l);
        }
        float fZ = w.Z(getContext(), iCode);
        Code(fZ);
        return fZ;
    }

    private CharSequence Code(CharSequence charSequence, int i10, int i11) {
        int length = getCurrentText().length();
        int iCeil = (int) Math.ceil((((double) (i10 - i11)) / ((double) this.f20522l.width())) * ((double) length));
        int iCeil2 = (int) Math.ceil(((double) (this.f20523m * length)) / ((double) this.f20522l.width()));
        int i12 = length - iCeil;
        if (i12 - iCeil2 <= 0) {
            return i12 > 0 ? charSequence.toString().substring(0, i12) : charSequence;
        }
        return charSequence.toString().substring(0, length - (iCeil + iCeil2)) + F;
    }

    private void Code() {
        Code(this.f20516e);
    }

    private void Code(float f10) {
        Paint paint = new Paint();
        paint.setTextSize(f10);
        Rect rect = new Rect();
        paint.getTextBounds(F, 0, 3, rect);
        this.f20523m = rect.width();
    }

    private void Code(Context context, AttributeSet attributeSet) {
        String str;
        String str2;
        synchronized (this.D) {
            if (attributeSet != null) {
                TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.hiad_circle);
                try {
                    try {
                        Resources resources = getResources();
                        if (resources == null) {
                            ex.I(Code, "init attr, resource is null");
                            typedArrayObtainStyledAttributes.recycle();
                            return;
                        }
                        this.L = typedArrayObtainStyledAttributes.getColor(R.styleable.hiad_circle_progress_outerColor, resources.getColor(R.color.hiad_circle_outer));
                        this.f20512a = typedArrayObtainStyledAttributes.getDimension(R.styleable.hiad_circle_progress_outerRadius, resources.getDimension(R.dimen.hiad_24_dp));
                        this.f20513b = typedArrayObtainStyledAttributes.getColor(R.styleable.hiad_circle_progress_innerColor, resources.getColor(R.color.hiad_circle_inner));
                        this.f20515d = typedArrayObtainStyledAttributes.getColor(R.styleable.hiad_circle_progress_textColor, resources.getColor(R.color.hiad_circle_text));
                        this.f20514c = typedArrayObtainStyledAttributes.getColor(R.styleable.hiad_circle_progress_fillColor, resources.getColor(R.color.hiad_circle_fill));
                        this.f20516e = typedArrayObtainStyledAttributes.getDimension(R.styleable.hiad_circle_progress_textSize, w.Z(context, 18.0f));
                        this.f20517f = typedArrayObtainStyledAttributes.getDimension(R.styleable.hiad_circle_progress_progressWidth, w.V(context, 2.0f));
                        this.f20519h = typedArrayObtainStyledAttributes.getFloat(R.styleable.hiad_circle_progress_progress, 0.0f);
                        this.f20518g = typedArrayObtainStyledAttributes.getInt(R.styleable.hiad_circle_progress_maxProgress, 100);
                        this.f20520i = typedArrayObtainStyledAttributes.getInt(R.styleable.hiad_circle_progress_startPoint, a.BOTTOM.Code());
                        typedArrayObtainStyledAttributes.recycle();
                        this.j = new Paint();
                    } catch (UnsupportedOperationException unused) {
                        str = Code;
                        str2 = "initButtonAttr UnsupportedOperationException";
                        ex.I(str, str2);
                    } catch (RuntimeException unused2) {
                        str = Code;
                        str2 = "initButtonAttr RuntimeException";
                        ex.I(str, str2);
                    } catch (Throwable th2) {
                        ex.I(Code, "initButtonAttr error: ".concat(th2.getClass().getSimpleName()));
                    }
                } catch (Throwable th3) {
                    typedArrayObtainStyledAttributes.recycle();
                    throw th3;
                }
            }
        }
    }

    private boolean Code(CharSequence charSequence, int i10, int i11, int i12) {
        float fZ = w.Z(getContext(), i10);
        if (i12 < 0) {
            return true;
        }
        this.j.setTextSize(fZ);
        this.j.getTextBounds(charSequence.toString(), 0, charSequence.length(), this.f20522l);
        return this.f20522l.width() + i11 <= i12;
    }

    private void I(float f10) {
        synchronized (this.D) {
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(this.f20519h, f10);
            this.f20524n = valueAnimatorOfFloat;
            valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.huawei.openalliance.ad.views.PPSCircleProgressBar.1
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public void onAnimationUpdate(ValueAnimator valueAnimator) {
                    PPSCircleProgressBar.this.f20519h = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                    PPSCircleProgressBar.this.postInvalidate();
                }
            });
            this.f20524n.setDuration(1000L);
            this.f20524n.setInterpolator(new LinearInterpolator());
            this.f20524n.start();
        }
    }

    private void V(float f10) {
        synchronized (this.D) {
            I(f10);
        }
    }

    private int getPaddingSize() {
        int paddingStart = getPaddingStart();
        if (paddingStart <= 0) {
            paddingStart = getPaddingLeft();
        }
        int paddingEnd = getPaddingEnd();
        if (paddingEnd <= 0) {
            paddingEnd = getPaddingRight();
        }
        return paddingStart + paddingEnd;
    }

    private int getProgressBarSize() {
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        int width = getWidth();
        return width <= 0 ? layoutParams.width : width;
    }

    public void Code(float f10, String str) {
        setCurrentText(str);
        setProgress(f10);
    }

    public String getCurrentText() {
        String str;
        synchronized (this.D) {
            try {
                str = TextUtils.isEmpty(this.f20521k) ? "" : this.f20521k;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return str;
    }

    public int getInnerColor() {
        int i10;
        synchronized (this.D) {
            i10 = this.f20513b;
        }
        return i10;
    }

    public int getMaxProgress() {
        int i10;
        synchronized (this.D) {
            i10 = this.f20518g;
        }
        return i10;
    }

    public int getOuterColor() {
        int i10;
        synchronized (this.D) {
            i10 = this.L;
        }
        return i10;
    }

    public float getOuterRadius() {
        float f10;
        synchronized (this.D) {
            f10 = this.f20512a;
        }
        return f10;
    }

    public float getProgress() {
        float f10;
        synchronized (this.D) {
            f10 = this.f20519h;
        }
        return f10;
    }

    public float getProgressWidth() {
        float f10;
        synchronized (this.D) {
            f10 = this.f20517f;
        }
        return f10;
    }

    public int getStartPoint() {
        int i10;
        synchronized (this.D) {
            i10 = this.f20520i;
        }
        return i10;
    }

    public int getTextColor() {
        int i10;
        synchronized (this.D) {
            i10 = this.f20515d;
        }
        return i10;
    }

    public float getTextSize() {
        float f10;
        synchronized (this.D) {
            f10 = this.f20516e;
        }
        return f10;
    }

    @Override // android.view.View
    public void onDraw(Canvas canvas) {
        synchronized (this.D) {
            try {
                super.onDraw(canvas);
                int width = getWidth() / 2;
                this.j.setColor(this.f20514c);
                Paint paint = this.j;
                Paint.Style style = Paint.Style.FILL;
                paint.setStyle(style);
                this.j.setAntiAlias(true);
                float f10 = width;
                canvas.drawCircle(f10, f10, this.f20512a, this.j);
                this.j.setColor(this.f20513b);
                this.j.setStyle(Paint.Style.STROKE);
                this.j.setStrokeWidth(this.f20517f);
                this.j.setAntiAlias(true);
                canvas.drawCircle(f10, f10, this.f20512a, this.j);
                this.j.setColor(this.L);
                float f11 = this.f20512a;
                canvas.drawArc(new RectF(f10 - f11, f10 - f11, f10 + f11, f10 + f11), a.I(this.f20520i), (this.f20519h / this.f20518g) * 360.0f, false, this.j);
                this.f20522l = new Rect();
                this.j.setColor(this.f20515d);
                this.j.setStyle(style);
                this.j.setTextSize(Code(this.f20521k, this.f20516e));
                this.j.setStrokeWidth(0.0f);
                String currentText = getCurrentText();
                this.f20521k = currentText;
                this.j.getTextBounds(currentText, 0, currentText.length(), this.f20522l);
                this.j.setTextAlign(Paint.Align.LEFT);
                Paint.FontMetricsInt fontMetricsInt = this.j.getFontMetricsInt();
                int measuredHeight = getMeasuredHeight() - fontMetricsInt.bottom;
                int i10 = fontMetricsInt.top;
                canvas.drawText(this.f20521k, (getMeasuredWidth() / 2) - (this.f20522l.width() / 2), ((measuredHeight + i10) / 2) - i10, this.j);
            } catch (Throwable unused) {
                ex.I(Code, "onDraw error.");
            }
        }
    }

    @Override // android.view.View
    public void onMeasure(int i10, int i11) {
        synchronized (this.D) {
            try {
                int size = View.MeasureSpec.getSize(i10);
                if (View.MeasureSpec.getMode(i10) != 1073741824) {
                    size = (int) ((this.f20512a * 2.0f) + this.f20517f);
                }
                int size2 = View.MeasureSpec.getSize(i11);
                if (View.MeasureSpec.getMode(i11) != 1073741824) {
                    size2 = (int) ((this.f20512a * 2.0f) + this.f20517f);
                }
                setMeasuredDimension(size, size2);
            } catch (Throwable unused) {
                ex.I(Code, "onMeasure error.");
            }
        }
    }

    public void setCurrentText(String str) {
        synchronized (this.D) {
            this.f20521k = str;
        }
    }

    public void setInnerColor(int i10) {
        synchronized (this.D) {
            this.f20513b = i10;
        }
    }

    public void setMaxProgress(int i10) {
        synchronized (this.D) {
            this.f20518g = i10;
        }
    }

    public void setOuterColor(int i10) {
        synchronized (this.D) {
            this.L = i10;
        }
    }

    public void setOuterRadius(float f10) {
        synchronized (this.D) {
            this.f20512a = f10;
        }
    }

    public void setProgress(float f10) {
        synchronized (this.D) {
            if (f10 < 0.0f) {
                f10 = 0.0f;
            }
            int i10 = this.f20518g;
            if (f10 > i10) {
                f10 = i10;
            }
            V(f10);
        }
    }

    public void setProgressWidth(float f10) {
        synchronized (this.D) {
            this.f20517f = f10;
        }
    }

    public void setStartPoint(int i10) {
        synchronized (this.D) {
            this.f20520i = i10;
        }
    }

    public void setTextColor(int i10) {
        synchronized (this.D) {
            this.f20515d = i10;
        }
    }

    public void setTextSize(float f10) {
        synchronized (this.D) {
            this.f20516e = f10;
        }
    }
}
