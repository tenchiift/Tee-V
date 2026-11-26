package androidx.mediarouter.app;

import android.view.animation.Animation;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class h implements Animation.AnimationListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ f f3234a;

    public h(f fVar) {
        this.f3234a = fVar;
    }

    @Override // android.view.animation.Animation.AnimationListener
    public final void onAnimationEnd(Animation animation) {
    }

    @Override // android.view.animation.Animation.AnimationListener
    public final void onAnimationRepeat(Animation animation) {
    }

    @Override // android.view.animation.Animation.AnimationListener
    public final void onAnimationStart(Animation animation) {
        f fVar = this.f3234a;
        OverlayListView overlayListView = fVar.D;
        ArrayList arrayList = overlayListView.f3141a;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            OverlayListView.a aVar = (OverlayListView.a) obj;
            if (!aVar.j) {
                aVar.f3150i = overlayListView.getDrawingTime();
                aVar.j = true;
            }
        }
        fVar.D.postDelayed(fVar.f3197n0, fVar.f3184g0);
    }
}
