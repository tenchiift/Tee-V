package mh;

import ag.g0;
import android.view.MotionEvent;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class g implements RecyclerView.s {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Integer f28465a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f28466b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f28467c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f28468d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ p<Object> f28469e;

    public g(p<Object> pVar) {
        this.f28469e = pVar;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.s
    public final boolean a(RecyclerView recyclerView, MotionEvent motionEvent) {
        View viewD;
        p<Object> pVar = this.f28469e;
        List<T> list = pVar.f28487h;
        float x2 = motionEvent.getX();
        float y8 = motionEvent.getY();
        int iE = recyclerView.f3716f.e() - 1;
        while (true) {
            if (iE < 0) {
                viewD = null;
                break;
            }
            viewD = recyclerView.f3716f.d(iE);
            float translationX = viewD.getTranslationX();
            float translationY = viewD.getTranslationY();
            if (x2 >= viewD.getLeft() + translationX && x2 <= viewD.getRight() + translationX && y8 >= viewD.getTop() + translationY && y8 <= viewD.getBottom() + translationY) {
                break;
            }
            iE--;
        }
        if (viewD != null) {
            RecyclerView.d0 d0VarO = RecyclerView.O(viewD);
            int absoluteAdapterPosition = d0VarO != null ? d0VarO.getAbsoluteAdapterPosition() : -1;
            if (motionEvent.getAction() == 0) {
                this.f28465a = Integer.valueOf(absoluteAdapterPosition);
                this.f28466b = motionEvent.getX();
                this.f28467c = motionEvent.getY();
                cc.n nVar = g0.f588c;
                this.f28468d = System.currentTimeMillis() + g0.f586a;
                return false;
            }
            if (motionEvent.getAction() == 1) {
                Integer num = this.f28465a;
                if (num != null && num.intValue() == absoluteAdapterPosition && Math.abs(this.f28466b - motionEvent.getX()) < 50.0f && Math.abs(this.f28467c - motionEvent.getY()) < 50.0f) {
                    cc.n nVar2 = g0.f588c;
                    if (this.f28468d + ((long) 200) >= System.currentTimeMillis() + g0.f586a) {
                        DpadRecyclerView dpadRecyclerView = pVar.j;
                        if (dpadRecyclerView != null && !dpadRecyclerView.y0().f21140q.f501k) {
                            dpadRecyclerView.setSelectedPosition(absoluteAdapterPosition);
                            dpadRecyclerView.setSmoothFocusChangesEnabled(false);
                            dpadRecyclerView.setScrollEnabled(true);
                            dpadRecyclerView.setSmoothFocusChangesEnabled(true);
                        }
                        if (!viewD.isFocused() && absoluteAdapterPosition >= 0 && absoluteAdapterPosition < list.size()) {
                            if (((Boolean) pVar.f28484e.invoke(list.get(absoluteAdapterPosition))).booleanValue()) {
                                viewD.performClick();
                                return true;
                            }
                        }
                    }
                }
                this.f28465a = -1;
                this.f28466b = 0.0f;
                this.f28467c = 0.0f;
            }
        }
        return false;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.s
    public final void b(MotionEvent motionEvent) {
    }
}
