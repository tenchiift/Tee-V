package ab;

import android.view.View;
import android.view.ViewParent;
import androidx.recyclerview.widget.RecyclerView;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager;
import java.util.ArrayList;
import za.i;
import za.o;
import za.p;

/* JADX INFO: loaded from: classes3.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PivotLayoutManager f515a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final db.b f516b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f517c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f519e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f520f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public DpadRecyclerView f521g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f522h;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public RecyclerView.d0 f525l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public View f526m;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f518d = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ArrayList<p> f523i = new ArrayList<>();
    public final ArrayList<o> j = new ArrayList<>();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final d f524k = new d(this, 0);

    public e(PivotLayoutManager pivotLayoutManager, db.b bVar) {
        this.f515a = pivotLayoutManager;
        this.f516b = bVar;
    }

    public static RecyclerView c(View view) {
        for (ViewParent parent = view.getParent(); parent != null; parent = parent.getParent()) {
            if (parent instanceof RecyclerView) {
                return (RecyclerView) parent;
            }
        }
        return null;
    }

    public final void a() {
        db.b bVar = this.f516b;
        PivotLayoutManager pivotLayoutManager = bVar.f21663a;
        DpadRecyclerView dpadRecyclerView = this.f521g;
        if (dpadRecyclerView == null) {
            return;
        }
        int i10 = this.f518d;
        View viewR = i10 == -1 ? null : pivotLayoutManager.r(i10);
        RecyclerView.d0 d0VarN = viewR != null ? dpadRecyclerView.N(viewR) : null;
        Object obj = this.f525l;
        ArrayList<p> arrayList = this.f523i;
        if (d0VarN != obj) {
            if (obj != null) {
                if (obj instanceof i) {
                    ((i) obj).c();
                }
                for (int size = arrayList.size() - 1; -1 < size; size--) {
                    arrayList.get(size).getClass();
                }
            }
            if (d0VarN instanceof i) {
                ((i) d0VarN).a();
            }
        }
        this.f525l = d0VarN;
        if (d0VarN != null) {
            for (int size2 = arrayList.size() - 1; -1 < size2; size2--) {
                arrayList.get(size2).a(d0VarN, this.f518d);
            }
        } else {
            for (int size3 = arrayList.size() - 1; -1 < size3; size3--) {
                arrayList.get(size3).a(null, -1);
            }
        }
        if (bVar.f21669g || dpadRecyclerView.isLayoutRequested()) {
            return;
        }
        int iW = pivotLayoutManager.w();
        for (int i11 = 0; i11 < iW; i11++) {
            View viewV = pivotLayoutManager.v(i11);
            if (viewV != null && viewV.isLayoutRequested()) {
                dpadRecyclerView.postOnAnimation(this.f524k);
                return;
            }
        }
    }

    public final void b() {
        DpadRecyclerView dpadRecyclerView = this.f521g;
        if (dpadRecyclerView == null) {
            return;
        }
        int i10 = this.f518d;
        View viewR = i10 == -1 ? null : this.f516b.f21663a.r(i10);
        RecyclerView.d0 d0VarN = viewR != null ? dpadRecyclerView.N(viewR) : null;
        if (d0VarN instanceof i) {
            ((i) d0VarN).d();
        }
        ArrayList<p> arrayList = this.f523i;
        if (d0VarN != null) {
            for (int size = arrayList.size() - 1; -1 < size; size--) {
                arrayList.get(size).getClass();
            }
            return;
        }
        for (int size2 = arrayList.size() - 1; -1 < size2; size2--) {
            arrayList.get(size2).getClass();
        }
    }

    public final void d(View view) {
        DpadRecyclerView dpadRecyclerView;
        PivotLayoutManager pivotLayoutManager;
        View viewFindFocus;
        view.requestFocus();
        if (this.f517c || (dpadRecyclerView = this.f521g) == null || c(view) != dpadRecyclerView) {
            return;
        }
        if (!view.hasFocus() || view.isFocused() || (viewFindFocus = view.findFocus()) == null || c(viewFindFocus) == dpadRecyclerView) {
            View viewE = dpadRecyclerView.E(view);
            if ((viewE == null ? null : dpadRecyclerView.N(viewE)) == null) {
                return;
            }
            ArrayList<o> arrayList = this.j;
            int size = arrayList.size();
            while (true) {
                size--;
                if (-1 >= size) {
                    break;
                } else {
                    arrayList.get(size).a();
                }
            }
            RecyclerView recyclerViewC = c(dpadRecyclerView);
            if (!(recyclerViewC instanceof DpadRecyclerView) || (pivotLayoutManager = ((DpadRecyclerView) recyclerViewC).T0) == null) {
                return;
            }
            pivotLayoutManager.f21142s.e(view);
        }
    }

    public final void e(View view) {
        RecyclerView.d0 d0VarJ;
        this.f526m = null;
        DpadRecyclerView dpadRecyclerView = this.f521g;
        if (dpadRecyclerView == null || (d0VarJ = dpadRecyclerView.J(this.f518d, false)) == null) {
            return;
        }
        for (ViewParent parent = view.getParent(); parent != null; parent = parent.getParent()) {
            if (parent == d0VarJ.itemView) {
                ArrayList<o> arrayList = this.j;
                int size = arrayList.size();
                while (true) {
                    size--;
                    if (-1 >= size) {
                        return;
                    } else {
                        arrayList.get(size).a();
                    }
                }
            }
        }
        this.f526m = view;
    }

    public final boolean f(int i10, int i11) {
        int i12 = this.f518d;
        int i13 = this.f519e;
        int iG = this.f515a.G();
        int iMax = iG == 0 ? -1 : Math.max(0, Math.min(iG - 1, i10));
        this.f518d = iMax;
        this.f519e = i11;
        return (iMax == i12 && i11 == i13) ? false : true;
    }
}
