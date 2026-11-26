package ib;

import a0.g;
import android.graphics.Rect;
import android.view.View;
import androidx.appcompat.widget.z;
import androidx.recyclerview.widget.RecyclerView;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;

/* JADX INFO: loaded from: classes3.dex */
public final class b extends c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f24520a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f24521b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f24522c;

    public static final class a {
        public static b a(int i10, int i11, int i12, int i13) {
            if ((i13 & 2) != 0) {
                i11 = i10;
            }
            if ((i13 & 4) != 0) {
                i12 = i10;
            }
            return new b(i10, i11, i12);
        }
    }

    public b(int i10, int i11, int i12) {
        this.f24520a = i10;
        this.f24521b = i11;
        this.f24522c = i12;
    }

    public static b g(b bVar, int i10, int i11, int i12, int i13) {
        if ((i13 & 1) != 0) {
            i10 = bVar.f24520a;
        }
        if ((i13 & 2) != 0) {
            i11 = bVar.f24521b;
        }
        if ((i13 & 4) != 0) {
            i12 = bVar.f24522c;
        }
        bVar.getClass();
        bVar.getClass();
        return new b(i10, i11, i12);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        return this.f24520a == bVar.f24520a && this.f24521b == bVar.f24521b && this.f24522c == bVar.f24522c;
    }

    @Override // ib.c
    public final void f(Rect rect, View view, int i10, DpadRecyclerView dpadRecyclerView, RecyclerView.z zVar) {
        int iB = zVar.b();
        boolean z10 = dpadRecyclerView.y0().f21140q.j;
        boolean z11 = i10 == 0 && dpadRecyclerView.getLoopDirection() == za.a.f37392a;
        boolean z12 = i10 == iB - 1 && dpadRecyclerView.getLoopDirection() == za.a.f37392a;
        int orientation = dpadRecyclerView.getOrientation();
        int i11 = this.f24520a;
        int i12 = this.f24521b;
        int i13 = this.f24522c;
        if (orientation == 1) {
            rect.left = 0;
            rect.right = 0;
            if (z11) {
                if (z10) {
                    rect.bottom = i12;
                    rect.top = i11;
                    return;
                } else {
                    rect.top = i12;
                    rect.bottom = i11;
                    return;
                }
            }
            if (z12) {
                if (z10) {
                    rect.top = i13;
                    return;
                } else {
                    rect.bottom = i13;
                    return;
                }
            }
            if (z10) {
                rect.top = i11;
                return;
            } else {
                rect.bottom = i11;
                return;
            }
        }
        rect.top = 0;
        rect.bottom = 0;
        if (z11) {
            if (z10) {
                rect.right = i12;
                rect.left = i11;
                return;
            } else {
                rect.left = i12;
                rect.right = i11;
                return;
            }
        }
        if (z12) {
            if (z10) {
                rect.left = i13;
                return;
            } else {
                rect.right = i13;
                return;
            }
        }
        if (z10) {
            rect.left = i11;
        } else {
            rect.right = i11;
        }
    }

    public final int hashCode() {
        return ((((this.f24520a * 31) + this.f24521b) * 31) + this.f24522c) * 31;
    }

    public final String toString() {
        return g.c(z.f("DpadLinearSpacingDecoration(itemSpacing=", this.f24520a, ", minEdgeSpacing=", this.f24521b, ", maxEdgeSpacing="), this.f24522c, ", perpendicularEdgeSpacing=0)");
    }
}
