package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.widget.ImageView;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes3.dex */
public class PPSRoundImageView extends ImageView {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    Paint f19337a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Paint f19338b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Path f19339c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private RectF f19340d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f19341e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private float f19342f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private float f19343g;

    public PPSRoundImageView(Context context) {
        this(context, null);
    }

    public PPSRoundImageView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public PPSRoundImageView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, ga.d.f23383a, i10, 0);
        this.f19341e = typedArrayObtainStyledAttributes.getColor(0, -1);
        this.f19342f = typedArrayObtainStyledAttributes.getDimension(1, 0.0f);
        this.f19343g = typedArrayObtainStyledAttributes.getDimension(2, a(8));
        typedArrayObtainStyledAttributes.recycle();
        a();
    }

    private int a(int i10) {
        return (int) TypedValue.applyDimension(1, i10, getResources().getDisplayMetrics());
    }

    private void a() {
        this.f19339c = new Path();
        Paint paint = new Paint();
        this.f19338b = paint;
        paint.setAntiAlias(true);
        this.f19338b.setStyle(Paint.Style.STROKE);
        this.f19338b.setColor(this.f19341e);
        this.f19338b.setStrokeWidth(this.f19342f);
        Paint paint2 = new Paint();
        this.f19337a = paint2;
        paint2.setAntiAlias(true);
        this.f19337a.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
    }

    private void b() {
        this.f19339c.reset();
        Path path = this.f19339c;
        RectF rectF = this.f19340d;
        float f10 = this.f19343g;
        path.addRoundRect(rectF, new float[]{f10, f10, f10, f10, f10, f10, f10, f10}, Path.Direction.CW);
        this.f19339c.setFillType(Path.FillType.INVERSE_WINDING);
    }

    @Override // android.widget.ImageView, android.view.View
    public void onDraw(Canvas canvas) {
        int iSaveLayerAlpha = canvas.saveLayerAlpha(0.0f, 0.0f, canvas.getWidth(), canvas.getHeight(), SnappyFramed.STREAM_IDENTIFIER_FLAG, 31);
        super.onDraw(canvas);
        canvas.drawPath(this.f19339c, this.f19337a);
        canvas.drawPath(this.f19339c, this.f19338b);
        canvas.restoreToCount(iSaveLayerAlpha);
    }

    @Override // android.view.View
    public void onSizeChanged(int i10, int i11, int i12, int i13) {
        super.onSizeChanged(i10, i11, i12, i13);
        float f10 = this.f19342f;
        this.f19340d = new RectF(f10, f10, i10 - f10, i11 - f10);
        b();
    }
}
