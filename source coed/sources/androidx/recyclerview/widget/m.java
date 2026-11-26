package androidx.recyclerview.widget;

import android.os.Trace;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class m implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final ThreadLocal<m> f4028e = new ThreadLocal<>();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final a f4029f = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f4031b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f4032c;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList<RecyclerView> f4030a = new ArrayList<>();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList<c> f4033d = new ArrayList<>();

    public class a implements Comparator<c> {
        @Override // java.util.Comparator
        public final int compare(c cVar, c cVar2) {
            c cVar3 = cVar;
            c cVar4 = cVar2;
            RecyclerView recyclerView = cVar3.f4041d;
            if ((recyclerView == null) == (cVar4.f4041d == null)) {
                boolean z10 = cVar3.f4038a;
                if (z10 == cVar4.f4038a) {
                    int i10 = cVar4.f4039b - cVar3.f4039b;
                    if (i10 != 0) {
                        return i10;
                    }
                    int i11 = cVar3.f4040c - cVar4.f4040c;
                    if (i11 != 0) {
                        return i11;
                    }
                    return 0;
                }
                if (z10) {
                    return -1;
                }
            } else if (recyclerView != null) {
                return -1;
            }
            return 1;
        }
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f4034a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f4035b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int[] f4036c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f4037d;

        public final void a(int i10, int i11) {
            if (i10 < 0) {
                throw new IllegalArgumentException("Layout positions must be non-negative");
            }
            if (i11 < 0) {
                throw new IllegalArgumentException("Pixel distance must be non-negative");
            }
            int i12 = this.f4037d;
            int i13 = i12 * 2;
            int[] iArr = this.f4036c;
            if (iArr == null) {
                int[] iArr2 = new int[4];
                this.f4036c = iArr2;
                Arrays.fill(iArr2, -1);
            } else if (i13 >= iArr.length) {
                int[] iArr3 = new int[i12 * 4];
                this.f4036c = iArr3;
                System.arraycopy(iArr, 0, iArr3, 0, iArr.length);
            }
            int[] iArr4 = this.f4036c;
            iArr4[i13] = i10;
            iArr4[i13 + 1] = i11;
            this.f4037d++;
        }

        public final void b(RecyclerView recyclerView, boolean z10) {
            this.f4037d = 0;
            int[] iArr = this.f4036c;
            if (iArr != null) {
                Arrays.fill(iArr, -1);
            }
            RecyclerView.o oVar = recyclerView.f3731n;
            if (recyclerView.f3729m == null || oVar == null || !oVar.f3786i) {
                return;
            }
            if (z10) {
                if (!recyclerView.f3714e.g()) {
                    oVar.j(recyclerView.f3729m.getItemCount(), this);
                }
            } else if (!recyclerView.Q()) {
                oVar.i(this.f4034a, this.f4035b, recyclerView.f3723i0, this);
            }
            int i10 = this.f4037d;
            if (i10 > oVar.j) {
                oVar.j = i10;
                oVar.f3787k = z10;
                recyclerView.f3710c.n();
            }
        }
    }

    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f4038a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f4039b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f4040c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public RecyclerView f4041d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f4042e;
    }

    public static RecyclerView.d0 c(RecyclerView recyclerView, int i10, long j) {
        int iH = recyclerView.f3716f.h();
        for (int i11 = 0; i11 < iH; i11++) {
            RecyclerView.d0 d0VarO = RecyclerView.O(recyclerView.f3716f.g(i11));
            if (d0VarO.mPosition == i10 && !d0VarO.isInvalid()) {
                return null;
            }
        }
        RecyclerView.v vVar = recyclerView.f3710c;
        if (j == Long.MAX_VALUE) {
            try {
                if (p0.j.a()) {
                    Trace.beginSection("RV Prefetch forced - needed next frame");
                }
            } finally {
                recyclerView.W(false);
                Trace.endSection();
            }
        }
        recyclerView.V();
        RecyclerView.d0 d0VarL = vVar.l(i10, j);
        if (d0VarL != null) {
            if (!d0VarL.isBound() || d0VarL.isInvalid()) {
                vVar.a(d0VarL, false);
            } else {
                vVar.i(d0VarL.itemView);
            }
        }
        return d0VarL;
    }

    public final void a(RecyclerView recyclerView, int i10, int i11) {
        if (recyclerView.f3742t) {
            if (RecyclerView.E0 && !this.f4030a.contains(recyclerView)) {
                throw new IllegalStateException("attempting to post unregistered view!");
            }
            if (this.f4031b == 0) {
                this.f4031b = recyclerView.getNanoTime();
                recyclerView.post(this);
            }
        }
        b bVar = recyclerView.f3721h0;
        bVar.f4034a = i10;
        bVar.f4035b = i11;
    }

    /* JADX WARN: Code duplicated, block: B:46:0x00ce  */
    public final void b(long j) {
        c cVar;
        RecyclerView recyclerView;
        RecyclerView recyclerView2;
        c cVar2;
        ArrayList<RecyclerView> arrayList = this.f4030a;
        int size = arrayList.size();
        int i10 = 0;
        for (int i11 = 0; i11 < size; i11++) {
            RecyclerView recyclerView3 = arrayList.get(i11);
            int windowVisibility = recyclerView3.getWindowVisibility();
            b bVar = recyclerView3.f3721h0;
            if (windowVisibility == 0) {
                bVar.b(recyclerView3, false);
                i10 += bVar.f4037d;
            }
        }
        ArrayList<c> arrayList2 = this.f4033d;
        arrayList2.ensureCapacity(i10);
        int i12 = 0;
        for (int i13 = 0; i13 < size; i13++) {
            RecyclerView recyclerView4 = arrayList.get(i13);
            if (recyclerView4.getWindowVisibility() == 0) {
                b bVar2 = recyclerView4.f3721h0;
                int iAbs = Math.abs(bVar2.f4035b) + Math.abs(bVar2.f4034a);
                for (int i14 = 0; i14 < bVar2.f4037d * 2; i14 += 2) {
                    if (i12 >= arrayList2.size()) {
                        cVar2 = new c();
                        arrayList2.add(cVar2);
                    } else {
                        cVar2 = arrayList2.get(i12);
                    }
                    int[] iArr = bVar2.f4036c;
                    int i15 = iArr[i14 + 1];
                    cVar2.f4038a = i15 <= iAbs;
                    cVar2.f4039b = iAbs;
                    cVar2.f4040c = i15;
                    cVar2.f4041d = recyclerView4;
                    cVar2.f4042e = iArr[i14];
                    i12++;
                }
            }
        }
        Collections.sort(arrayList2, f4029f);
        for (int i16 = 0; i16 < arrayList2.size() && (recyclerView = (cVar = arrayList2.get(i16)).f4041d) != null; i16++) {
            RecyclerView.d0 d0VarC = c(recyclerView, cVar.f4042e, cVar.f4038a ? Long.MAX_VALUE : j);
            if (d0VarC != null && d0VarC.mNestedRecyclerView != null && d0VarC.isBound() && !d0VarC.isInvalid() && (recyclerView2 = d0VarC.mNestedRecyclerView.get()) != null) {
                if (recyclerView2.E && recyclerView2.f3716f.h() != 0) {
                    RecyclerView.v vVar = recyclerView2.f3710c;
                    RecyclerView.l lVar = recyclerView2.N;
                    if (lVar != null) {
                        lVar.e();
                    }
                    RecyclerView.o oVar = recyclerView2.f3731n;
                    if (oVar != null) {
                        oVar.v0(vVar);
                        recyclerView2.f3731n.w0(vVar);
                    }
                    vVar.f3809a.clear();
                    vVar.g();
                }
                b bVar3 = recyclerView2.f3721h0;
                bVar3.b(recyclerView2, true);
                if (bVar3.f4037d != 0) {
                    try {
                        Trace.beginSection(j == Long.MAX_VALUE ? "RV Nested Prefetch" : "RV Nested Prefetch forced - needed next frame");
                        RecyclerView.z zVar = recyclerView2.f3723i0;
                        RecyclerView.f fVar = recyclerView2.f3729m;
                        zVar.f3836d = 1;
                        zVar.f3837e = fVar.getItemCount();
                        zVar.f3839g = false;
                        zVar.f3840h = false;
                        zVar.f3841i = false;
                        for (int i17 = 0; i17 < bVar3.f4037d * 2; i17 += 2) {
                            c(recyclerView2, bVar3.f4036c[i17], j);
                        }
                        Trace.endSection();
                    } catch (Throwable th2) {
                        Trace.endSection();
                        throw th2;
                    }
                }
            }
            cVar.f4038a = false;
            cVar.f4039b = 0;
            cVar.f4040c = 0;
            cVar.f4041d = null;
            cVar.f4042e = 0;
        }
    }

    @Override // java.lang.Runnable
    public final void run() {
        ArrayList<RecyclerView> arrayList = this.f4030a;
        try {
            Trace.beginSection("RV Prefetch");
            if (!arrayList.isEmpty()) {
                int size = arrayList.size();
                long jMax = 0;
                for (int i10 = 0; i10 < size; i10++) {
                    RecyclerView recyclerView = arrayList.get(i10);
                    if (recyclerView.getWindowVisibility() == 0) {
                        jMax = Math.max(recyclerView.getDrawingTime(), jMax);
                    }
                }
                if (jMax != 0) {
                    b(TimeUnit.MILLISECONDS.toNanos(jMax) + this.f4032c);
                }
            }
        } finally {
            this.f4031b = 0L;
            Trace.endSection();
        }
    }
}
