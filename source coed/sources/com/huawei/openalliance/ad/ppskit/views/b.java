package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;
import android.text.style.ImageSpan;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes3.dex */
public class b extends ImageSpan {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    int f19576a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    int f19577b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private WeakReference<Drawable> f19578c;

    public b(Context context, Bitmap bitmap, int i10, int i11, int i12) {
        super(context, bitmap, i10);
        a(i11, i12);
    }

    public b(Drawable drawable, int i10, int i11, int i12) {
        super(drawable, i10);
        a(i11, i12);
    }

    private Drawable a() {
        WeakReference<Drawable> weakReference = this.f19578c;
        Drawable drawable = weakReference != null ? weakReference.get() : null;
        if (drawable != null) {
            return drawable;
        }
        Drawable drawable2 = getDrawable();
        this.f19578c = new WeakReference<>(drawable2);
        return drawable2;
    }

    private void a(int i10, int i11) {
        if (dh.c()) {
            this.f19576a = i11;
            this.f19577b = i10;
        } else {
            this.f19576a = i10;
            this.f19577b = i11;
        }
    }

    @Override // android.text.style.DynamicDrawableSpan, android.text.style.ReplacementSpan
    public void draw(Canvas canvas, CharSequence charSequence, int i10, int i11, float f10, int i12, int i13, int i14, Paint paint) {
        Drawable drawableA = a();
        canvas.save();
        canvas.translate(this.f19576a + f10, (((i14 - i12) / 2) + i12) - (drawableA.getBounds().height() / 2));
        drawableA.draw(canvas);
        canvas.restore();
    }

    @Override // android.text.style.DynamicDrawableSpan, android.text.style.ReplacementSpan
    public int getSize(Paint paint, CharSequence charSequence, int i10, int i11, Paint.FontMetricsInt fontMetricsInt) {
        return this.f19576a + super.getSize(paint, charSequence, i10, i11, fontMetricsInt) + this.f19577b;
    }
}
