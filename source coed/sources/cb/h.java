package cb;

import ah.a1;
import android.view.View;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import androidx.recyclerview.widget.RecyclerView;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;

/* JADX INFO: loaded from: classes3.dex */
public final class h implements ViewTreeObserver.OnGlobalFocusChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final DpadRecyclerView f5578a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a1 f5579b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f5580c;

    public h(DpadRecyclerView dpadRecyclerView, a1 a1Var) {
        this.f5578a = dpadRecyclerView;
        this.f5579b = a1Var;
        this.f5580c = dpadRecyclerView.hasFocus();
    }

    @Override // android.view.ViewTreeObserver.OnGlobalFocusChangeListener
    public final void onGlobalFocusChanged(View view, View view2) {
        RecyclerView recyclerView;
        boolean z10 = this.f5580c;
        DpadRecyclerView dpadRecyclerView = this.f5578a;
        if (!z10) {
            this.f5580c = dpadRecyclerView.hasFocus();
            return;
        }
        RecyclerView recyclerView2 = null;
        if (view == null) {
            recyclerView = null;
            break;
        }
        ViewParent parent = view.getParent();
        while (true) {
            if (parent == null) {
                recyclerView = null;
                break;
            } else {
                if (parent instanceof RecyclerView) {
                    recyclerView = (RecyclerView) parent;
                    break;
                }
                parent = parent.getParent();
            }
        }
        if (recyclerView != dpadRecyclerView) {
            return;
        }
        if (view2 != null) {
            for (ViewParent parent2 = view2.getParent(); parent2 != null; parent2 = parent2.getParent()) {
                if (parent2 instanceof RecyclerView) {
                    recyclerView2 = (RecyclerView) parent2;
                    break;
                }
            }
        }
        if (recyclerView2 != dpadRecyclerView) {
            this.f5579b.invoke();
            this.f5580c = false;
        }
    }
}
