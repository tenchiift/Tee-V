package td;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.text.TextPaint;
import android.util.TypedValue;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes3.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f34418a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Integer f34419b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final TextPaint f34420c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f34421d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f34422e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Rect f34423f;

    /* JADX INFO: renamed from: td.a$a, reason: collision with other inner class name */
    public final class C0365a extends Drawable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Integer f34424a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final TextPaint f34425b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f34426c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f34427d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final Rect f34428e = new Rect();

        public C0365a(Integer num, TextPaint textPaint, int i10, int i11) {
            this.f34424a = num;
            this.f34425b = textPaint;
            this.f34426c = i11;
            this.f34427d = -1;
            this.f34427d = i10;
            setBounds(0, 0, i10, i10);
            invalidateSelf();
            invalidateSelf();
        }

        @Override // android.graphics.drawable.Drawable
        public final void clearColorFilter() {
            this.f34425b.setColorFilter(null);
        }

        @Override // android.graphics.drawable.Drawable
        public final void draw(Canvas canvas) {
            int iWidth = getBounds().width();
            int iHeight = getBounds().height();
            float fMin = Math.min(iWidth, iHeight);
            TextPaint textPaint = this.f34425b;
            textPaint.setTextSize(fMin);
            String str = new String(Character.toChars(this.f34424a.intValue() + 61441));
            Rect rect = this.f34428e;
            textPaint.getTextBounds(str, 0, 1, rect);
            canvas.drawText(str, (iWidth / 2.0f) + getBounds().left, ((((iHeight - rect.height()) / 2.0f) + getBounds().top) + rect.height()) - rect.bottom, textPaint);
        }

        @Override // android.graphics.drawable.Drawable
        public final int getIntrinsicHeight() {
            return this.f34427d;
        }

        @Override // android.graphics.drawable.Drawable
        public final int getIntrinsicWidth() {
            return this.f34427d;
        }

        @Override // android.graphics.drawable.Drawable
        public final int getOpacity() {
            return 0;
        }

        @Override // android.graphics.drawable.Drawable
        public final boolean isStateful() {
            return true;
        }

        @Override // android.graphics.drawable.Drawable
        public final void setAlpha(int i10) {
            this.f34426c = i10;
            this.f34425b.setAlpha(i10);
        }

        @Override // android.graphics.drawable.Drawable
        public final void setColorFilter(ColorFilter colorFilter) {
            this.f34425b.setColorFilter(colorFilter);
        }

        @Override // android.graphics.drawable.Drawable
        public final boolean setState(int[] iArr) {
            TextPaint textPaint = this.f34425b;
            int alpha = textPaint.getAlpha();
            int i10 = this.f34426c;
            textPaint.setAlpha(i10);
            return alpha != i10;
        }
    }

    public a(Context context) {
        this.f34418a = context;
        TextPaint textPaint = new TextPaint();
        this.f34420c = textPaint;
        this.f34421d = -1;
        this.f34422e = SnappyFramed.STREAM_IDENTIFIER_FLAG;
        Rect rect = new Rect();
        this.f34423f = rect;
        if (b.f34429a == null) {
            b.f34429a = Typeface.createFromAsset(context.getAssets(), "materialdesignicons-webfont.ttf");
        }
        textPaint.setTypeface(b.f34429a);
        textPaint.setStyle(Paint.Style.FILL_AND_STROKE);
        textPaint.setTextAlign(Paint.Align.CENTER);
        textPaint.setUnderlineText(false);
        textPaint.setColor(-16777216);
        textPaint.setAntiAlias(true);
        int iApplyDimension = (int) TypedValue.applyDimension(1, 24, context.getResources().getDisplayMetrics());
        this.f34421d = iApplyDimension;
        rect.set(0, 0, iApplyDimension, iApplyDimension);
        b(-16777216);
    }

    public final C0365a a() {
        Integer num = this.f34419b;
        return new C0365a(Integer.valueOf(num != null ? num.intValue() : 2944), this.f34420c, this.f34421d, this.f34422e);
    }

    public final void b(int i10) {
        TextPaint textPaint = this.f34420c;
        textPaint.setColor(i10);
        int iAlpha = Color.alpha(i10);
        this.f34422e = iAlpha;
        textPaint.setAlpha(iAlpha);
    }

    public final void c(Integer num) {
        if (num != null) {
            int iIntValue = num.intValue();
            if (iIntValue > 2847) {
                iIntValue++;
            }
            this.f34419b = Integer.valueOf(iIntValue);
        }
    }
}
