package k7;

import android.os.Looper;
import android.util.Log;
import android.util.SparseIntArray;
import com.google.android.gms.cast.MediaInfo;
import com.google.android.gms.cast.MediaStatus;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.api.internal.BasePendingResult;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f26318b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final d f26319c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ArrayList f26320d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final SparseIntArray f26321e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final z0 f26322f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ArrayList f26323g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayDeque f26324h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final com.google.android.gms.internal.cast.i0 f26325i;
    public final y0 j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public BasePendingResult f26326k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public BasePendingResult f26327l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final HashSet f26328m = new HashSet();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final o7.b f26317a = new o7.b("MediaQueue");

    public static abstract class a {
    }

    public b(d dVar) {
        this.f26319c = dVar;
        Math.max(20, 1);
        this.f26320d = new ArrayList();
        this.f26321e = new SparseIntArray();
        this.f26323g = new ArrayList();
        this.f26324h = new ArrayDeque(20);
        this.f26325i = new com.google.android.gms.internal.cast.i0(Looper.getMainLooper());
        this.j = new y0(this);
        a1 a1Var = new a1(this);
        t7.g.b("Must be called from the main thread.");
        dVar.f26339h.add(a1Var);
        this.f26322f = new z0(this);
        this.f26318b = d();
        c();
    }

    public static /* bridge */ /* synthetic */ void a(b bVar) {
        SparseIntArray sparseIntArray = bVar.f26321e;
        sparseIntArray.clear();
        for (int i10 = 0; i10 < bVar.f26320d.size(); i10++) {
            sparseIntArray.put(((Integer) bVar.f26320d.get(i10)).intValue(), i10);
        }
    }

    public final void b() {
        f();
        this.f26320d.clear();
        this.f26321e.clear();
        this.f26322f.evictAll();
        this.f26323g.clear();
        this.f26325i.removeCallbacks(this.j);
        this.f26324h.clear();
        BasePendingResult basePendingResult = this.f26327l;
        if (basePendingResult != null) {
            basePendingResult.a();
            this.f26327l = null;
        }
        BasePendingResult basePendingResult2 = this.f26326k;
        if (basePendingResult2 != null) {
            basePendingResult2.a();
            this.f26326k = null;
        }
        Iterator it = this.f26328m.iterator();
        while (it.hasNext()) {
            ((a) it.next()).getClass();
        }
        e();
    }

    public final void c() {
        BasePendingResult basePendingResult;
        BasePendingResult basePendingResultU;
        t7.g.b("Must be called from the main thread.");
        if (this.f26318b != 0 && (basePendingResult = this.f26327l) == null) {
            if (basePendingResult != null) {
                basePendingResult.a();
                this.f26327l = null;
            }
            BasePendingResult basePendingResult2 = this.f26326k;
            if (basePendingResult2 != null) {
                basePendingResult2.a();
                this.f26326k = null;
            }
            d dVar = this.f26319c;
            dVar.getClass();
            t7.g.b("Must be called from the main thread.");
            if (dVar.A()) {
                p pVar = new p(dVar);
                d.B(pVar);
                basePendingResultU = pVar;
            } else {
                basePendingResultU = d.u();
            }
            this.f26327l = basePendingResultU;
            basePendingResultU.g(new r7.i() { // from class: k7.w0
                @Override // r7.i
                public final void a(r7.h hVar) {
                    Status status = ((d.c) hVar).getStatus();
                    int i10 = status.f10663b;
                    b bVar = this.f26404a;
                    if (i10 != 0) {
                        o7.b bVar2 = bVar.f26317a;
                        Log.w(bVar2.f29671a, bVar2.d("Error fetching queue item ids, statusCode=" + i10 + ", statusMessage=" + status.f10664c, new Object[0]));
                    }
                    bVar.f26327l = null;
                    if (bVar.f26324h.isEmpty()) {
                        return;
                    }
                    com.google.android.gms.internal.cast.i0 i0Var = bVar.f26325i;
                    y0 y0Var = bVar.j;
                    i0Var.removeCallbacks(y0Var);
                    i0Var.postDelayed(y0Var, 500L);
                }
            });
        }
    }

    /* JADX WARN: Code duplicated, block: B:27:? A[RETURN, SYNTHETIC] */
    public final long d() {
        MediaStatus mediaStatusG = this.f26319c.g();
        if (mediaStatusG == null) {
            return 0L;
        }
        MediaInfo mediaInfo = mediaStatusG.f10463a;
        int i10 = mediaInfo == null ? -1 : mediaInfo.f10398b;
        int i11 = mediaStatusG.f10467e;
        int i12 = mediaStatusG.f10468f;
        int i13 = mediaStatusG.f10473l;
        if (i11 == 1) {
            if (i12 == 1) {
                if (i13 == 0) {
                    return 0L;
                }
            } else if (i12 != 2) {
                if (i12 != 3) {
                    return 0L;
                }
                if (i13 == 0) {
                    return 0L;
                }
            } else if (i10 != 2) {
                return 0L;
            }
        }
        return mediaStatusG.f10464b;
    }

    public final void e() {
        Iterator it = this.f26328m.iterator();
        while (it.hasNext()) {
            ((a) it.next()).getClass();
        }
    }

    public final void f() {
        Iterator it = this.f26328m.iterator();
        while (it.hasNext()) {
            ((a) it.next()).getClass();
        }
    }
}
