package sh;

import android.app.Activity;
import android.view.View;
import android.widget.FrameLayout;
import androidx.recyclerview.widget.RecyclerView;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;

/* JADX INFO: loaded from: classes4.dex */
public final class l3 implements View.OnLayoutChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ k3 f33004a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f33005b;

    public l3(k3 k3Var, RecyclerView recyclerView) {
        this.f33004a = k3Var;
        this.f33005b = recyclerView;
    }

    @Override // android.view.View.OnLayoutChangeListener
    public final void onLayoutChange(View view, int i10, int i11, int i12, int i13, int i14, int i15, int i16, int i17) {
        view.removeOnLayoutChangeListener(this);
        RecyclerView recyclerView = this.f33005b;
        int width = recyclerView.getWidth();
        k3 k3Var = this.f33004a;
        k3Var.f32952h = width;
        recyclerView.setVisibility(8);
        FrameLayout frameLayout = (FrameLayout) recyclerView.getParent();
        Activity activity = k3Var.f32945a;
        DpadRecyclerView dpadRecyclerView = new DpadRecyclerView(activity, null, 6);
        dpadRecyclerView.setOrientation(1);
        dpadRecyclerView.setClipChildren(false);
        dpadRecyclerView.setClipToPadding(false);
        frameLayout.addView(dpadRecyclerView, k3Var.f32952h / 2, -1);
        cc.r rVar = cc.r.f5602a;
        cc.j jVar = new cc.j(1, k3Var.d(dpadRecyclerView, 1));
        DpadRecyclerView dpadRecyclerView2 = new DpadRecyclerView(activity, null, 6);
        dpadRecyclerView2.setOrientation(1);
        dpadRecyclerView2.setClipChildren(false);
        dpadRecyclerView2.setClipToPadding(false);
        frameLayout.addView(dpadRecyclerView2, k3Var.f32952h / 2, -1);
        cc.j jVar2 = new cc.j(2, k3Var.d(dpadRecyclerView2, 2));
        DpadRecyclerView dpadRecyclerView3 = new DpadRecyclerView(activity, null, 6);
        dpadRecyclerView3.setOrientation(1);
        dpadRecyclerView3.setClipChildren(false);
        dpadRecyclerView3.setClipToPadding(false);
        frameLayout.addView(dpadRecyclerView3, k3Var.f32952h / 2, -1);
        cc.j jVar3 = new cc.j(3, k3Var.d(dpadRecyclerView3, 3));
        DpadRecyclerView dpadRecyclerView4 = new DpadRecyclerView(activity, null, 6);
        dpadRecyclerView4.setOrientation(1);
        dpadRecyclerView4.setClipChildren(false);
        dpadRecyclerView4.setClipToPadding(false);
        frameLayout.addView(dpadRecyclerView4, k3Var.f32952h / 2, -1);
        k3Var.f32950f = dc.b0.g(jVar, jVar2, jVar3, new cc.j(4, k3Var.d(dpadRecyclerView4, 4)));
    }
}
