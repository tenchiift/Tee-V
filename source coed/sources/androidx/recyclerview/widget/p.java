package androidx.recyclerview.widget;

import android.graphics.PointF;
import android.view.View;
import com.huawei.hms.framework.common.NetworkUtil;

/* JADX INFO: loaded from: classes.dex */
public class p extends a0 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public s f4059d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public r f4060e;

    @Override // androidx.recyclerview.widget.a0
    public View d(RecyclerView.o oVar) {
        throw null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.recyclerview.widget.a0
    public final int e(RecyclerView.o oVar, int i10, int i11) {
        int iG;
        View viewD;
        int iL;
        int i12;
        PointF pointFA;
        int iG2;
        int iG3;
        if ((oVar instanceof RecyclerView.y.b) && (iG = oVar.G()) != 0 && (viewD = d(oVar)) != null && (iL = RecyclerView.o.L(viewD)) != -1 && (pointFA = ((RecyclerView.y.b) oVar).a((i12 = iG - 1))) != null) {
            if (oVar.e()) {
                r rVar = this.f4060e;
                if (rVar == null || rVar.f4062a != oVar) {
                    this.f4060e = new r(oVar);
                }
                iG2 = g(oVar, this.f4060e, i10, 0);
                if (pointFA.x < 0.0f) {
                    iG2 = -iG2;
                }
            } else {
                iG2 = 0;
            }
            if (oVar.f()) {
                s sVar = this.f4059d;
                if (sVar == null || sVar.f4062a != oVar) {
                    this.f4059d = new s(oVar);
                }
                iG3 = g(oVar, this.f4059d, 0, i11);
                if (pointFA.y < 0.0f) {
                    iG3 = -iG3;
                }
            } else {
                iG3 = 0;
            }
            if (oVar.f()) {
                iG2 = iG3;
            }
            if (iG2 != 0) {
                int i13 = iL + iG2;
                int i14 = i13 >= 0 ? i13 : 0;
                return i14 >= iG ? i12 : i14;
            }
        }
        return -1;
    }

    public final int g(RecyclerView.o oVar, t tVar, int i10, int i11) {
        this.f3899b.fling(0, 0, i10, i11, Integer.MIN_VALUE, NetworkUtil.UNAVAILABLE, Integer.MIN_VALUE, NetworkUtil.UNAVAILABLE);
        int[] iArr = {this.f3899b.getFinalX(), this.f3899b.getFinalY()};
        int iW = oVar.w();
        float f10 = 1.0f;
        if (iW != 0) {
            View view = null;
            View view2 = null;
            int i12 = NetworkUtil.UNAVAILABLE;
            int i13 = Integer.MIN_VALUE;
            for (int i14 = 0; i14 < iW; i14++) {
                View viewV = oVar.v(i14);
                int iL = RecyclerView.o.L(viewV);
                if (iL != -1) {
                    if (iL < i12) {
                        view = viewV;
                        i12 = iL;
                    }
                    if (iL > i13) {
                        view2 = viewV;
                        i13 = iL;
                    }
                }
            }
            if (view != null && view2 != null) {
                int iMax = Math.max(tVar.b(view), tVar.b(view2)) - Math.min(tVar.e(view), tVar.e(view2));
                if (iMax != 0) {
                    f10 = (iMax * 1.0f) / ((i13 - i12) + 1);
                }
            }
        }
        if (f10 <= 0.0f) {
            return 0;
        }
        return Math.round((Math.abs(iArr[0]) > Math.abs(iArr[1]) ? iArr[0] : iArr[1]) / f10);
    }
}
