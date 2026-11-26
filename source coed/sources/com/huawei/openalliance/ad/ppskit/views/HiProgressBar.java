package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.widget.ImageView;

/* JADX INFO: loaded from: classes3.dex */
public class HiProgressBar extends ImageView {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    a f18947a;

    public static class a extends Drawable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private static final int f18948a = -16777216;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private static final int f18949b = 26;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private static final int f18950c = Color.parseColor("#007DFF");

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private static final int f18951d = 255;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private static final int f18952g = 100;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final Paint f18953e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private final Paint f18954f;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private int f18955h;

        public a(Context context) {
            Paint paint = new Paint();
            this.f18953e = paint;
            paint.setColor(f18948a);
            paint.setAlpha(26);
            Paint.Style style = Paint.Style.FILL;
            paint.setStyle(style);
            paint.setAntiAlias(true);
            Paint paint2 = new Paint();
            this.f18954f = paint2;
            paint2.setColor(f18950c);
            paint2.setAlpha(255);
            paint2.setStyle(style);
            paint2.setAntiAlias(true);
        }

        public void a() {
            this.f18955h = 0;
        }

        public void a(int i10) {
            if (i10 > 100) {
                i10 = 100;
            }
            if (i10 >= this.f18955h) {
                this.f18955h = i10;
            }
            invalidateSelf();
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            canvas.drawRect(getBounds(), this.f18953e);
            float f10 = this.f18955h / 100.0f;
            if (Build.VERSION.SDK_INT >= 23 && getLayoutDirection() == 1) {
                canvas.rotate(180.0f, (getBounds().right / 2) - (getBounds().left / 2), (getBounds().bottom / 2) - (getBounds().top / 2));
            }
            canvas.drawRect(getBounds().left, getBounds().top, getBounds().right * f10, getBounds().bottom, this.f18954f);
        }

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return 0;
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i10) {
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
        }
    }

    public HiProgressBar(Context context) {
        super(context);
        a aVar = new a(context);
        this.f18947a = aVar;
        setImageDrawable(aVar);
    }

    public void a() {
        a aVar = this.f18947a;
        if (aVar != null) {
            aVar.a();
        }
    }

    public void setProgress(int i10) {
        a aVar = this.f18947a;
        if (aVar != null) {
            aVar.a(i10);
        }
    }
}
