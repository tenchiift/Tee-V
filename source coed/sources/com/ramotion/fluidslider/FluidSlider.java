package com.ramotion.fluidslider;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewOutlineProvider;
import android.view.animation.OvershootInterpolator;
import cc.h;
import cc.j;
import cc.r;
import com.huawei.openalliance.ad.ppskit.am;
import java.util.Arrays;
import java.util.List;
import pc.l;
import ya.b;
import ya.c;
import ya.d;

/* JADX INFO: loaded from: classes3.dex */
public final class FluidSlider extends View {
    public int A;
    public int B;
    public String C;
    public String D;
    public String E;
    public float F;
    public l<? super Float, r> G;
    public pc.a<r> H;
    public pc.a<r> I;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float f21074a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f21075b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f21076c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float f21077d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f21078e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final float f21079f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final float f21080g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float f21081h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final float f21082i;
    public final float j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final float f21083k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final float f21084l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final float f21085m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final RectF f21086n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final RectF f21087o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final RectF f21088p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final RectF f21089q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final RectF f21090r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final Rect f21091s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Path f21092t;
    public final Paint u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final Paint f21093v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final Paint f21094w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public float f21095x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public Float f21096y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public long f21097z;

    public static final class State extends View.BaseSavedState {
        public static final Parcelable.Creator<State> CREATOR = new a();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final float f21098a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f21099b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f21100c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final float f21101d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f21102e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final int f21103f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final int f21104g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final int f21105h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final long f21106i;

        public static final class a implements Parcelable.Creator<State> {
            @Override // android.os.Parcelable.Creator
            public final State createFromParcel(Parcel parcel) {
                return new State(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final State[] newArray(int i10) {
                return new State[i10];
            }
        }

        public State(Parcel parcel) {
            super(parcel);
            this.f21098a = parcel.readFloat();
            this.f21099b = parcel.readString();
            this.f21100c = parcel.readString();
            this.f21101d = parcel.readFloat();
            this.f21102e = parcel.readInt();
            this.f21103f = parcel.readInt();
            this.f21104g = parcel.readInt();
            this.f21105h = parcel.readInt();
            this.f21106i = parcel.readLong();
        }

        public State(Parcelable parcelable, float f10, String str, String str2, float f11, int i10, int i11, int i12, int i13, long j) {
            super(parcelable);
            this.f21098a = f10;
            this.f21099b = str;
            this.f21100c = str2;
            this.f21101d = f11;
            this.f21102e = i10;
            this.f21103f = i11;
            this.f21104g = i12;
            this.f21105h = i13;
            this.f21106i = j;
        }

        @Override // android.view.AbsSavedState, android.os.Parcelable
        public final int describeContents() {
            return 0;
        }

        @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            super.writeToParcel(parcel, i10);
            parcel.writeFloat(this.f21098a);
            parcel.writeString(this.f21099b);
            parcel.writeString(this.f21100c);
            parcel.writeFloat(this.f21101d);
            parcel.writeInt(this.f21102e);
            parcel.writeInt(this.f21103f);
            parcel.writeInt(this.f21104g);
            parcel.writeInt(this.f21105h);
            parcel.writeLong(this.f21106i);
        }
    }

    public final class a extends ViewOutlineProvider {
        public a() {
        }

        @Override // android.view.ViewOutlineProvider
        public final void getOutline(View view, Outline outline) {
            FluidSlider fluidSlider = FluidSlider.this;
            RectF rectF = fluidSlider.f21086n;
            Rect rect = new Rect((int) rectF.left, (int) rectF.top, (int) rectF.right, (int) rectF.bottom);
            if (outline != null) {
                outline.setRoundRect(rect, fluidSlider.f21084l);
            }
        }
    }

    public FluidSlider(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        this.f21086n = new RectF();
        this.f21087o = new RectF();
        this.f21088p = new RectF();
        this.f21089q = new RectF();
        this.f21090r = new RectF();
        this.f21091s = new Rect();
        this.f21092t = new Path();
        this.f21097z = 400;
        this.A = -16777216;
        this.B = -1;
        this.D = "0";
        this.E = am.aK;
        this.F = 0.5f;
        setOutlineProvider(new a());
        Paint paint = new Paint(1);
        this.u = paint;
        Paint.Style style = Paint.Style.FILL;
        paint.setStyle(style);
        Paint paint2 = new Paint(1);
        this.f21093v = paint2;
        paint2.setStyle(style);
        this.f21094w = new Paint(1);
        float f10 = context.getResources().getDisplayMetrics().density;
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = context.getTheme().obtainStyledAttributes(attributeSet, d.f37158a, 0, 0);
            try {
                setColorBar(typedArrayObtainStyledAttributes.getColor(0, -10393369));
                setColorBubble(typedArrayObtainStyledAttributes.getColor(2, -1));
                this.B = typedArrayObtainStyledAttributes.getColor(1, -1);
                this.A = typedArrayObtainStyledAttributes.getColor(3, -16777216);
                setPosition(Math.max(0.0f, Math.min(1.0f, typedArrayObtainStyledAttributes.getFloat(6, 0.5f))));
                setTextSize(typedArrayObtainStyledAttributes.getDimension(9, 12 * f10));
                setDuration(Math.abs(typedArrayObtainStyledAttributes.getInteger(4, 400)));
                String string = typedArrayObtainStyledAttributes.getString(8);
                if (string != null) {
                    this.D = string;
                }
                String string2 = typedArrayObtainStyledAttributes.getString(5);
                if (string2 != null) {
                    this.E = string2;
                }
                this.f21074a = (typedArrayObtainStyledAttributes.getInteger(7, 1) == 1 ? 56 : 40) * f10;
                typedArrayObtainStyledAttributes.recycle();
            } catch (Throwable th2) {
                typedArrayObtainStyledAttributes.recycle();
                throw th2;
            }
        } else {
            setColorBar(-10393369);
            setColorBubble(-1);
            setTextSize(12 * f10);
            this.f21074a = 56 * f10;
        }
        float f11 = this.f21074a;
        this.f21075b = (int) (4 * f11);
        this.f21076c = (int) (2.5f * f11);
        float f12 = 1 * f11;
        this.f21077d = f12;
        this.f21078e = 25.0f * f11;
        this.f21079f = f12;
        this.f21080g = f11 - (10 * f10);
        this.f21081h = 15.0f * f11;
        this.f21082i = 1.1f * f11;
        this.f21083k = f11 * 1.5f;
        this.f21084l = 2 * f10;
        this.f21085m = 0 * f10;
        this.j = 8 * f10;
    }

    public static void a(Canvas canvas, Paint paint, String str, Paint.Align align, int i10, float f10, RectF rectF, Rect rect) {
        paint.setColor(i10);
        paint.setTextAlign(align);
        paint.getTextBounds(str, 0, str.length(), rect);
        int i11 = ya.a.f37153a[align.ordinal()];
        if (i11 != 1) {
            if (i11 == 2) {
                f10 = rectF.centerX();
            } else {
                if (i11 != 3) {
                    throw new h();
                }
                f10 = rectF.right - f10;
            }
        }
        canvas.drawText(str, 0, str.length(), f10, ((rect.height() / 2.0f) + rectF.centerY()) - rect.bottom, paint);
    }

    public static j b(float f10, float f11) {
        double d10 = f10;
        return new j(Float.valueOf(((float) Math.cos(d10)) * f11), Float.valueOf(((float) Math.sin(d10)) * f11));
    }

    public final pc.a<r> getBeginTrackingListener() {
        return this.H;
    }

    public final String getBubbleText() {
        return this.C;
    }

    public final int getColorBar() {
        return this.u.getColor();
    }

    public final int getColorBarText() {
        return this.B;
    }

    public final int getColorBubble() {
        return this.f21093v.getColor();
    }

    public final int getColorBubbleText() {
        return this.A;
    }

    public final long getDuration() {
        return this.f21097z;
    }

    public final String getEndText() {
        return this.E;
    }

    public final pc.a<r> getEndTrackingListener() {
        return this.I;
    }

    public final float getPosition() {
        return this.F;
    }

    public final l<Float, r> getPositionListener() {
        return this.G;
    }

    public final String getStartText() {
        return this.D;
    }

    public final float getTextSize() {
        return this.f21094w.getTextSize();
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0092  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        Canvas canvas2;
        float fAcos;
        float fAcos2;
        super.onDraw(canvas);
        RectF rectF = this.f21086n;
        float f10 = this.f21084l;
        Paint paint = this.u;
        canvas.drawRoundRect(rectF, f10, f10, paint);
        String str = this.D;
        Paint paint2 = this.f21094w;
        if (str != null) {
            a(canvas, paint2, str, Paint.Align.LEFT, this.B, this.j, rectF, this.f21091s);
        }
        String str2 = this.E;
        if (str2 != null) {
            canvas2 = canvas;
            a(canvas2, paint2, str2, Paint.Align.RIGHT, this.B, this.j, rectF, this.f21091s);
        } else {
            canvas2 = canvas;
        }
        float f11 = 2;
        float f12 = (this.f21095x * this.F) + (this.f21079f / f11) + this.f21085m;
        RectF rectF2 = this.f21087o;
        RectF rectF3 = this.f21088p;
        RectF rectF4 = this.f21090r;
        RectF[] rectFArr = {this.f21089q, rectF2, rectF3, rectF4};
        int i10 = 0;
        for (int i11 = 4; i10 < i11; i11 = 4) {
            RectF rectF5 = rectFArr[i10];
            rectF5.offsetTo(f12 - (rectF5.width() / 2.0f), rectF5.top);
            i10++;
        }
        float f13 = rectF.top;
        float fWidth = rectF3.width() / 2.0f;
        float fWidth2 = rectF2.width() / 2.0f;
        if (fWidth == 0.0f || fWidth2 == 0.0f) {
            paint2 = paint2;
        } else {
            float fCenterX = rectF3.centerX();
            float fCenterY = rectF3.centerY();
            float fCenterX2 = fCenterX - rectF2.centerX();
            float fCenterY2 = fCenterY - rectF2.centerY();
            float fSqrt = (float) Math.sqrt((fCenterY2 * fCenterY2) + (fCenterX2 * fCenterX2));
            if (fSqrt <= this.f21081h) {
                float f14 = fWidth - fWidth2;
                if (fSqrt <= Math.abs(f14)) {
                    paint2 = paint2;
                } else {
                    float fMin = Math.min(1.0f, Math.max(0.0f, f13 - rectF2.top) / this.f21082i);
                    float f15 = fWidth + fWidth2;
                    if (fSqrt < f15) {
                        float f16 = fWidth * fWidth;
                        float f17 = fSqrt * fSqrt;
                        float f18 = fWidth2 * fWidth2;
                        fAcos = (float) Math.acos(((f16 + f17) - f18) / ((f11 * fWidth) * fSqrt));
                        fAcos2 = (float) Math.acos(((f18 + f17) - f16) / ((f11 * fWidth2) * fSqrt));
                    } else {
                        fAcos = 0.0f;
                        fAcos2 = 0.0f;
                    }
                    float f19 = 0.25f - (0.15f * fMin);
                    float f20 = fAcos;
                    float f21 = (float) 3.141592653589793d;
                    float fAtan2 = (float) Math.atan2(rectF2.centerY() - rectF3.centerY(), rectF2.centerX() - rectF3.centerX());
                    float fAcos3 = (float) Math.acos(f14 / fSqrt);
                    float f22 = (fAcos3 - f20) * f19;
                    float f23 = fAtan2 + f20 + f22;
                    float f24 = (fAtan2 - f20) - f22;
                    float f25 = ((f21 - fAcos2) - fAcos3) * 0.4f;
                    float f26 = ((fAtan2 + f21) - fAcos2) - f25;
                    float f27 = (fAtan2 - f21) + fAcos2 + f25;
                    j jVarB = b(f23, fWidth);
                    List listAsList = Arrays.asList(Float.valueOf(rectF3.centerX() + ((Number) jVarB.f5588a).floatValue()), Float.valueOf(rectF3.centerY() + ((Number) jVarB.f5589b).floatValue()));
                    j jVarB2 = b(f24, fWidth);
                    List listAsList2 = Arrays.asList(Float.valueOf(rectF3.centerX() + ((Number) jVarB2.f5588a).floatValue()), Float.valueOf(rectF3.centerY() + ((Number) jVarB2.f5589b).floatValue()));
                    j jVarB3 = b(f26, fWidth2);
                    List listAsList3 = Arrays.asList(Float.valueOf(rectF2.centerX() + ((Number) jVarB3.f5588a).floatValue()), Float.valueOf(rectF2.centerY() + ((Number) jVarB3.f5589b).floatValue()));
                    j jVarB4 = b(f27, fWidth2);
                    List listAsList4 = Arrays.asList(Float.valueOf(rectF2.centerX() + ((Number) jVarB4.f5588a).floatValue()), Float.valueOf(rectF2.centerY() + ((Number) jVarB4.f5589b).floatValue()));
                    float fMax = Math.max(0.4f, f19) * 2.4f;
                    float fFloatValue = ((Number) listAsList.get(0)).floatValue();
                    float fFloatValue2 = ((Number) listAsList.get(1)).floatValue();
                    float fFloatValue3 = fFloatValue - ((Number) listAsList3.get(0)).floatValue();
                    float fFloatValue4 = fFloatValue2 - ((Number) listAsList3.get(1)).floatValue();
                    float fMin2 = Math.min(1.0f, (fSqrt * f11) / f15) * Math.min(fMax, ((float) Math.sqrt((fFloatValue4 * fFloatValue4) + (fFloatValue3 * fFloatValue3))) / f15);
                    float f28 = fWidth * fMin2;
                    float f29 = fMin2 * fWidth2;
                    float f30 = f21 / f11;
                    j jVarB5 = b(f23 - f30, f28);
                    List listAsList5 = Arrays.asList(jVarB5.f5588a, jVarB5.f5589b);
                    j jVarB6 = b(f26 + f30, f29);
                    List listAsList6 = Arrays.asList(jVarB6.f5588a, jVarB6.f5589b);
                    j jVarB7 = b(f27 - f30, f29);
                    List listAsList7 = Arrays.asList(jVarB7.f5588a, jVarB7.f5589b);
                    j jVarB8 = b(f24 + f30, f28);
                    List listAsList8 = Arrays.asList(jVarB8.f5588a, jVarB8.f5589b);
                    float fAbs = (Math.abs(f13 - ((Number) listAsList.get(1)).floatValue()) * fMin) - 1;
                    List listAsList9 = Arrays.asList((Float) listAsList.get(0), Float.valueOf(((Number) listAsList.get(1)).floatValue() - fAbs));
                    List listAsList10 = Arrays.asList((Float) listAsList2.get(0), Float.valueOf(((Number) listAsList2.get(1)).floatValue() - fAbs));
                    Path path = this.f21092t;
                    path.reset();
                    path.moveTo(((Number) listAsList9.get(0)).floatValue(), ((Number) listAsList9.get(1)).floatValue() + f10);
                    path.lineTo(((Number) listAsList9.get(0)).floatValue(), ((Number) listAsList9.get(1)).floatValue());
                    path.cubicTo(((Number) listAsList5.get(0)).floatValue() + ((Number) listAsList9.get(0)).floatValue(), ((Number) listAsList5.get(1)).floatValue() + ((Number) listAsList9.get(1)).floatValue(), ((Number) listAsList6.get(0)).floatValue() + ((Number) listAsList3.get(0)).floatValue(), ((Number) listAsList6.get(1)).floatValue() + ((Number) listAsList3.get(1)).floatValue(), ((Number) listAsList3.get(0)).floatValue(), ((Number) listAsList3.get(1)).floatValue());
                    path.lineTo(rectF2.centerX(), rectF2.centerY());
                    path.lineTo(((Number) listAsList4.get(0)).floatValue(), ((Number) listAsList4.get(1)).floatValue());
                    path.cubicTo(((Number) listAsList7.get(0)).floatValue() + ((Number) listAsList4.get(0)).floatValue(), ((Number) listAsList7.get(1)).floatValue() + ((Number) listAsList4.get(1)).floatValue(), ((Number) listAsList8.get(0)).floatValue() + ((Number) listAsList10.get(0)).floatValue(), ((Number) listAsList8.get(1)).floatValue() + ((Number) listAsList10.get(1)).floatValue(), ((Number) listAsList10.get(0)).floatValue(), ((Number) listAsList10.get(1)).floatValue());
                    path.lineTo(((Number) listAsList10.get(0)).floatValue(), ((Number) listAsList10.get(1)).floatValue() + f10);
                    path.close();
                    r rVar = r.f5602a;
                    canvas2.drawPath(path, paint);
                    canvas2.drawOval(rectF2, paint);
                }
            } else {
                paint2 = paint2;
            }
        }
        canvas2.drawOval(rectF4, this.f21093v);
        String strValueOf = this.C;
        if (strValueOf == null) {
            strValueOf = String.valueOf((int) (this.F * 100));
        }
        a(canvas2, paint2, strValueOf, Paint.Align.CENTER, this.A, 0.0f, rectF4, this.f21091s);
    }

    @Override // android.view.View
    public final void onMeasure(int i10, int i11) {
        setMeasuredDimension(View.resolveSizeAndState(this.f21075b, i10, 0), View.resolveSizeAndState(this.f21076c, i11, 0));
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof State)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        State state = (State) parcelable;
        super.onRestoreInstanceState(state.getSuperState());
        setPosition(state.f21098a);
        this.D = state.f21099b;
        this.E = state.f21100c;
        setTextSize(state.f21101d);
        setColorBubble(state.f21102e);
        setColorBar(state.f21103f);
        this.B = state.f21104g;
        this.A = state.f21105h;
        setDuration(state.f21106i);
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        return new State(super.onSaveInstanceState(), this.F, this.D, this.E, getTextSize(), getColorBubble(), getColorBar(), this.B, this.A, this.f21097z);
    }

    @Override // android.view.View
    public final void onSizeChanged(int i10, int i11, int i12, int i13) {
        super.onSizeChanged(i10, i11, i12, i13);
        float f10 = i10;
        float f11 = this.f21074a;
        float f12 = this.f21083k;
        this.f21086n.set(0.0f, f12, f10, f11 + f12);
        float f13 = this.f21077d;
        this.f21087o.set(0.0f, f12, f13, f12 + f13);
        float f14 = this.f21078e;
        this.f21088p.set(0.0f, f12, f14, f12 + f14);
        float f15 = this.f21079f;
        this.f21089q.set(0.0f, f12, f15, f12 + f15);
        float f16 = this.f21080g;
        float f17 = ((f13 - f16) / 2.0f) + f12;
        this.f21090r.set(0.0f, f17, f16, f17 + f16);
        this.f21095x = (f10 - f15) - (this.f21085m * 2);
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0048  */
    /* JADX WARN: Code duplicated, block: B:15:0x004c  */
    /* JADX WARN: Code duplicated, block: B:17:0x0053  */
    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        pc.a<r> aVar;
        int actionMasked = motionEvent.getActionMasked();
        float f10 = this.f21083k;
        RectF rectF = this.f21087o;
        float f11 = this.f21080g;
        float f12 = this.f21077d;
        if (actionMasked == 0) {
            float x2 = motionEvent.getX();
            float y8 = motionEvent.getY();
            if (this.f21086n.contains(x2, y8)) {
                RectF rectF2 = this.f21089q;
                if (!rectF2.contains(x2, y8)) {
                    setPosition(Math.max(0.0f, Math.min(1.0f, (x2 - (rectF2.width() / 2)) / this.f21095x)));
                }
                this.f21096y = Float.valueOf(x2);
                pc.a<r> aVar2 = this.H;
                if (aVar2 != null) {
                }
                ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(rectF.top, f10 - this.f21082i);
                valueAnimatorOfFloat.addUpdateListener(new c(this, (f12 - f11) / 2.0f));
                valueAnimatorOfFloat.setDuration(this.f21097z);
                valueAnimatorOfFloat.setInterpolator(new OvershootInterpolator());
                valueAnimatorOfFloat.start();
                getParent().requestDisallowInterceptTouchEvent(true);
                return true;
            }
        } else if (actionMasked == 1) {
            if (this.f21096y != null) {
                this.f21096y = null;
                aVar = this.I;
                if (aVar != null) {
                }
                ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(rectF.top, f10);
                valueAnimatorOfFloat2.addUpdateListener(new b(this, (f12 - f11) / 2.0f));
                valueAnimatorOfFloat2.setDuration(this.f21097z);
                valueAnimatorOfFloat2.start();
                super.performClick();
                getParent().requestDisallowInterceptTouchEvent(false);
                return true;
            }
        } else if (actionMasked == 2) {
            Float f13 = this.f21096y;
            if (f13 != null) {
                float fFloatValue = f13.floatValue();
                this.f21096y = Float.valueOf(motionEvent.getX());
                setPosition(Math.max(0.0f, Math.min(1.0f, ((motionEvent.getX() - fFloatValue) / this.f21095x) + this.F)));
                return true;
            }
        } else if (actionMasked == 3) {
            if (this.f21096y != null) {
                this.f21096y = null;
                aVar = this.I;
                if (aVar != null) {
                }
                ValueAnimator valueAnimatorOfFloat3 = ValueAnimator.ofFloat(rectF.top, f10);
                valueAnimatorOfFloat3.addUpdateListener(new b(this, (f12 - f11) / 2.0f));
                valueAnimatorOfFloat3.setDuration(this.f21097z);
                valueAnimatorOfFloat3.start();
                super.performClick();
                getParent().requestDisallowInterceptTouchEvent(false);
                return true;
            }
        }
        return false;
    }

    @Override // android.view.View
    public final boolean performClick() {
        super.performClick();
        return true;
    }

    public final void setBeginTrackingListener(pc.a<r> aVar) {
        this.H = aVar;
    }

    public final void setBubbleText(String str) {
        this.C = str;
    }

    public final void setColorBar(int i10) {
        this.u.setColor(i10);
    }

    public final void setColorBarText(int i10) {
        this.B = i10;
    }

    public final void setColorBubble(int i10) {
        this.f21093v.setColor(i10);
    }

    public final void setColorBubbleText(int i10) {
        this.A = i10;
    }

    public final void setDuration(long j) {
        this.f21097z = Math.abs(j);
    }

    public final void setEndText(String str) {
        this.E = str;
    }

    public final void setEndTrackingListener(pc.a<r> aVar) {
        this.I = aVar;
    }

    public final void setPosition(float f10) {
        this.F = Math.max(0.0f, Math.min(1.0f, f10));
        invalidate();
        l<? super Float, r> lVar = this.G;
        if (lVar != null) {
        }
    }

    public final void setPositionListener(l<? super Float, r> lVar) {
        this.G = lVar;
    }

    public final void setStartText(String str) {
        this.D = str;
    }

    public final void setTextSize(float f10) {
        this.f21094w.setTextSize(f10);
    }
}
