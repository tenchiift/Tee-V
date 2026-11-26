package hb;

import android.media.AudioManager;
import android.util.Log;
import android.view.View;
import androidx.mediarouter.media.x;
import androidx.recyclerview.widget.RecyclerView;
import cb.i;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.RandomAccess;
import kotlin.jvm.internal.d0;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes3.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PivotLayoutManager f23942a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final db.b f23943b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final bb.b f23944c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ab.c f23945d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ab.e f23946e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final i f23947f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f23948g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public AudioManager f23949h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public DpadRecyclerView f23950i;
    public d j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public f f23951k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final e f23952l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final a f23953m = new a();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final C0241b f23954n = new C0241b();

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final c f23955o = new c();

    public final class a extends RecyclerView.t {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f23956a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f23957b = -1;

        public a() {
        }

        @Override // androidx.recyclerview.widget.RecyclerView.t
        public final void a(int i10) {
            b bVar = b.this;
            ab.e eVar = bVar.f23946e;
            bVar.f23943b.f21667e = i10 != 0;
            boolean z10 = this.f23956a;
            boolean z11 = i10 != 0;
            this.f23956a = z11;
            if (z10 == z11) {
                return;
            }
            if (z11) {
                this.f23957b = eVar.f518d;
            } else if (this.f23957b != -1) {
                eVar.b();
                this.f23957b = -1;
            }
            if (this.f23956a) {
                return;
            }
            e eVar2 = bVar.f23952l;
            if (eVar2.b()) {
                eVar2.f23970d.clear();
            }
        }
    }

    /* JADX INFO: renamed from: hb.b$b, reason: collision with other inner class name */
    public final class C0241b implements f.a {
        public C0241b() {
        }

        @Override // hb.f.a
        public final void a(int i10) {
            b bVar = b.this;
            if (i10 >= 0) {
                bVar.c(i10, 0, true);
            } else {
                b.d(bVar, false);
            }
        }

        @Override // hb.f.a
        public final void b() {
            b.this.f23951k = null;
        }

        @Override // hb.f.a
        public final void c(int i10) {
            b.this.f23946e.f(i10, 0);
        }

        @Override // hb.f.a
        public final void d(View view) {
            b bVar = b.this;
            ab.e eVar = bVar.f23946e;
            if (bVar.f23942a.P()) {
                bVar.f23948g = true;
                eVar.d(view);
                bVar.f23948g = false;
            }
            bVar.a(view);
            eVar.a();
        }

        @Override // hb.f.a
        public final void e(View view) {
            b bVar = b.this;
            bVar.e(view, null, true, bVar.f23942a.P());
        }
    }

    public final class c implements d.a {
        public c() {
        }

        @Override // hb.d.a
        public final void a(int i10) {
            b bVar = b.this;
            ab.e eVar = bVar.f23946e;
            if (eVar.f(i10, 0)) {
                eVar.f520f = Integer.MIN_VALUE;
                eVar.f522h = true;
                bVar.f23942a.A0();
            }
        }

        @Override // hb.d.a
        public final void b() {
            b bVar = b.this;
            bVar.f23943b.f21668f = false;
            bVar.j = null;
        }

        @Override // hb.d.a
        public final void c(int i10, View view) {
            b bVar = b.this;
            ab.e eVar = bVar.f23946e;
            if (bVar.f23942a.P()) {
                bVar.f23948g = true;
                View viewE = bVar.f23944c.e(i10, view);
                if (viewE != null) {
                    eVar.d(viewE);
                } else {
                    eVar.d(view);
                }
                bVar.f23948g = false;
            }
            eVar.a();
        }
    }

    public b(PivotLayoutManager pivotLayoutManager, db.b bVar, bb.b bVar2, ab.c cVar, ab.e eVar, i iVar) {
        this.f23942a = pivotLayoutManager;
        this.f23943b = bVar;
        this.f23944c = bVar2;
        this.f23945d = cVar;
        this.f23946e = eVar;
        this.f23947f = iVar;
        this.f23952l = new e(cVar, bVar2, bVar);
    }

    /* JADX WARN: Code duplicated, block: B:4:0x0015  */
    public static void d(b bVar, boolean z10) {
        boolean zP = bVar.f23942a.P();
        PivotLayoutManager pivotLayoutManager = bVar.f23942a;
        int iG = pivotLayoutManager.G();
        ab.e eVar = bVar.f23946e;
        int i10 = eVar.f518d;
        int i11 = eVar.f519e;
        if (iG == 0) {
            i11 = 0;
            i10 = 0;
        } else if (i10 >= iG) {
            i10 = iG - 1;
            i11 = 0;
        } else if (i10 == -1) {
            i11 = 0;
            i10 = 0;
        }
        View viewR = pivotLayoutManager.r(i10);
        if (viewR == null) {
            return;
        }
        bVar.e(viewR, bVar.f23944c.e(i11, viewR), z10, zP);
    }

    public final boolean a(View view) {
        int size;
        RecyclerView.d0 d0VarE = this.f23943b.e(view);
        int i10 = 0;
        if (d0VarE != null) {
            View view2 = d0VarE.itemView;
            if (view == view2) {
                view = null;
            }
            int iA = this.f23944c.a(view2, view);
            e eVar = this.f23952l;
            LinkedList<e.a> linkedList = eVar.f23970d;
            if (!eVar.b() || iA == 0) {
                return true;
            }
            eVar.a(iA);
            if (linkedList.size() < eVar.f23967a.f507q) {
                if (linkedList instanceof RandomAccess) {
                    int size2 = linkedList.size() - 1;
                    if (size2 >= 0) {
                        int i11 = 0;
                        int i12 = 0;
                        while (true) {
                            e.a aVar = linkedList.get(i11);
                            e.a aVar2 = aVar;
                            if (!(aVar2.f23971a == view2 && l.a(aVar2.f23972b, view))) {
                                if (i12 != i11) {
                                    linkedList.set(i12, aVar);
                                }
                                i12++;
                            }
                            if (i11 == size2) {
                                break;
                            }
                            i11++;
                        }
                        i10 = i12;
                    }
                    if (i10 < linkedList.size() && i10 <= (size = linkedList.size() - 1)) {
                        while (true) {
                            linkedList.remove(size);
                            if (size == i10) {
                                break;
                            }
                            size--;
                        }
                    }
                } else {
                    if ((linkedList instanceof qc.a) && !(linkedList instanceof qc.b)) {
                        d0.d(linkedList, "kotlin.collections.MutableIterable");
                        throw null;
                    }
                    Iterator<T> it = linkedList.iterator();
                    while (it.hasNext()) {
                        e.a aVar3 = (e.a) it.next();
                        if (aVar3.f23971a == view2 && l.a(aVar3.f23972b, view)) {
                            it.remove();
                        }
                    }
                }
                linkedList.addLast(new e.a(view2, view, Integer.signum(iA)));
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:44:0x008f A[EDGE_INSN: B:44:0x008f->B:72:0x00d7 BREAK  A[LOOP:0: B:63:0x00bb->B:102:0x00bb]] */
    /* JADX WARN: Code restructure failed: missing block: B:49:0x009b, code lost:
    
        r7 = true;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final boolean b(boolean r12, boolean r13) {
        /*
            Method dump skipped, instruction units count: 279
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: hb.b.b(boolean, boolean):boolean");
    }

    public final void c(int i10, int i11, boolean z10) {
        DpadRecyclerView dpadRecyclerView;
        DpadRecyclerView dpadRecyclerView2;
        DpadRecyclerView dpadRecyclerView3;
        PivotLayoutManager pivotLayoutManager = this.f23942a;
        View viewR = pivotLayoutManager.r(i10);
        if (!pivotLayoutManager.T() && viewR != null && (dpadRecyclerView3 = this.f23950i) != null && !dpadRecyclerView3.isLayoutRequested() && db.b.b(viewR) == i10) {
            f(i10, i11, viewR, z10);
            return;
        }
        boolean z11 = this.f23945d.f509s;
        ab.e eVar = this.f23946e;
        if (!z11) {
            eVar.f(i10, i11);
            eVar.f520f = Integer.MIN_VALUE;
            return;
        }
        db.b bVar = this.f23943b;
        if (z10 && (dpadRecyclerView2 = this.f23950i) != null && !dpadRecyclerView2.isLayoutRequested()) {
            eVar.f(i10, i11);
            eVar.f520f = Integer.MIN_VALUE;
            if (!bVar.f21670h) {
                Log.w("DpadRecyclerView", "smooth scrolling is not supported when there are no views in the layout");
                return;
            }
            DpadRecyclerView dpadRecyclerView4 = this.f23950i;
            if (dpadRecyclerView4 != null) {
                pivotLayoutManager.N0(new d(dpadRecyclerView4, i10, i11, bVar, this.f23944c, this.f23955o));
                bVar.f21668f = true;
                return;
            }
            return;
        }
        if (pivotLayoutManager.T()) {
            bVar.f21668f = false;
            f fVar = this.f23951k;
            if (fVar != null) {
                fVar.m();
            }
            this.f23951k = null;
            d dVar = this.j;
            if (dVar != null) {
                dVar.m();
            }
            this.j = null;
            DpadRecyclerView dpadRecyclerView5 = this.f23950i;
            if (dpadRecyclerView5 != null) {
                dpadRecyclerView5.v0();
            }
        }
        if (viewR != null && (dpadRecyclerView = this.f23950i) != null && !dpadRecyclerView.isLayoutRequested() && db.b.b(viewR) == i10) {
            f(i10, i11, viewR, z10);
        } else if (eVar.f(i10, i11)) {
            eVar.f520f = Integer.MIN_VALUE;
            eVar.f522h = true;
            pivotLayoutManager.A0();
        }
    }

    public final void e(View view, View view2, boolean z10, boolean z11) {
        boolean z12;
        int i10;
        int i11;
        DpadRecyclerView dpadRecyclerView;
        int iB = view == null ? -1 : db.b.b(view);
        if (iB == -1) {
            return;
        }
        bb.b bVar = this.f23944c;
        int iD = bVar.d(view, view2);
        ab.e eVar = this.f23946e;
        boolean zF = eVar.f(iB, iD);
        ab.c cVar = this.f23945d;
        int i12 = 0;
        db.b bVar2 = this.f23943b;
        if (zF) {
            eVar.f520f = 0;
            z12 = true;
            if (bVar2.f21669g) {
                eVar.f522h = true;
                z12 = false;
            }
            if (cVar.f508r && (dpadRecyclerView = this.f23950i) != null) {
                dpadRecyclerView.invalidate();
            }
        } else {
            z12 = false;
        }
        if (view == null) {
            return;
        }
        if (view2 != null && z11) {
            eVar.d(view2);
        } else if (z11) {
            eVar.d(view);
        }
        if (cVar.f501k) {
            int iA = bVar.a(view, view2);
            if (iA != 0 && !bVar2.f21669g) {
                if (bVar2.f21664b.a()) {
                    i11 = iA;
                    i10 = 0;
                } else {
                    i10 = iA;
                    i11 = 0;
                }
                if (z10) {
                    DpadRecyclerView dpadRecyclerView2 = this.f23950i;
                    if (dpadRecyclerView2 != null) {
                        dpadRecyclerView2.o0(i11, i10, false);
                    }
                } else {
                    DpadRecyclerView dpadRecyclerView3 = this.f23950i;
                    if (dpadRecyclerView3 != null) {
                        dpadRecyclerView3.scrollBy(i11, i10);
                    }
                }
            }
            i12 = iA;
        }
        if (z12) {
            eVar.a();
            if (i12 == 0) {
                eVar.b();
            }
        }
    }

    public final void f(int i10, int i11, View view, boolean z10) {
        this.f23948g = true;
        View viewE = this.f23944c.e(i11, view);
        if (viewE == null && i11 != 0) {
            Log.w("DpadRecyclerView", x.c("Subposition ", i10, " doesn't exist for position ", i10, ",scroll instead started for subposition 0"));
        }
        e(view, viewE, z10, this.f23942a.P());
        this.f23948g = false;
    }
}
