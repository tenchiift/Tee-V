package hb;

import android.graphics.PointF;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import cb.i;

/* JADX INFO: loaded from: classes3.dex */
public final class f extends hb.a {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final i f23974s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final ab.e f23975t;
    public final bb.b u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final a f23976v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final c f23977w;

    public interface a {
        void a(int i10);

        void b();

        void c(int i10);

        void d(View view);

        void e(View view);
    }

    public f(RecyclerView recyclerView, int i10, db.b bVar, i iVar, ab.e eVar, bb.b bVar2, a aVar) {
        super(recyclerView, bVar);
        this.f23974s = iVar;
        this.f23975t = eVar;
        this.u = bVar2;
        this.f23976v = aVar;
        this.f23977w = new c(i10, bVar);
        this.f3818a = -2;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.y
    public final PointF a(int i10) {
        int i11 = this.f23977w.f23963c;
        if (i11 == 0) {
            return null;
        }
        float f10 = i11 < 0 ? -1.0f : 1.0f;
        return this.f23940q.f21664b.a() ? new PointF(f10, 0.0f) : new PointF(0.0f, f10);
    }

    @Override // androidx.recyclerview.widget.o, androidx.recyclerview.widget.RecyclerView.y
    public final void d() {
        super.d();
        boolean z10 = this.f23941r;
        a aVar = this.f23976v;
        if (z10) {
            aVar.b();
            return;
        }
        this.f23977w.f23963c = 0;
        View viewR = this.f3819b.f3731n.r(this.f3818a);
        if (viewR != null) {
            aVar.e(viewR);
        } else {
            aVar.a(this.f3818a);
        }
        aVar.b();
    }

    @Override // androidx.recyclerview.widget.o, androidx.recyclerview.widget.RecyclerView.y
    public final void e(View view, RecyclerView.y.a aVar) {
        bb.b bVar = this.u;
        int i10 = 0;
        int iA = bVar.a(view, bVar.e(0, view));
        if (iA == 0) {
            return;
        }
        if (this.f23940q.f21664b.a()) {
            i10 = iA;
            iA = 0;
        }
        aVar.b(i10, iA, k((int) Math.sqrt((iA * iA) + (i10 * i10))), this.j);
    }

    public final void n(boolean z10) {
        c cVar = this.f23977w;
        int i10 = cVar.f23961a;
        if (z10 != cVar.f23962b.m()) {
            int i11 = cVar.f23963c;
            if (i11 < i10) {
                cVar.f23963c = i11 + 1;
                return;
            }
            return;
        }
        int i12 = cVar.f23963c;
        if (i12 > (-i10)) {
            cVar.f23963c = i12 - 1;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:9:0x0018, code lost:
    
        r6 = true;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final android.view.View o(int r11, cb.i r12, boolean r13) {
        /*
            r10 = this;
            hb.c r0 = r10.f23977w
            boolean r1 = r0.b()
            r2 = 0
            if (r1 != 0) goto La
            goto L2e
        La:
            db.b r1 = r10.f23940q
            boolean r8 = r1.m()
            r3 = 0
            r4 = 1
            if (r8 != 0) goto L1c
            int r5 = r0.f23963c
            if (r5 <= 0) goto L1a
        L18:
            r6 = 1
            goto L21
        L1a:
            r6 = 0
            goto L21
        L1c:
            int r5 = r0.f23963c
            if (r5 >= 0) goto L1a
            goto L18
        L21:
            if (r6 == r8) goto L28
            android.view.View r3 = r1.c()
            goto L2c
        L28:
            android.view.View r3 = r1.d()
        L2c:
            if (r3 != 0) goto L2f
        L2e:
            return r2
        L2f:
            ab.c r4 = r1.f21664b
            za.h r5 = r4.f510t
            int r7 = db.b.f(r3)
            r4 = r11
        L38:
            if (r4 == r7) goto L64
            boolean r3 = r0.b()
            if (r3 == 0) goto L64
            r3 = r12
            int r4 = r3.a(r4, r5, r6, r7, r8)
            r12 = -1
            if (r4 != r12) goto L49
            goto L65
        L49:
            com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager r12 = r1.f21663a
            android.view.View r12 = r12.r(r4)
            if (r12 == 0) goto L62
            boolean r9 = db.b.l(r12)
            if (r9 != 0) goto L58
            goto L62
        L58:
            r3.c(r4, r5)
            r0.a()
            r2 = r12
            if (r13 != 0) goto L62
            goto L65
        L62:
            r12 = r3
            goto L38
        L64:
            r3 = r12
        L65:
            if (r2 != 0) goto L6a
            r3.c(r11, r5)
        L6a:
            return r2
        */
        throw new UnsupportedOperationException("Method not decompiled: hb.f.o(int, cb.i, boolean):android.view.View");
    }
}
