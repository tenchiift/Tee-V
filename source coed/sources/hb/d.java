package hb;

import android.graphics.PointF;
import android.util.DisplayMetrics;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;

/* JADX INFO: loaded from: classes3.dex */
public final class d extends hb.a {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final RecyclerView f23964s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final int f23965t;
    public final bb.b u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final a f23966v;

    public interface a {
        void a(int i10);

        void b();

        void c(int i10, View view);
    }

    public d(RecyclerView recyclerView, int i10, int i11, db.b bVar, bb.b bVar2, a aVar) {
        super(recyclerView, bVar);
        this.f23964s = recyclerView;
        this.f23965t = i11;
        this.u = bVar2;
        this.f23966v = aVar;
        this.f3818a = i10;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.y
    public final PointF a(int i10) {
        if (this.f3819b.f3731n.w() == 0) {
            return null;
        }
        View childAt = this.f23964s.getChildAt(0);
        if (childAt == null) {
            throw new IllegalArgumentException("Required value was null.");
        }
        db.b bVar = this.f23940q;
        bVar.getClass();
        int iF = db.b.f(childAt);
        float f10 = (!bVar.m() ? i10 < iF : i10 > iF) ? 1.0f : -1.0f;
        return bVar.f21664b.a() ? new PointF(f10, 0.0f) : new PointF(0.0f, f10);
    }

    @Override // androidx.recyclerview.widget.o, androidx.recyclerview.widget.RecyclerView.y
    public final void d() {
        super.d();
        boolean z10 = this.f23941r;
        a aVar = this.f23966v;
        if (!z10) {
            View viewR = this.f3819b.f3731n.r(this.f3818a);
            if (viewR != null) {
                aVar.c(this.f23965t, viewR);
            } else {
                int i10 = this.f3818a;
                if (i10 >= 0) {
                    aVar.a(i10);
                }
            }
        }
        aVar.b();
    }

    @Override // androidx.recyclerview.widget.o, androidx.recyclerview.widget.RecyclerView.y
    public final void e(View view, RecyclerView.y.a aVar) {
        int i10 = this.f23965t;
        bb.b bVar = this.u;
        int iA = bVar.a(view, bVar.e(i10, view));
        if (iA == 0) {
            return;
        }
        int i11 = 0;
        if (!this.f23940q.f21664b.a()) {
            i11 = iA;
            iA = 0;
        }
        aVar.b(iA, i11, k((int) Math.sqrt((i11 * i11) + (iA * iA))), this.j);
    }

    @Override // hb.a, androidx.recyclerview.widget.o
    public final float j(DisplayMetrics displayMetrics) {
        return super.j(displayMetrics) * this.f23940q.f21664b.u;
    }
}
