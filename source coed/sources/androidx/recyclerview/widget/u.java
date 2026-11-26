package androidx.recyclerview.widget;

import android.annotation.SuppressLint;
import android.content.Context;
import android.graphics.PointF;
import android.util.DisplayMetrics;
import android.view.View;
import com.huawei.hms.framework.common.NetworkUtil;

/* JADX INFO: loaded from: classes.dex */
public final class u extends a0 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public s f4065d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public r f4066e;

    public class a extends o {
        public a(Context context) {
            super(context);
        }

        @Override // androidx.recyclerview.widget.o, androidx.recyclerview.widget.RecyclerView.y
        public final void e(View view, RecyclerView.y.a aVar) {
            u uVar = u.this;
            int[] iArrB = uVar.b(uVar.f3898a.getLayoutManager(), view);
            int i10 = iArrB[0];
            int i11 = iArrB[1];
            int iK = k(Math.max(Math.abs(i10), Math.abs(i11)));
            if (iK > 0) {
                aVar.b(i10, i11, iK, this.j);
            }
        }

        @Override // androidx.recyclerview.widget.o
        public final float j(DisplayMetrics displayMetrics) {
            return 100.0f / displayMetrics.densityDpi;
        }

        @Override // androidx.recyclerview.widget.o
        public final int l(int i10) {
            return Math.min(100, super.l(i10));
        }
    }

    public static int g(View view, t tVar) {
        return ((tVar.c(view) / 2) + tVar.e(view)) - ((tVar.l() / 2) + tVar.k());
    }

    public static View h(RecyclerView.o oVar, t tVar) {
        int iW = oVar.w();
        View view = null;
        if (iW == 0) {
            return null;
        }
        int iL = (tVar.l() / 2) + tVar.k();
        int i10 = NetworkUtil.UNAVAILABLE;
        for (int i11 = 0; i11 < iW; i11++) {
            View viewV = oVar.v(i11);
            int iAbs = Math.abs(((tVar.c(viewV) / 2) + tVar.e(viewV)) - iL);
            if (iAbs < i10) {
                view = viewV;
                i10 = iAbs;
            }
        }
        return view;
    }

    @Override // androidx.recyclerview.widget.a0
    public final int[] b(RecyclerView.o oVar, View view) {
        int[] iArr = new int[2];
        if (oVar.e()) {
            iArr[0] = g(view, i(oVar));
        } else {
            iArr[0] = 0;
        }
        if (oVar.f()) {
            iArr[1] = g(view, j(oVar));
            return iArr;
        }
        iArr[1] = 0;
        return iArr;
    }

    @Override // androidx.recyclerview.widget.a0
    public final RecyclerView.y c(RecyclerView.o oVar) {
        if (oVar instanceof RecyclerView.y.b) {
            return new a(this.f3898a.getContext());
        }
        return null;
    }

    @Override // androidx.recyclerview.widget.a0
    @SuppressLint({"UnknownNullness"})
    public final View d(RecyclerView.o oVar) {
        if (oVar.f()) {
            return h(oVar, j(oVar));
        }
        if (oVar.e()) {
            return h(oVar, i(oVar));
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.recyclerview.widget.a0
    @SuppressLint({"UnknownNullness"})
    public final int e(RecyclerView.o oVar, int i10, int i11) {
        PointF pointFA;
        int iG = oVar.G();
        if (iG != 0) {
            View view = null;
            t tVarJ = oVar.f() ? j(oVar) : oVar.e() ? i(oVar) : null;
            if (tVarJ != null) {
                int iW = oVar.w();
                boolean z10 = false;
                View view2 = null;
                int i12 = Integer.MIN_VALUE;
                int i13 = NetworkUtil.UNAVAILABLE;
                for (int i14 = 0; i14 < iW; i14++) {
                    View viewV = oVar.v(i14);
                    if (viewV != null) {
                        int iG2 = g(viewV, tVarJ);
                        if (iG2 <= 0 && iG2 > i12) {
                            view2 = viewV;
                            i12 = iG2;
                        }
                        if (iG2 >= 0 && iG2 < i13) {
                            view = viewV;
                            i13 = iG2;
                        }
                    }
                }
                boolean z11 = !oVar.e() ? i11 <= 0 : i10 <= 0;
                if (z11 && view != null) {
                    return RecyclerView.o.L(view);
                }
                if (!z11 && view2 != null) {
                    return RecyclerView.o.L(view2);
                }
                if (z11) {
                    view = view2;
                }
                if (view != null) {
                    int iL = RecyclerView.o.L(view);
                    int iG3 = oVar.G();
                    if ((oVar instanceof RecyclerView.y.b) && (pointFA = ((RecyclerView.y.b) oVar).a(iG3 - 1)) != null && (pointFA.x < 0.0f || pointFA.y < 0.0f)) {
                        z10 = true;
                    }
                    int i15 = iL + (z10 == z11 ? -1 : 1);
                    if (i15 >= 0 && i15 < iG) {
                        return i15;
                    }
                }
            }
        }
        return -1;
    }

    public final t i(RecyclerView.o oVar) {
        r rVar = this.f4066e;
        if (rVar == null || rVar.f4062a != oVar) {
            this.f4066e = new r(oVar);
        }
        return this.f4066e;
    }

    public final t j(RecyclerView.o oVar) {
        s sVar = this.f4065d;
        if (sVar == null || sVar.f4062a != oVar) {
            this.f4065d = new s(oVar);
        }
        return this.f4065d;
    }
}
