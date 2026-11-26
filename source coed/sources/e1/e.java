package e1;

import android.annotation.SuppressLint;
import android.graphics.Paint;
import android.text.style.ReplacementSpan;

/* JADX INFO: loaded from: classes.dex */
public abstract class e extends ReplacementSpan {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h f21927b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Paint.FontMetricsInt f21926a = new Paint.FontMetricsInt();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public short f21928c = -1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f21929d = 1.0f;

    public e(h hVar) {
        cd.f.h(hVar, "rasterizer cannot be null");
        this.f21927b = hVar;
    }

    @Override // android.text.style.ReplacementSpan
    public final int getSize(Paint paint, @SuppressLint({"UnknownNullness"}) CharSequence charSequence, int i10, int i11, Paint.FontMetricsInt fontMetricsInt) {
        Paint.FontMetricsInt fontMetricsInt2 = this.f21926a;
        paint.getFontMetricsInt(fontMetricsInt2);
        float fAbs = Math.abs(fontMetricsInt2.descent - fontMetricsInt2.ascent) * 1.0f;
        h hVar = this.f21927b;
        f1.a aVarB = hVar.b();
        int iA = aVarB.a(14);
        this.f21929d = fAbs / (iA != 0 ? aVarB.f22637b.getShort(iA + aVarB.f22636a) : (short) 0);
        f1.a aVarB2 = hVar.b();
        int iA2 = aVarB2.a(14);
        if (iA2 != 0) {
            aVarB2.f22637b.getShort(iA2 + aVarB2.f22636a);
        }
        f1.a aVarB3 = hVar.b();
        int iA3 = aVarB3.a(12);
        short s10 = (short) ((iA3 != 0 ? aVarB3.f22637b.getShort(iA3 + aVarB3.f22636a) : (short) 0) * this.f21929d);
        this.f21928c = s10;
        if (fontMetricsInt != null) {
            fontMetricsInt.ascent = fontMetricsInt2.ascent;
            fontMetricsInt.descent = fontMetricsInt2.descent;
            fontMetricsInt.top = fontMetricsInt2.top;
            fontMetricsInt.bottom = fontMetricsInt2.bottom;
        }
        return s10;
    }
}
