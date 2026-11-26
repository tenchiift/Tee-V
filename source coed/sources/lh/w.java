package lh;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.text.style.ReplacementSpan;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes4.dex */
public final class w extends ReplacementSpan {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f27986a = 4;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f27987b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f27988c;

    public w(int i10, int i11, double d10, double d11) {
        double d12 = SnappyFramed.STREAM_IDENTIFIER_FLAG;
        this.f27987b = (i10 & 16777215) | (a8.d.i(d10 * d12) << 24);
        this.f27988c = (i11 & 16777215) | (a8.d.i(d12 * d11) << 24);
    }

    @Override // android.text.style.ReplacementSpan
    public final void draw(Canvas canvas, CharSequence charSequence, int i10, int i11, float f10, int i12, int i13, int i14, Paint paint) {
        float fMeasureText = paint.measureText(charSequence, i10, i11);
        int i15 = this.f27986a;
        RectF rectF = new RectF(f10, i12, fMeasureText + (i15 * 2) + f10, i14);
        paint.setColor(this.f27987b);
        canvas.drawRoundRect(rectF, 2.0f, 2.0f, paint);
        paint.setColor(this.f27988c);
        canvas.drawText(charSequence, i10, i11, f10 + i15, i13, paint);
    }

    @Override // android.text.style.ReplacementSpan
    public final int getSize(Paint paint, CharSequence charSequence, int i10, int i11, Paint.FontMetricsInt fontMetricsInt) {
        return a4.b.m(paint.measureText(charSequence, i10, i11) + (this.f27986a * 2));
    }
}
