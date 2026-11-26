package db;

import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import com.huawei.hms.framework.common.NetworkUtil;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager;
import java.util.WeakHashMap;
import t0.i0;
import t0.p0;

/* JADX INFO: loaded from: classes3.dex */
public abstract class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PivotLayoutManager f21700a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b f21701b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final bb.b f21702c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final i f21703d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f21704e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final a f21705f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final g f21706g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final d f21707h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final e f21708i;
    public final gb.a j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final gb.b f21709k;

    public h(PivotLayoutManager pivotLayoutManager, b bVar, bb.b bVar2) {
        this.f21700a = pivotLayoutManager;
        this.f21701b = bVar;
        this.f21702c = bVar2;
        i iVar = new i();
        iVar.f21710a = 0;
        iVar.f21711b = 0;
        iVar.f21712c = 0;
        iVar.f21713d = 0;
        this.f21703d = iVar;
        this.f21704e = new j(pivotLayoutManager, bVar);
        this.f21705f = new a(bVar);
        g gVar = new g();
        gVar.f21693a = -1;
        gVar.f21694b = -1;
        gVar.f21695c = NetworkUtil.UNAVAILABLE;
        gVar.f21696d = Integer.MIN_VALUE;
        this.f21706g = gVar;
        d dVar = new d();
        dVar.f21674a = 2;
        dVar.f21675b = 2;
        dVar.f21676c = 2;
        dVar.f21680g = true;
        dVar.f21683k = 8388611;
        dVar.f21684l = true;
        dVar.f21687o = za.a.f37392a;
        this.f21707h = dVar;
        this.f21708i = new e();
        this.j = new gb.a();
        this.f21709k = new gb.b();
    }

    public final void a(View view, d dVar) {
        boolean z10 = dVar.f21686n;
        PivotLayoutManager pivotLayoutManager = this.f21700a;
        if (z10) {
            if (dVar.b()) {
                pivotLayoutManager.b(view, -1, true);
                return;
            } else {
                pivotLayoutManager.b(view, 0, true);
                return;
            }
        }
        if (dVar.b()) {
            pivotLayoutManager.b(view, -1, false);
        } else {
            pivotLayoutManager.b(view, 0, false);
        }
    }

    public final int b(d dVar, gb.c cVar, RecyclerView.v vVar, RecyclerView.z zVar) {
        int i10 = dVar.f21677d;
        e eVar = this.f21708i;
        eVar.f21691a = 0;
        eVar.f21692b = false;
        j jVar = this.f21704e;
        jVar.b(vVar, dVar);
        int i11 = i10;
        int i12 = 0;
        while (cVar.b(dVar, zVar) && (i11 > 0 || dVar.f21685m)) {
            d(dVar, cVar, vVar, zVar, this.f21708i);
            int i13 = eVar.f21691a;
            int i14 = dVar.f21674a;
            int i15 = 1;
            if (i14 == 1) {
                i15 = -1;
            } else if (i14 != 2) {
                throw null;
            }
            dVar.j += i15 * i13;
            int i16 = eVar.f21691a;
            i12 += i16;
            if (!eVar.f21692b) {
                i11 -= i16;
            }
            if (i16 > 0) {
                jVar.b(vVar, dVar);
            } else if (cVar.b(dVar, zVar)) {
                Log.w("DpadRecyclerView", "View at position " + dVar.f21678e + " could not be laid out");
                dVar.c();
            } else {
                i11 = 0;
            }
            eVar.f21691a = 0;
            eVar.f21692b = false;
        }
        jVar.b(vVar, dVar);
        return i12;
    }

    public abstract View c(int i10, d dVar, gb.c cVar, RecyclerView.v vVar, RecyclerView.z zVar);

    public abstract void d(d dVar, gb.c cVar, RecyclerView.v vVar, RecyclerView.z zVar, e eVar);

    public abstract void e(View view, View view2, d dVar, gb.b bVar, RecyclerView.v vVar, RecyclerView.z zVar);

    public boolean f(View view, d dVar, gb.c cVar, RecyclerView.v vVar, RecyclerView.z zVar) {
        return false;
    }

    public void g(int i10) {
    }

    public void h() {
    }

    /* JADX WARN: Code duplicated, block: B:4:0x0018  */
    public void i(RecyclerView.z zVar) {
        boolean z10;
        int paddingStart;
        int iB = zVar.b();
        b bVar = this.f21701b;
        ab.c cVar = bVar.f21664b;
        int i10 = cVar.f494c;
        boolean zB = cVar.b();
        boolean zM = bVar.m();
        DpadRecyclerView dpadRecyclerView = bVar.f21672k;
        int paddingEnd = 0;
        if (dpadRecyclerView == null) {
            z10 = false;
        } else {
            ViewGroup.LayoutParams layoutParams = dpadRecyclerView.getLayoutParams();
            if ((cVar.b() && layoutParams.height == -2) || (cVar.a() && layoutParams.width == -2)) {
                z10 = true;
            } else {
                z10 = false;
            }
        }
        za.a aVar = cVar.f495d;
        d dVar = this.f21707h;
        dVar.f21688p = iB;
        dVar.f21679f = zM;
        dVar.f21683k = i10;
        dVar.f21684l = zB;
        dVar.f21685m = z10;
        dVar.f21680g = false;
        int i11 = zM ? 1 : 2;
        dVar.f21675b = i11;
        if (z10) {
            dVar.f21687o = za.a.f37392a;
        } else {
            dVar.f21687o = aVar;
        }
        dVar.f21676c = i11;
        dVar.f21689q = false;
        dVar.f21690r = false;
        bb.b bVar2 = this.f21702c;
        bVar2.f4591g = zB;
        bVar2.f4592h = zM;
        bb.c cVar2 = bVar2.f4589e;
        PivotLayoutManager pivotLayoutManager = bVar2.f4585a;
        cVar2.getClass();
        cVar2.f4596d = zB ? pivotLayoutManager.f3791o : pivotLayoutManager.f3790n;
        cVar2.f4595c = zM;
        if (zB) {
            cVar2.f4597e = pivotLayoutManager.K();
            cVar2.f4598f = pivotLayoutManager.H();
        } else {
            RecyclerView recyclerView = pivotLayoutManager.f3779b;
            if (recyclerView != null) {
                WeakHashMap<View, p0> weakHashMap = i0.f33904a;
                paddingStart = recyclerView.getPaddingStart();
            } else {
                paddingStart = 0;
            }
            cVar2.f4597e = paddingStart;
            RecyclerView recyclerView2 = pivotLayoutManager.f3779b;
            if (recyclerView2 != null) {
                WeakHashMap<View, p0> weakHashMap2 = i0.f33904a;
                paddingEnd = recyclerView2.getPaddingEnd();
            }
            cVar2.f4598f = paddingEnd;
        }
        dVar.f21690r = bVar.j;
    }

    public final void j(int i10, RecyclerView.v vVar, RecyclerView.z zVar, boolean z10) {
        gb.a aVar = this.j;
        if (z10) {
            aVar.f23461a = vVar;
        }
        int iAbs = Math.abs(i10);
        d dVar = this.f21707h;
        dVar.f21680g = z10;
        b bVar = this.f21701b;
        a aVar2 = this.f21705f;
        if (i10 < 0) {
            View viewD = bVar.d();
            if (viewD != null) {
                int iF = b.f(viewD);
                dVar.a();
                dVar.f21674a = 1;
                dVar.f21676c = dVar.f21675b != 1 ? 1 : 2;
                dVar.f21678e = iF;
                dVar.c();
                dVar.j = bVar.f21665c.e(viewD);
                aVar2.a(dVar);
                dVar.d((iAbs + dVar.f21681h) - Math.max(0, bVar.f21665c.k() - dVar.j));
            }
        } else {
            View viewC = bVar.c();
            if (viewC != null) {
                int iF2 = b.f(viewC);
                dVar.a();
                dVar.f21674a = 2;
                dVar.f21676c = dVar.f21675b;
                dVar.f21678e = iF2;
                dVar.c();
                dVar.j = bVar.f21665c.b(viewC);
                aVar2.a(dVar);
                dVar.d((iAbs + dVar.f21682i) - Math.max(0, dVar.j - bVar.f21665c.g()));
            }
        }
        int i11 = -i10;
        bVar.f21665c.o(i11);
        dVar.j += i11;
        g(i11);
        int iB = b(dVar, aVar, vVar, zVar);
        if (z10) {
            aVar.f23461a = null;
        }
        if (iB == 0) {
            this.f21702c.g();
        }
        dVar.f21680g = false;
        k();
    }

    public final void k() {
        d dVar = this.f21707h;
        boolean z10 = dVar.f21689q;
        b bVar = this.f21701b;
        if (z10) {
            PivotLayoutManager pivotLayoutManager = this.f21700a;
            if (pivotLayoutManager.w() != 0) {
                if (dVar.f21687o == za.a.f37393b) {
                    dVar.f21690r = true;
                    bVar.j = true;
                    bVar.f21671i = true;
                    return;
                }
                int iW = !dVar.f21679f ? 0 : pivotLayoutManager.w() - 1;
                View viewR = bVar.f21663a.r(0);
                if (viewR == null) {
                    dVar.f21690r = false;
                } else {
                    dVar.f21690r = pivotLayoutManager.v(iW) != viewR;
                }
                boolean z11 = dVar.f21690r;
                boolean z12 = dVar.f21689q;
                bVar.j = z11;
                bVar.f21671i = z12;
                return;
            }
        }
        dVar.f21690r = false;
        bVar.j = false;
        bVar.f21671i = false;
    }
}
