package ya;

import android.animation.ValueAnimator;
import android.graphics.RectF;
import cc.p;
import com.ramotion.fluidslider.FluidSlider;

/* JADX INFO: loaded from: classes3.dex */
public final class c implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ FluidSlider f37156a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ float f37157b;

    public c(FluidSlider fluidSlider, float f10) {
        this.f37156a = fluidSlider;
        this.f37157b = f10;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        Object animatedValue = valueAnimator.getAnimatedValue();
        if (animatedValue == null) {
            throw new p("null cannot be cast to non-null type kotlin.Float");
        }
        float fFloatValue = ((Float) animatedValue).floatValue();
        FluidSlider fluidSlider = this.f37156a;
        RectF rectF = fluidSlider.f21087o;
        rectF.offsetTo(rectF.left, fFloatValue);
        RectF rectF2 = fluidSlider.f21090r;
        rectF2.offsetTo(rectF2.left, fFloatValue + this.f37157b);
        fluidSlider.invalidate();
    }
}
