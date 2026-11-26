package studio.scillarium.ottnavigator.ui.views;

import ah.m2;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.text.Spannable;
import android.text.TextPaint;
import android.util.AttributeSet;
import android.widget.TextView;
import cc.n;
import gh.k;
import vh.p;

/* JADX INFO: loaded from: classes4.dex */
public class OutlineTextView extends TextView {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final /* synthetic */ int f33746d = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f33747a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final n f33748b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final n f33749c;

    public OutlineTextView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 4, 0);
    }

    public OutlineTextView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, 0);
        this.f33748b = new n(new k(this, 9));
        this.f33749c = new n(new m2(this, 14));
    }

    public /* synthetic */ OutlineTextView(Context context, AttributeSet attributeSet, int i10, int i11) {
        this(context, (i10 & 2) != 0 ? null : attributeSet, 0);
    }

    @Override // android.view.View
    public final void invalidate() {
        if (this.f33747a) {
            return;
        }
        super.invalidate();
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0033  */
    /* JADX WARN: Code duplicated, block: B:14:0x003c  */
    @Override // android.widget.TextView, android.view.View
    public final void onDraw(Canvas canvas) {
        if (getText().length() != 0) {
            n nVar = this.f33749c;
            if (((Number) nVar.getValue()).floatValue() >= 1.0f) {
                if (!isInEditMode()) {
                    n nVar2 = p.f35950a;
                    if (!((Boolean) p.f35959k.getValue()).booleanValue()) {
                        if (!(getText() instanceof Spannable)) {
                            this.f33747a = true;
                            ColorStateList textColors = getTextColors();
                            TextPaint paint = getPaint();
                            paint.setStyle(Paint.Style.STROKE);
                            paint.setStrokeJoin(Paint.Join.ROUND);
                            paint.setStrokeMiter(10.0f);
                            setTextColor((ColorStateList) this.f33748b.getValue());
                            paint.setStrokeWidth(((Number) nVar.getValue()).floatValue());
                            super.onDraw(canvas);
                            paint.setStyle(Paint.Style.FILL);
                            setTextColor(textColors);
                            this.f33747a = false;
                            super.onDraw(canvas);
                            return;
                        }
                    }
                } else if (!(getText() instanceof Spannable)) {
                    this.f33747a = true;
                    ColorStateList textColors2 = getTextColors();
                    TextPaint paint2 = getPaint();
                    paint2.setStyle(Paint.Style.STROKE);
                    paint2.setStrokeJoin(Paint.Join.ROUND);
                    paint2.setStrokeMiter(10.0f);
                    setTextColor((ColorStateList) this.f33748b.getValue());
                    paint2.setStrokeWidth(((Number) nVar.getValue()).floatValue());
                    super.onDraw(canvas);
                    paint2.setStyle(Paint.Style.FILL);
                    setTextColor(textColors2);
                    this.f33747a = false;
                    super.onDraw(canvas);
                    return;
                }
            }
        }
        super.onDraw(canvas);
    }

    @Override // android.widget.TextView, android.view.View
    public final void onMeasure(int i10, int i11) {
        super.onMeasure(i10, i11);
        if (getLayoutParams().width == -2) {
            int measuredWidth = getMeasuredWidth();
            int length = getText().length();
            if (length > 0) {
                setMeasuredDimension(measuredWidth + ((int) (measuredWidth / length)), getMeasuredHeight());
            }
        }
    }
}
