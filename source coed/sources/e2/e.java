package e2;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import com.google.android.material.snackbar.BaseTransientBottomBar;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class e extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21965a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f21966b;

    public /* synthetic */ e(Object obj, int i10) {
        this.f21965a = i10;
        this.f21966b = obj;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        switch (this.f21965a) {
            case 0:
                d dVar = (d) this.f21966b;
                ArrayList arrayList = new ArrayList(dVar.f21957e);
                int size = arrayList.size();
                for (int i10 = 0; i10 < size; i10++) {
                    ((c) arrayList.get(i10)).a(dVar);
                }
                break;
            default:
                ((BaseTransientBottomBar) this.f21966b).e();
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public void onAnimationStart(Animator animator) {
        switch (this.f21965a) {
            case 0:
                d dVar = (d) this.f21966b;
                ArrayList arrayList = new ArrayList(dVar.f21957e);
                int size = arrayList.size();
                for (int i10 = 0; i10 < size; i10++) {
                    ((c) arrayList.get(i10)).b(dVar);
                }
                break;
            default:
                super.onAnimationStart(animator);
                break;
        }
    }
}
