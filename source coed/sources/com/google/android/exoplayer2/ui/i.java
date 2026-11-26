package com.google.android.exoplayer2.ui;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;

/* JADX INFO: loaded from: classes.dex */
public final class i {
    public int A;
    public int B;
    public int C;
    public int D;
    public StaticLayout E;
    public StaticLayout F;
    public int G;
    public int H;
    public int I;
    public Rect J;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float f10235a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float f10236b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final float f10237c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float f10238d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f10239e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final TextPaint f10240f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Paint f10241g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Paint f10242h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public CharSequence f10243i;
    public Layout.Alignment j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Bitmap f10244k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f10245l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f10246m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f10247n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f10248o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f10249p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public float f10250q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public float f10251r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f10252s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f10253t;
    public int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f10254v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public int f10255w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public float f10256x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public float f10257y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public float f10258z;

    public i(Context context) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(null, new int[]{R.attr.lineSpacingExtra, R.attr.lineSpacingMultiplier}, 0, 0);
        this.f10239e = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, 0);
        this.f10238d = typedArrayObtainStyledAttributes.getFloat(1, 1.0f);
        typedArrayObtainStyledAttributes.recycle();
        float fRound = Math.round((context.getResources().getDisplayMetrics().densityDpi * 2.0f) / 160.0f);
        this.f10235a = fRound;
        this.f10236b = fRound;
        this.f10237c = fRound;
        TextPaint textPaint = new TextPaint();
        this.f10240f = textPaint;
        textPaint.setAntiAlias(true);
        textPaint.setSubpixelText(true);
        Paint paint = new Paint();
        this.f10241g = paint;
        paint.setAntiAlias(true);
        paint.setStyle(Paint.Style.FILL);
        Paint paint2 = new Paint();
        this.f10242h = paint2;
        paint2.setAntiAlias(true);
        paint2.setFilterBitmap(true);
    }

    public final void a(Canvas canvas, boolean z10) {
        Canvas canvas2;
        if (!z10) {
            this.J.getClass();
            this.f10244k.getClass();
            canvas.drawBitmap(this.f10244k, (Rect) null, this.J, this.f10242h);
            return;
        }
        StaticLayout staticLayout = this.E;
        StaticLayout staticLayout2 = this.F;
        if (staticLayout == null || staticLayout2 == null) {
            return;
        }
        int iSave = canvas.save();
        canvas.translate(this.G, this.H);
        if (Color.alpha(this.u) > 0) {
            int i10 = this.u;
            Paint paint = this.f10241g;
            paint.setColor(i10);
            canvas2 = canvas;
            canvas2.drawRect(-this.I, 0.0f, staticLayout.getWidth() + this.I, staticLayout.getHeight(), paint);
        } else {
            canvas2 = canvas;
        }
        int i11 = this.f10255w;
        TextPaint textPaint = this.f10240f;
        if (i11 == 1) {
            textPaint.setStrokeJoin(Paint.Join.ROUND);
            textPaint.setStrokeWidth(this.f10235a);
            textPaint.setColor(this.f10254v);
            textPaint.setStyle(Paint.Style.FILL_AND_STROKE);
            staticLayout2.draw(canvas2);
        } else {
            float f10 = this.f10236b;
            if (i11 == 2) {
                float f11 = this.f10237c;
                textPaint.setShadowLayer(f10, f11, f11, this.f10254v);
            } else if (i11 == 3 || i11 == 4) {
                boolean z11 = i11 == 3;
                int i12 = z11 ? -1 : this.f10254v;
                int i13 = z11 ? this.f10254v : -1;
                float f12 = f10 / 2.0f;
                textPaint.setColor(this.f10252s);
                textPaint.setStyle(Paint.Style.FILL);
                float f13 = -f12;
                textPaint.setShadowLayer(f10, f13, f13, i12);
                staticLayout2.draw(canvas2);
                textPaint.setShadowLayer(f10, f12, f12, i13);
            }
        }
        textPaint.setColor(this.f10252s);
        textPaint.setStyle(Paint.Style.FILL);
        staticLayout.draw(canvas2);
        textPaint.setShadowLayer(0.0f, 0.0f, 0.0f, 0);
        canvas2.restoreToCount(iSave);
    }
}
