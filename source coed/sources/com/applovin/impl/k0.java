package com.applovin.impl;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.os.Bundle;
import android.os.Parcelable;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import com.applovin.sdk.AppLovinMediationProvider;
import com.huawei.openalliance.ad.ppskit.constant.fv;

/* JADX INFO: loaded from: classes.dex */
public class k0 extends View {

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private static final int f6986w = Color.rgb(66, 145, 241);

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private static final int f6987x = Color.rgb(66, 145, 241);

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private static final int f6988y = Color.rgb(66, 145, 241);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Paint f6989a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Paint f6990b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected Paint f6991c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected Paint f6992d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private RectF f6993e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private float f6994f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f6995g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f6996h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f6997i;
    private int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private int f6998k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private float f6999l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private int f7000m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private String f7001n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private String f7002o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private float f7003p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private String f7004q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private float f7005r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private final float f7006s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private final float f7007t;
    private final float u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private final int f7008v;

    public static class a {
        /* JADX INFO: Access modifiers changed from: private */
        public static float c(Resources resources, float f10) {
            return (f10 * resources.getDisplayMetrics().density) + 0.5f;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static float d(Resources resources, float f10) {
            return f10 * resources.getDisplayMetrics().scaledDensity;
        }
    }

    public k0(Context context) {
        this(context, null);
    }

    public k0(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public k0(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f6993e = new RectF();
        this.f6997i = 0;
        this.f7001n = "";
        this.f7002o = "";
        this.f7004q = "";
        this.f7007t = a.d(getResources(), 14.0f);
        this.f7008v = (int) a.c(getResources(), 100.0f);
        this.f7006s = a.c(getResources(), 4.0f);
        this.u = a.d(getResources(), 18.0f);
        a();
        b();
    }

    private int a(int i10) {
        int mode = View.MeasureSpec.getMode(i10);
        int size = View.MeasureSpec.getSize(i10);
        if (mode == 1073741824) {
            return size;
        }
        int i11 = this.f7008v;
        return mode == Integer.MIN_VALUE ? Math.min(i11, size) : i11;
    }

    private float getProgressAngle() {
        return (getProgress() / this.j) * 360.0f;
    }

    public void a() {
        this.f6998k = f6986w;
        this.f6995g = f6987x;
        this.f6994f = this.f7007t;
        setMax(100);
        setProgress(0);
        this.f6999l = this.f7006s;
        this.f7000m = 0;
        this.f7003p = this.u;
        this.f6996h = f6988y;
    }

    public void b() {
        TextPaint textPaint = new TextPaint();
        this.f6991c = textPaint;
        textPaint.setColor(this.f6995g);
        this.f6991c.setTextSize(this.f6994f);
        this.f6991c.setAntiAlias(true);
        TextPaint textPaint2 = new TextPaint();
        this.f6992d = textPaint2;
        textPaint2.setColor(this.f6996h);
        this.f6992d.setTextSize(this.f7003p);
        this.f6992d.setAntiAlias(true);
        Paint paint = new Paint();
        this.f6989a = paint;
        paint.setColor(this.f6998k);
        this.f6989a.setStyle(Paint.Style.STROKE);
        this.f6989a.setAntiAlias(true);
        this.f6989a.setStrokeWidth(this.f6999l);
        Paint paint2 = new Paint();
        this.f6990b = paint2;
        paint2.setColor(this.f7000m);
        this.f6990b.setAntiAlias(true);
    }

    public int getFinishedStrokeColor() {
        return this.f6998k;
    }

    public float getFinishedStrokeWidth() {
        return this.f6999l;
    }

    public int getInnerBackgroundColor() {
        return this.f7000m;
    }

    public String getInnerBottomText() {
        return this.f7004q;
    }

    public int getInnerBottomTextColor() {
        return this.f6996h;
    }

    public float getInnerBottomTextSize() {
        return this.f7003p;
    }

    public int getMax() {
        return this.j;
    }

    public String getPrefixText() {
        return this.f7001n;
    }

    public int getProgress() {
        return this.f6997i;
    }

    public String getSuffixText() {
        return this.f7002o;
    }

    public int getTextColor() {
        return this.f6995g;
    }

    public float getTextSize() {
        return this.f6994f;
    }

    @Override // android.view.View
    public void invalidate() {
        b();
        super.invalidate();
    }

    @Override // android.view.View
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        float f10 = this.f6999l;
        this.f6993e.set(f10, f10, getWidth() - f10, getHeight() - f10);
        float width = getWidth();
        float f11 = this.f6999l;
        canvas.drawCircle(getWidth() / 2.0f, getHeight() / 2.0f, ((width - f11) + f11) / 2.0f, this.f6990b);
        canvas.drawArc(this.f6993e, 270.0f, -getProgressAngle(), false, this.f6989a);
        String str = this.f7001n + this.f6997i + this.f7002o;
        if (!TextUtils.isEmpty(str)) {
            canvas.drawText(str, (getWidth() - this.f6991c.measureText(str)) / 2.0f, (getWidth() - (this.f6991c.ascent() + this.f6991c.descent())) / 2.0f, this.f6991c);
        }
        if (TextUtils.isEmpty(getInnerBottomText())) {
            return;
        }
        this.f6992d.setTextSize(this.f7003p);
        canvas.drawText(getInnerBottomText(), (getWidth() - this.f6992d.measureText(getInnerBottomText())) / 2.0f, (getHeight() - this.f7005r) - ((this.f6991c.ascent() + this.f6991c.descent()) / 2.0f), this.f6992d);
    }

    @Override // android.view.View
    public void onMeasure(int i10, int i11) {
        setMeasuredDimension(a(i10), a(i11));
        this.f7005r = getHeight() - ((getHeight() * 3) / 4);
    }

    @Override // android.view.View
    public void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof Bundle)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        Bundle bundle = (Bundle) parcelable;
        this.f6995g = bundle.getInt("text_color");
        this.f6994f = bundle.getFloat("text_size");
        this.f7003p = bundle.getFloat("inner_bottom_text_size");
        this.f7004q = bundle.getString("inner_bottom_text");
        this.f6996h = bundle.getInt("inner_bottom_text_color");
        this.f6998k = bundle.getInt("finished_stroke_color");
        this.f6999l = bundle.getFloat("finished_stroke_width");
        this.f7000m = bundle.getInt("inner_background_color");
        b();
        setMax(bundle.getInt(AppLovinMediationProvider.MAX));
        setProgress(bundle.getInt(fv.f15046p));
        this.f7001n = bundle.getString("prefix");
        this.f7002o = bundle.getString("suffix");
        super.onRestoreInstanceState(bundle.getParcelable("saved_instance"));
    }

    @Override // android.view.View
    public Parcelable onSaveInstanceState() {
        Bundle bundle = new Bundle();
        bundle.putParcelable("saved_instance", super.onSaveInstanceState());
        bundle.putInt("text_color", getTextColor());
        bundle.putFloat("text_size", getTextSize());
        bundle.putFloat("inner_bottom_text_size", getInnerBottomTextSize());
        bundle.putFloat("inner_bottom_text_color", getInnerBottomTextColor());
        bundle.putString("inner_bottom_text", getInnerBottomText());
        bundle.putInt("inner_bottom_text_color", getInnerBottomTextColor());
        bundle.putInt("finished_stroke_color", getFinishedStrokeColor());
        bundle.putInt(AppLovinMediationProvider.MAX, getMax());
        bundle.putInt(fv.f15046p, getProgress());
        bundle.putString("suffix", getSuffixText());
        bundle.putString("prefix", getPrefixText());
        bundle.putFloat("finished_stroke_width", getFinishedStrokeWidth());
        bundle.putInt("inner_background_color", getInnerBackgroundColor());
        return bundle;
    }

    public void setFinishedStrokeColor(int i10) {
        this.f6998k = i10;
        invalidate();
    }

    public void setFinishedStrokeWidth(float f10) {
        this.f6999l = f10;
        invalidate();
    }

    public void setInnerBackgroundColor(int i10) {
        this.f7000m = i10;
        invalidate();
    }

    public void setInnerBottomText(String str) {
        this.f7004q = str;
        invalidate();
    }

    public void setInnerBottomTextColor(int i10) {
        this.f6996h = i10;
        invalidate();
    }

    public void setInnerBottomTextSize(float f10) {
        this.f7003p = f10;
        invalidate();
    }

    public void setMax(int i10) {
        if (i10 > 0) {
            this.j = i10;
            invalidate();
        }
    }

    public void setPrefixText(String str) {
        this.f7001n = str;
        invalidate();
    }

    public void setProgress(int i10) {
        this.f6997i = i10;
        if (i10 > getMax()) {
            this.f6997i %= getMax();
        }
        invalidate();
    }

    public void setSuffixText(String str) {
        this.f7002o = str;
        invalidate();
    }

    public void setTextColor(int i10) {
        this.f6995g = i10;
        invalidate();
    }

    public void setTextSize(float f10) {
        this.f6994f = f10;
        invalidate();
    }
}
