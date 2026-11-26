package mh;

import android.view.View;
import android.view.ViewPropertyAnimator;
import androidx.recyclerview.widget.RecyclerView;
import java.util.List;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class n implements za.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ p<Object> f28478a;

    public n(p<Object> pVar) {
        this.f28478a = pVar;
    }

    @Override // za.p
    public final void a(RecyclerView.d0 d0Var, int i10) {
        pc.l<T, cc.r> lVar;
        p<Object> pVar = this.f28478a;
        List<T> list = pVar.f28487h;
        pc.p<Integer, Integer, cc.r> pVar2 = pVar.f28482c;
        if (pVar2 != null) {
            pVar2.invoke(Integer.valueOf(i10), Integer.valueOf(list.size()));
        }
        if (i10 >= 0 && i10 < list.size() && (lVar = pVar.f28481b) != 0) {
            lVar.invoke(list.get(i10));
        }
        View view = pVar.f28496r;
        float fM = 0.0f;
        if (view != null) {
            if (!view.equals(d0Var != null ? d0Var.itemView : null)) {
                ViewPropertyAnimator duration = view.animate().scaleX(1.0f).scaleY(1.0f).translationZ(0.0f).setDuration(pVar.f28495q);
                if (pVar.f28497s) {
                    duration.alpha(pVar.f28498t);
                }
                duration.start();
            }
        }
        if (d0Var == null || (pVar.f28494p <= 1.0f && !pVar.f28497s)) {
            pVar.f28496r = null;
            return;
        }
        ViewPropertyAnimator viewPropertyAnimatorScaleY = d0Var.itemView.animate().scaleX(pVar.f28494p).scaleY(pVar.f28494p);
        if (pVar.f28494p > 1.0f) {
            boolean z10 = m1.f35931a;
            fM = m1.m(4);
        }
        ViewPropertyAnimator duration2 = viewPropertyAnimatorScaleY.translationZ(fM).setDuration(pVar.f28495q);
        if (pVar.f28497s) {
            duration2.alpha(1.0f);
        }
        duration2.start();
        pVar.f28496r = d0Var.itemView;
    }
}
