package vh;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.net.Uri;
import android.util.Property;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.widget.ImageView;
import androidx.recyclerview.widget.RecyclerView;
import kg.f3;
import studio.scillarium.ottnavigator.ui.views.HudInfoView;

/* JADX INFO: loaded from: classes4.dex */
public final class e {
    public static void a(long j, pc.a aVar) {
        View view;
        if (f3.B.d() >= 1 && (view = (View) aVar.invoke()) != null) {
            AnimatorSet animatorSet = new AnimatorSet();
            animatorSet.playTogether(ObjectAnimator.ofFloat(view, (Property<View, Float>) View.SCALE_X, 0.9f, 1.0f), ObjectAnimator.ofFloat(view, (Property<View, Float>) View.SCALE_Y, 0.9f, 1.0f), ObjectAnimator.ofFloat(view, (Property<View, Float>) View.ALPHA, 0.2f, 1.0f));
            animatorSet.setDuration(j);
            animatorSet.setInterpolator(new AccelerateDecelerateInterpolator());
            animatorSet.start();
        }
    }

    public static void b(pc.a aVar) {
        Integer num = 200;
        a(num.longValue(), aVar);
    }

    public static void c(View view, long j, boolean z10, boolean z11, int i10) {
        boolean z12 = (i10 & 32) != 0 ? false : z11;
        if (view == null || f3.B.d() < 1) {
            return;
        }
        view.setVisibility(0);
        view.getViewTreeObserver().addOnGlobalLayoutListener(new c(view, z10, z12, j));
    }

    public static void d(final RecyclerView recyclerView, int i10, int i11, int i12, int i13) {
        ValueAnimator valueAnimatorOfInt;
        recyclerView.setVisibility(0);
        if (i10 == i11 && i12 == i13) {
            return;
        }
        AnimatorSet animatorSet = new AnimatorSet();
        ValueAnimator valueAnimatorOfInt2 = null;
        if (i10 != i11) {
            Integer numValueOf = Integer.valueOf(i10);
            if (i10 == 0) {
                numValueOf = null;
            }
            valueAnimatorOfInt = ValueAnimator.ofInt(numValueOf != null ? numValueOf.intValue() : i11 / 10, i11);
            valueAnimatorOfInt.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: vh.a
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    View view = recyclerView;
                    view.getLayoutParams().width = ((Integer) valueAnimator.getAnimatedValue()).intValue();
                    view.requestLayout();
                }
            });
            cc.r rVar = cc.r.f5602a;
        } else {
            valueAnimatorOfInt = null;
        }
        if (i12 != i13) {
            valueAnimatorOfInt2 = ValueAnimator.ofInt(i12, i13);
            valueAnimatorOfInt2.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: vh.b
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    View view = recyclerView;
                    ((ViewGroup.MarginLayoutParams) view.getLayoutParams()).leftMargin = ((Integer) valueAnimator.getAnimatedValue()).intValue();
                    view.requestLayout();
                }
            });
            cc.r rVar2 = cc.r.f5602a;
        }
        animatorSet.playTogether(dc.k.v(new ValueAnimator[]{valueAnimatorOfInt, valueAnimatorOfInt2}));
        animatorSet.setDuration(85L);
        animatorSet.setInterpolator(new AccelerateDecelerateInterpolator());
        animatorSet.start();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static void e(ImageView imageView, ImageView imageView2, Uri uri, ag.a0 a0Var, HudInfoView.c cVar, HudInfoView.d dVar, int i10) {
        ag.a0 a0Var2 = (i10 & 8) != 0 ? null : a0Var;
        HudInfoView.c cVar2 = (i10 & 16) != 0 ? null : cVar;
        HudInfoView.d dVar2 = (i10 & 32) != 0 ? null : dVar;
        Object tag = imageView.getTag();
        Integer num = tag instanceof Integer ? (Integer) tag : null;
        int iIntValue = num != null ? num.intValue() : 0;
        cc.j jVar = iIntValue % 2 == 1 ? new cc.j(imageView, imageView2) : new cc.j(imageView2, imageView);
        ImageView imageView3 = (ImageView) jVar.f5588a;
        ImageView imageView4 = (ImageView) jVar.f5589b;
        imageView.setTag(Integer.valueOf(iIntValue + 1));
        Object tag2 = imageView2.getTag();
        Integer num2 = tag2 instanceof Integer ? (Integer) tag2 : null;
        int iIntValue2 = (num2 != null ? num2.intValue() : 0) + 1;
        imageView2.setTag(Integer.valueOf(iIntValue2));
        gd.c cVar3 = zc.r0.f37554a;
        zc.f.b(zc.d0.a(ed.r.f22573a), null, new d(imageView4, uri, cVar2, imageView2, iIntValue2, a0Var2, imageView3, dVar2, null), 3);
    }
}
