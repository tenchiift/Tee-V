package androidx.mediarouter.app;

import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.animation.AlphaAnimation;
import android.view.animation.AnimationSet;
import android.view.animation.TranslateAnimation;
import androidx.mediarouter.media.w;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class g implements ViewTreeObserver.OnGlobalLayoutListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Map f3231a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Map f3232b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ f f3233c;

    public g(f fVar, HashMap map, HashMap map2) {
        this.f3233c = fVar;
        this.f3231a = map;
        this.f3232b = map2;
    }

    @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
    public final void onGlobalLayout() {
        Map map;
        Map map2;
        OverlayListView.a aVar;
        f fVar = this.f3233c;
        fVar.D.getViewTreeObserver().removeGlobalOnLayoutListener(this);
        HashSet hashSet = fVar.G;
        if (hashSet == null || fVar.H == null) {
            return;
        }
        int size = hashSet.size() - fVar.H.size();
        h hVar = new h(fVar);
        int firstVisiblePosition = fVar.D.getFirstVisiblePosition();
        int i10 = 0;
        boolean z10 = false;
        while (true) {
            int childCount = fVar.D.getChildCount();
            map = this.f3231a;
            map2 = this.f3232b;
            if (i10 >= childCount) {
                break;
            }
            View childAt = fVar.D.getChildAt(i10);
            w.g item = fVar.E.getItem(firstVisiblePosition + i10);
            Rect rect = (Rect) map.get(item);
            int top = childAt.getTop();
            int i11 = rect != null ? rect.top : (fVar.N * size) + top;
            AnimationSet animationSet = new AnimationSet(true);
            HashSet hashSet2 = fVar.G;
            if (hashSet2 != null && hashSet2.contains(item)) {
                AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 0.0f);
                alphaAnimation.setDuration(fVar.f3186h0);
                animationSet.addAnimation(alphaAnimation);
                i11 = top;
            }
            TranslateAnimation translateAnimation = new TranslateAnimation(0.0f, 0.0f, i11 - top, 0.0f);
            translateAnimation.setDuration(fVar.f3184g0);
            animationSet.addAnimation(translateAnimation);
            animationSet.setFillAfter(true);
            animationSet.setFillEnabled(true);
            animationSet.setInterpolator(fVar.f3189j0);
            if (!z10) {
                animationSet.setAnimationListener(hVar);
                z10 = true;
            }
            childAt.clearAnimation();
            childAt.startAnimation(animationSet);
            map.remove(item);
            map2.remove(item);
            i10++;
        }
        for (Map.Entry entry : map2.entrySet()) {
            w.g gVar = (w.g) entry.getKey();
            BitmapDrawable bitmapDrawable = (BitmapDrawable) entry.getValue();
            Rect rect2 = (Rect) map.get(gVar);
            if (fVar.H.contains(gVar)) {
                aVar = new OverlayListView.a(bitmapDrawable, rect2);
                aVar.f3149h = 0.0f;
                aVar.f3146e = fVar.f3188i0;
                aVar.f3145d = fVar.f3189j0;
            } else {
                int i12 = fVar.N * size;
                OverlayListView.a aVar2 = new OverlayListView.a(bitmapDrawable, rect2);
                aVar2.f3148g = i12;
                aVar2.f3146e = fVar.f3184g0;
                aVar2.f3145d = fVar.f3189j0;
                aVar2.f3152l = new c(fVar, gVar);
                fVar.I.add(gVar);
                aVar = aVar2;
            }
            fVar.D.f3141a.add(aVar);
        }
    }
}
