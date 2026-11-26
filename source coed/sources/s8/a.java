package s8;

import android.animation.ValueAnimator;
import com.google.android.material.bottomsheet.BottomSheetBehavior;
import l9.h;

/* JADX INFO: loaded from: classes.dex */
public final class a implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ BottomSheetBehavior f32625a;

    public a(BottomSheetBehavior bottomSheetBehavior) {
        this.f32625a = bottomSheetBehavior;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        float fFloatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        h hVar = this.f32625a.f11445i;
        if (hVar != null) {
            h.c cVar = hVar.f27530b;
            if (cVar.j != fFloatValue) {
                cVar.j = fFloatValue;
                hVar.f27534f = true;
                hVar.f27535g = true;
                hVar.invalidateSelf();
            }
        }
    }
}
