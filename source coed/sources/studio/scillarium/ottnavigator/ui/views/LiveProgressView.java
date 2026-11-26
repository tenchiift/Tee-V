package studio.scillarium.ottnavigator.ui.views;

import ag.g0;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.view.View;
import cc.n;
import ng.h;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class LiveProgressView extends View {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ int f33741e = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Paint f33742a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Paint f33743b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f33744c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float f33745d;

    public LiveProgressView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        Paint paint = new Paint();
        boolean z10 = m1.f35931a;
        paint.setColor(m1.c(R.attr.fg_normal, context));
        paint.setAlpha(127);
        this.f33742a = paint;
        Paint paint2 = new Paint();
        paint2.setColor(m1.c(R.attr.bg_dark, context));
        paint2.setAlpha(63);
        this.f33743b = paint2;
        this.f33744c = 40.0f;
        this.f33745d = 1.0f;
    }

    public final void a(Number number) {
        float fMax = Math.max(0.0f, Math.min(100.0f, number.floatValue()));
        if (this.f33744c == fMax) {
            return;
        }
        this.f33744c = fMax;
        invalidate();
    }

    public final void b(h hVar, long j) {
        n nVar = g0.f588c;
        a(Float.valueOf(100 * (hVar.x() ? 0.0f : (((long) ((int) (((System.currentTimeMillis() + g0.f586a) - j) / ((long) 1000)))) - ((long) hVar.f29066c)) / hVar.q())));
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        float width = getWidth();
        float height = getHeight();
        float f10 = this.f33745d;
        float f11 = ((width - (2 * f10)) * this.f33744c) / 100.0f;
        canvas.drawRect(f10, f10, f10 + f11, height - f10, this.f33742a);
        float f12 = this.f33745d;
        canvas.drawRect(f12 + f11, f12, width - f12, height - f12, this.f33743b);
    }
}
