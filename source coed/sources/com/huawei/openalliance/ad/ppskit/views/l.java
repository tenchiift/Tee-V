package com.huawei.openalliance.ad.ppskit.views;

import android.animation.AnimatorSet;
import android.animation.Keyframe;
import android.animation.PropertyValuesHolder;
import android.animation.ValueAnimator;
import android.graphics.Bitmap;
import android.view.View;
import com.huawei.openalliance.ad.ppskit.kx;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19707a = "ParticleAnimator";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static int f19708b = 80;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ValueAnimator f19709c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private AnimatorSet f19710d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Bitmap f19711e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private float f19712f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private float f19713g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private float f19714h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private float f19715i;
    private float j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private float f19716k;

    public l(float[][] fArr, int[] iArr, Bitmap bitmap, final View view) {
        this.f19711e = bitmap;
        this.j = bitmap.getWidth();
        this.f19716k = bitmap.getHeight();
        ValueAnimator valueAnimatorOfPropertyValuesHolder = ValueAnimator.ofPropertyValuesHolder(PropertyValuesHolder.ofKeyframe(View.TRANSLATION_X, Keyframe.ofFloat(0.0f, view.getWidth() * fArr[0][0]), Keyframe.ofFloat(1.0f, (view.getWidth() * fArr[0][1]) - (this.j / 2.0f))), PropertyValuesHolder.ofKeyframe(View.TRANSLATION_Y, Keyframe.ofFloat(0.0f, view.getHeight() * fArr[1][0]), Keyframe.ofFloat(1.0f, fArr[1][1] < 0.0f ? (view.getHeight() * fArr[1][1]) - this.f19716k : view.getHeight() * fArr[1][1])), PropertyValuesHolder.ofKeyframe(View.SCALE_X, Keyframe.ofFloat(0.0f, fArr[2][0]), Keyframe.ofFloat(1.0f, fArr[2][1])), PropertyValuesHolder.ofKeyframe(View.SCALE_Y, Keyframe.ofFloat(0.0f, fArr[2][0]), Keyframe.ofFloat(1.0f, fArr[2][1])));
        this.f19709c = valueAnimatorOfPropertyValuesHolder;
        valueAnimatorOfPropertyValuesHolder.setInterpolator(new kx(1.0f, 0.0f, 1.0f, 1.0f));
        this.f19709c.setDuration(iArr[1] + f19708b);
        this.f19709c.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.huawei.openalliance.ad.ppskit.views.l.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                try {
                    l.this.f19712f = ((Float) valueAnimator.getAnimatedValue(View.TRANSLATION_X.getName())).floatValue();
                    l.this.f19713g = ((Float) valueAnimator.getAnimatedValue(View.TRANSLATION_Y.getName())).floatValue();
                    l.this.f19714h = ((Float) valueAnimator.getAnimatedValue(View.SCALE_X.getName())).floatValue();
                    l.this.f19715i = ((Float) valueAnimator.getAnimatedValue(View.SCALE_Y.getName())).floatValue();
                    view.postInvalidate();
                } catch (Throwable th2) {
                    lw.c(l.f19707a, "onAnimationUpdate: %s", th2.getClass().getSimpleName());
                }
            }
        });
        this.f19710d = new AnimatorSet();
        PropertyValuesHolder propertyValuesHolderOfKeyframe = PropertyValuesHolder.ofKeyframe(View.ALPHA, Keyframe.ofFloat(0.0f, 1.0f), Keyframe.ofFloat(1.0f, 1.0f));
        ValueAnimator valueAnimatorOfPropertyValuesHolder2 = ValueAnimator.ofPropertyValuesHolder(propertyValuesHolderOfKeyframe);
        valueAnimatorOfPropertyValuesHolder2.setDuration(iArr[0]);
        ValueAnimator valueAnimatorOfPropertyValuesHolder3 = ValueAnimator.ofPropertyValuesHolder(propertyValuesHolderOfKeyframe);
        valueAnimatorOfPropertyValuesHolder3.setDuration(((ParticleRelativeLayout.f19374a - ((long) iArr[0])) - ((long) iArr[1])) - ((long) f19708b));
        this.f19710d.playSequentially(valueAnimatorOfPropertyValuesHolder2, this.f19709c, valueAnimatorOfPropertyValuesHolder3);
    }

    public AnimatorSet a() {
        return this.f19710d;
    }

    public float b() {
        return this.f19712f;
    }

    public float c() {
        return this.f19713g;
    }

    public float d() {
        return (this.j * this.f19714h) + this.f19712f;
    }

    public float e() {
        return (this.f19716k * this.f19715i) + this.f19713g;
    }

    public float f() {
        return this.f19714h;
    }

    public float g() {
        return this.f19715i;
    }

    public Bitmap h() {
        return this.f19711e;
    }
}
