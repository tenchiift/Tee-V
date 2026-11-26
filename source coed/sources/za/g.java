package za;

import android.content.Context;
import android.util.DisplayMetrics;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import com.huawei.hms.framework.common.NetworkUtil;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager;

/* JADX INFO: loaded from: classes3.dex */
public final class g extends androidx.recyclerview.widget.p {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f37405f = 500;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final float f37406g = 100.0f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public DpadRecyclerView f37407h;

    public static final class a extends androidx.recyclerview.widget.o {

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public final /* synthetic */ RecyclerView.o f37409r;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(RecyclerView.o oVar, Context context) {
            super(context);
            this.f37409r = oVar;
        }

        @Override // androidx.recyclerview.widget.o, androidx.recyclerview.widget.RecyclerView.y
        public final void e(View view, RecyclerView.y.a aVar) {
            int[] iArrB = g.this.b(this.f37409r, view);
            int i10 = iArrB[0];
            int i11 = iArrB[1];
            int iK = k((int) Math.max(Math.abs(i10), Math.abs(i11)));
            if (iK > 0) {
                aVar.b(i10, i11, iK, this.j);
            }
        }

        @Override // androidx.recyclerview.widget.o
        public final float j(DisplayMetrics displayMetrics) {
            return g.this.f37406g / displayMetrics.densityDpi;
        }

        @Override // androidx.recyclerview.widget.o
        public final int l(int i10) {
            return (int) Math.min(g.this.f37405f, super.l(i10));
        }
    }

    @Override // androidx.recyclerview.widget.a0
    public final void a(RecyclerView recyclerView) {
        super.a(recyclerView);
        if (recyclerView instanceof DpadRecyclerView) {
            this.f37407h = (DpadRecyclerView) recyclerView;
            return;
        }
        this.f37407h = null;
        if (recyclerView != null) {
            throw new IllegalArgumentException("Only DpadRecyclerView can be used with DpadSnapHelper");
        }
    }

    @Override // androidx.recyclerview.widget.a0
    public final int[] b(RecyclerView.o oVar, View view) {
        int[] iArr = {0, 0};
        if (!(oVar instanceof PivotLayoutManager)) {
            return iArr;
        }
        PivotLayoutManager pivotLayoutManager = (PivotLayoutManager) oVar;
        int iB = pivotLayoutManager.f21143t.b(view);
        pivotLayoutManager.f21141r.getClass();
        int iB2 = db.b.b(view);
        if (iB2 != -1) {
            pivotLayoutManager.f21144v.c(iB2, 0, true);
        }
        if (pivotLayoutManager.f21140q.a()) {
            iArr[0] = iB;
            return iArr;
        }
        iArr[1] = iB;
        return iArr;
    }

    @Override // androidx.recyclerview.widget.a0
    public final RecyclerView.y c(RecyclerView.o oVar) {
        DpadRecyclerView dpadRecyclerView = this.f37407h;
        if (dpadRecyclerView != null && (oVar instanceof RecyclerView.y.b)) {
            return new a(oVar, dpadRecyclerView.getContext());
        }
        return null;
    }

    @Override // androidx.recyclerview.widget.p, androidx.recyclerview.widget.a0
    public final View d(RecyclerView.o oVar) {
        int iAbs;
        View view = null;
        if (!(oVar instanceof PivotLayoutManager)) {
            return null;
        }
        PivotLayoutManager pivotLayoutManager = (PivotLayoutManager) oVar;
        int iW = pivotLayoutManager.w();
        int i10 = NetworkUtil.UNAVAILABLE;
        for (int i11 = 0; i11 < iW; i11++) {
            View viewV = oVar.v(i11);
            if (viewV != null && (iAbs = Math.abs(pivotLayoutManager.f21143t.b(viewV))) < i10 && viewV.hasFocusable()) {
                view = viewV;
                i10 = iAbs;
            }
        }
        return view;
    }
}
