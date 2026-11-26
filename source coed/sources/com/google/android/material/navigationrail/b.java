package com.google.android.material.navigationrail;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.view.View;
import android.view.ViewGroup;
import androidx.transition.g;
import androidx.transition.o;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class b extends g {
    @Override // androidx.transition.g
    public final void d(o oVar) {
        oVar.f4160a.put("NavigationRailLabelVisibility", Integer.valueOf(oVar.f4161b.getVisibility()));
    }

    @Override // androidx.transition.g
    public final void g(o oVar) {
        oVar.f4160a.put("NavigationRailLabelVisibility", Integer.valueOf(oVar.f4161b.getVisibility()));
    }

    @Override // androidx.transition.g
    public final Animator k(ViewGroup viewGroup, o oVar, o oVar2) {
        if (oVar == null) {
            return null;
        }
        HashMap map = oVar.f4160a;
        if (oVar2 == null) {
            return null;
        }
        HashMap map2 = oVar2.f4160a;
        if (map.get("NavigationRailLabelVisibility") == null || map2.get("NavigationRailLabelVisibility") == null || ((Integer) map.get("NavigationRailLabelVisibility")).intValue() != 8 || ((Integer) map2.get("NavigationRailLabelVisibility")).intValue() != 0) {
            return null;
        }
        final View view = oVar2.f4161b;
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.google.android.material.navigationrail.a
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                view.setTranslationX((1.0f - valueAnimator.getAnimatedFraction()) * (-30.0f));
            }
        });
        return valueAnimatorOfFloat;
    }
}
