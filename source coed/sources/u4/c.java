package u4;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;

/* JADX INFO: loaded from: classes.dex */
public final class c {
    public int A;
    public int B;
    public StaticLayout C;
    public int D;
    public int E;
    public int F;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final RectF f34635a = new RectF();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float f34636b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final float f34637c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float f34638d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f34639e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final float f34640f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final float f34641g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TextPaint f34642h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Paint f34643i;
    public CharSequence j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Layout.Alignment f34644k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f34645l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f34646m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f34647n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f34648o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f34649p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public float f34650q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f34651r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f34652s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f34653t;
    public int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f34654v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public float f34655w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public float f34656x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f34657y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f34658z;

    public c(Context context) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(null, new int[]{R.attr.lineSpacingExtra, R.attr.lineSpacingMultiplier}, 0, 0);
        this.f34641g = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, 0);
        this.f34640f = typedArrayObtainStyledAttributes.getFloat(1, 1.0f);
        typedArrayObtainStyledAttributes.recycle();
        float fRound = Math.round((context.getResources().getDisplayMetrics().densityDpi * 2.0f) / 160.0f);
        this.f34636b = fRound;
        this.f34637c = fRound;
        this.f34638d = fRound;
        this.f34639e = fRound;
        TextPaint textPaint = new TextPaint();
        this.f34642h = textPaint;
        textPaint.setAntiAlias(true);
        textPaint.setSubpixelText(true);
        Paint paint = new Paint();
        this.f34643i = paint;
        paint.setAntiAlias(true);
        paint.setStyle(Paint.Style.FILL);
    }

    public final void a(Canvas canvas) {
        Canvas canvas2;
        StaticLayout staticLayout = this.C;
        if (staticLayout == null) {
            return;
        }
        int iSave = canvas.save();
        canvas.translate(this.D, this.E);
        int iAlpha = Color.alpha(0);
        Paint paint = this.f34643i;
        if (iAlpha > 0) {
            paint.setColor(0);
            canvas2 = canvas;
            canvas2.drawRect(-this.F, 0.0f, staticLayout.getWidth() + this.F, staticLayout.getHeight(), paint);
        } else {
            canvas2 = canvas;
        }
        if (Color.alpha(this.f34653t) > 0) {
            paint.setColor(this.f34653t);
            float lineTop = staticLayout.getLineTop(0);
            int lineCount = staticLayout.getLineCount();
            for (int i10 = 0; i10 < lineCount; i10++) {
                float lineLeft = staticLayout.getLineLeft(i10) - this.F;
                RectF rectF = this.f34635a;
                rectF.left = lineLeft;
                rectF.right = staticLayout.getLineRight(i10) + this.F;
                rectF.top = lineTop;
                lineTop = staticLayout.getLineBottom(i10);
                rectF.bottom = lineTop;
                float f10 = this.f34636b;
                canvas2.drawRoundRect(rectF, f10, f10, paint);
            }
        }
        int i11 = this.f34654v;
        TextPaint textPaint = this.f34642h;
        if (i11 == 1) {
            textPaint.setStrokeJoin(Paint.Join.ROUND);
            textPaint.setStrokeWidth(this.f34637c);
            textPaint.setColor(this.u);
            textPaint.setStyle(Paint.Style.FILL_AND_STROKE);
            staticLayout.draw(canvas2);
        } else {
            float f11 = this.f34638d;
            if (i11 == 2) {
                float f12 = this.f34639e;
                textPaint.setShadowLayer(f11, f12, f12, this.u);
            } else if (i11 == 3 || i11 == 4) {
                boolean z10 = i11 == 3;
                int i12 = z10 ? -1 : this.u;
                int i13 = z10 ? this.u : -1;
                float f13 = f11 / 2.0f;
                textPaint.setColor(this.f34652s);
                textPaint.setStyle(Paint.Style.FILL);
                float f14 = -f13;
                textPaint.setShadowLayer(f11, f14, f14, i12);
                staticLayout.draw(canvas2);
                textPaint.setShadowLayer(f11, f13, f13, i13);
            }
        }
        textPaint.setColor(this.f34652s);
        textPaint.setStyle(Paint.Style.FILL);
        staticLayout.draw(canvas2);
        textPaint.setShadowLayer(0.0f, 0.0f, 0.0f, 0);
        canvas2.restoreToCount(iSave);
    }
}
