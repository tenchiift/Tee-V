package ib;

import android.graphics.Rect;
import android.view.View;
import androidx.appcompat.widget.z;
import androidx.recyclerview.widget.RecyclerView;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;

/* JADX INFO: loaded from: classes3.dex */
public final class a extends c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f24516a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f24517b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f24518c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f24519d;

    /* JADX INFO: renamed from: ib.a$a, reason: collision with other inner class name */
    public static final class C0249a {
        public static a a(int i10, int i11, int i12, int i13) {
            if ((i13 & 2) != 0) {
                i11 = i10;
            }
            if ((i13 & 4) != 0) {
                i12 = i10;
            }
            return new a(i10, i11, i12, i10);
        }
    }

    public a(int i10, int i11, int i12, int i13) {
        this.f24516a = i10;
        this.f24517b = i11;
        this.f24518c = i12;
        this.f24519d = i13;
    }

    public static a g(a aVar, int i10, int i11, int i12, int i13, int i14) {
        if ((i14 & 1) != 0) {
            i10 = aVar.f24516a;
        }
        if ((i14 & 2) != 0) {
            i11 = aVar.f24517b;
        }
        if ((i14 & 4) != 0) {
            i12 = aVar.f24518c;
        }
        if ((i14 & 8) != 0) {
            i13 = aVar.f24519d;
        }
        aVar.getClass();
        return new a(i10, i11, i12, i13);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        return this.f24516a == aVar.f24516a && this.f24517b == aVar.f24517b && this.f24518c == aVar.f24518c && this.f24519d == aVar.f24519d;
    }

    @Override // ib.c
    public final void f(Rect rect, View view, int i10, DpadRecyclerView dpadRecyclerView, RecyclerView.z zVar) {
        ab.a aVar = (ab.a) view.getLayoutParams();
        int i11 = aVar.f484g;
        if (i11 == -1) {
            return;
        }
        int spanCount = dpadRecyclerView.getSpanCount();
        boolean z10 = dpadRecyclerView.y0().f21140q.j;
        int iB = zVar.b();
        int i12 = aVar.f483f;
        int i13 = !z10 ? i11 : (spanCount - 1) - i11;
        boolean z11 = aVar.f485h == 0;
        boolean z12 = ((spanCount - i11) - i12) + i10 >= iB - 1;
        int orientation = dpadRecyclerView.getOrientation();
        int i14 = this.f24516a;
        int i15 = this.f24519d;
        int i16 = this.f24517b;
        int i17 = this.f24518c;
        if (orientation == 1) {
            int i18 = spanCount - i13;
            float f10 = i14;
            float f11 = spanCount;
            rect.left = (int) ((i18 / f11) * f10);
            rect.right = (int) (((i13 + i12) / f11) * f10);
            if (z11) {
                if (z10) {
                    rect.bottom = i16;
                    rect.top = i15;
                    return;
                } else {
                    rect.top = i16;
                    rect.bottom = i15;
                    return;
                }
            }
            if (z12) {
                if (z10) {
                    rect.top = i17;
                    return;
                } else {
                    rect.bottom = i17;
                    return;
                }
            }
            if (z10) {
                rect.top = i15;
                return;
            } else {
                rect.bottom = i15;
                return;
            }
        }
        int i19 = spanCount - i13;
        float f12 = i14;
        float f13 = spanCount;
        rect.top = (int) ((i19 / f13) * f12);
        rect.bottom = (int) (((i13 + i12) / f13) * f12);
        if (z11) {
            if (z10) {
                rect.right = i16;
                rect.left = i15;
                return;
            } else {
                rect.left = i16;
                rect.right = i15;
                return;
            }
        }
        if (z12) {
            if (z10) {
                rect.left = i17;
                return;
            } else {
                rect.right = i17;
                return;
            }
        }
        if (z10) {
            rect.left = i15;
        } else {
            rect.right = i15;
        }
    }

    public final int hashCode() {
        return (((((this.f24516a * 31) + this.f24517b) * 31) + this.f24518c) * 31) + this.f24519d;
    }

    public final String toString() {
        StringBuilder sbF = z.f("DpadGridSpacingDecoration(itemSpacing=", this.f24516a, ", minEdgeSpacing=", this.f24517b, ", maxEdgeSpacing=");
        sbF.append(this.f24518c);
        sbF.append(", perpendicularItemSpacing=");
        sbF.append(this.f24519d);
        sbF.append(")");
        return sbF.toString();
    }
}
