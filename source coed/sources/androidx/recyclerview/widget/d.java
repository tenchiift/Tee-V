package androidx.recyclerview.widget;

import android.view.View;
import android.view.ViewGroup;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final v f3921a;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public View f3925e;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f3924d = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a f3922b = new a();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f3923c = new ArrayList();

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public long f3926a = 0;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public a f3927b;

        public final void a(int i10) {
            if (i10 < 64) {
                this.f3926a &= ~(1 << i10);
                return;
            }
            a aVar = this.f3927b;
            if (aVar != null) {
                aVar.a(i10 - 64);
            }
        }

        public final int b(int i10) {
            a aVar = this.f3927b;
            if (aVar == null) {
                return i10 >= 64 ? Long.bitCount(this.f3926a) : Long.bitCount(this.f3926a & ((1 << i10) - 1));
            }
            if (i10 < 64) {
                return Long.bitCount(this.f3926a & ((1 << i10) - 1));
            }
            return Long.bitCount(this.f3926a) + aVar.b(i10 - 64);
        }

        public final void c() {
            if (this.f3927b == null) {
                this.f3927b = new a();
            }
        }

        public final boolean d(int i10) {
            if (i10 < 64) {
                return (this.f3926a & (1 << i10)) != 0;
            }
            c();
            return this.f3927b.d(i10 - 64);
        }

        public final void e(int i10, boolean z10) {
            if (i10 >= 64) {
                c();
                this.f3927b.e(i10 - 64, z10);
                return;
            }
            long j = this.f3926a;
            boolean z11 = (Long.MIN_VALUE & j) != 0;
            long j10 = (1 << i10) - 1;
            this.f3926a = ((j & (~j10)) << 1) | (j & j10);
            if (z10) {
                h(i10);
            } else {
                a(i10);
            }
            if (z11 || this.f3927b != null) {
                c();
                this.f3927b.e(0, z11);
            }
        }

        public final boolean f(int i10) {
            if (i10 >= 64) {
                c();
                return this.f3927b.f(i10 - 64);
            }
            long j = 1 << i10;
            long j10 = this.f3926a;
            boolean z10 = (j10 & j) != 0;
            long j11 = j10 & (~j);
            this.f3926a = j11;
            long j12 = j - 1;
            this.f3926a = (j11 & j12) | Long.rotateRight((~j12) & j11, 1);
            a aVar = this.f3927b;
            if (aVar != null) {
                if (aVar.d(0)) {
                    h(63);
                }
                this.f3927b.f(0);
            }
            return z10;
        }

        public final void g() {
            this.f3926a = 0L;
            a aVar = this.f3927b;
            if (aVar != null) {
                aVar.g();
            }
        }

        public final void h(int i10) {
            if (i10 < 64) {
                this.f3926a |= 1 << i10;
            } else {
                c();
                this.f3927b.h(i10 - 64);
            }
        }

        public final String toString() {
            if (this.f3927b == null) {
                return Long.toBinaryString(this.f3926a);
            }
            return this.f3927b.toString() + "xx" + Long.toBinaryString(this.f3926a);
        }
    }

    public d(v vVar) {
        this.f3921a = vVar;
    }

    public final void a(View view, int i10, boolean z10) {
        RecyclerView recyclerView = this.f3921a.f4068a;
        int childCount = i10 < 0 ? recyclerView.getChildCount() : f(i10);
        this.f3922b.e(childCount, z10);
        if (z10) {
            i(view);
        }
        recyclerView.addView(view, childCount);
        RecyclerView.d0 d0VarO = RecyclerView.O(view);
        RecyclerView.f fVar = recyclerView.f3729m;
        if (fVar != null && d0VarO != null) {
            fVar.onViewAttachedToWindow(d0VarO);
        }
        ArrayList arrayList = recyclerView.D;
        if (arrayList != null) {
            for (int size = arrayList.size() - 1; size >= 0; size--) {
                ((RecyclerView.q) recyclerView.D.get(size)).b(view);
            }
        }
    }

    public final void b(View view, int i10, ViewGroup.LayoutParams layoutParams, boolean z10) {
        RecyclerView recyclerView = this.f3921a.f4068a;
        int childCount = i10 < 0 ? recyclerView.getChildCount() : f(i10);
        this.f3922b.e(childCount, z10);
        if (z10) {
            i(view);
        }
        RecyclerView.d0 d0VarO = RecyclerView.O(view);
        if (d0VarO != null) {
            if (!d0VarO.isTmpDetached() && !d0VarO.shouldIgnore()) {
                StringBuilder sb2 = new StringBuilder("Called attach on a child which is not detached: ");
                sb2.append(d0VarO);
                throw new IllegalArgumentException(androidx.appcompat.widget.y.d(recyclerView, sb2));
            }
            if (RecyclerView.F0) {
                d0VarO.toString();
            }
            d0VarO.clearTmpDetachFlag();
        } else if (RecyclerView.E0) {
            StringBuilder sb3 = new StringBuilder("No ViewHolder found for child: ");
            sb3.append(view);
            sb3.append(", index: ");
            sb3.append(childCount);
            throw new IllegalArgumentException(androidx.appcompat.widget.y.d(recyclerView, sb3));
        }
        recyclerView.attachViewToParent(view, childCount, layoutParams);
    }

    public final void c(int i10) {
        int iF = f(i10);
        this.f3922b.f(iF);
        RecyclerView recyclerView = this.f3921a.f4068a;
        View childAt = recyclerView.getChildAt(iF);
        if (childAt != null) {
            RecyclerView.d0 d0VarO = RecyclerView.O(childAt);
            if (d0VarO != null) {
                if (d0VarO.isTmpDetached() && !d0VarO.shouldIgnore()) {
                    StringBuilder sb2 = new StringBuilder("called detach on an already detached child ");
                    sb2.append(d0VarO);
                    throw new IllegalArgumentException(androidx.appcompat.widget.y.d(recyclerView, sb2));
                }
                if (RecyclerView.F0) {
                    d0VarO.toString();
                }
                d0VarO.addFlags(256);
            }
        } else if (RecyclerView.E0) {
            StringBuilder sb3 = new StringBuilder("No view at offset ");
            sb3.append(iF);
            throw new IllegalArgumentException(androidx.appcompat.widget.y.d(recyclerView, sb3));
        }
        recyclerView.detachViewFromParent(iF);
    }

    public final View d(int i10) {
        return this.f3921a.f4068a.getChildAt(f(i10));
    }

    public final int e() {
        return this.f3921a.f4068a.getChildCount() - this.f3923c.size();
    }

    public final int f(int i10) {
        if (i10 < 0) {
            return -1;
        }
        int childCount = this.f3921a.f4068a.getChildCount();
        int i11 = i10;
        while (i11 < childCount) {
            a aVar = this.f3922b;
            int iB = i10 - (i11 - aVar.b(i11));
            if (iB == 0) {
                while (aVar.d(i11)) {
                    i11++;
                }
                return i11;
            }
            i11 += iB;
        }
        return -1;
    }

    public final View g(int i10) {
        return this.f3921a.f4068a.getChildAt(i10);
    }

    public final int h() {
        return this.f3921a.f4068a.getChildCount();
    }

    public final void i(View view) {
        this.f3923c.add(view);
        RecyclerView.d0 d0VarO = RecyclerView.O(view);
        if (d0VarO != null) {
            d0VarO.onEnteredHiddenState(this.f3921a.f4068a);
        }
    }

    public final void j(int i10) {
        v vVar = this.f3921a;
        int i11 = this.f3924d;
        if (i11 == 1) {
            throw new IllegalStateException("Cannot call removeView(At) within removeView(At)");
        }
        if (i11 == 2) {
            throw new IllegalStateException("Cannot call removeView(At) within removeViewIfHidden");
        }
        try {
            int iF = f(i10);
            View childAt = vVar.f4068a.getChildAt(iF);
            if (childAt != null) {
                this.f3924d = 1;
                this.f3925e = childAt;
                if (this.f3922b.f(iF)) {
                    k(childAt);
                }
                vVar.a(iF);
            }
        } finally {
            this.f3924d = 0;
            this.f3925e = null;
        }
    }

    public final void k(View view) {
        RecyclerView.d0 d0VarO;
        if (!this.f3923c.remove(view) || (d0VarO = RecyclerView.O(view)) == null) {
            return;
        }
        d0VarO.onLeftHiddenState(this.f3921a.f4068a);
    }

    public final String toString() {
        return this.f3922b.toString() + ", hidden list:" + this.f3923c.size();
    }
}
