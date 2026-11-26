package bb;

import com.huawei.hms.framework.common.NetworkUtil;
import com.rubensousa.dpadrecyclerview.ParentAlignment;

/* JADX INFO: loaded from: classes3.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f4593a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f4594b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f4595c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f4596d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4597e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f4598f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f4599g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f4600h;

    public static boolean c(int i10) {
        return i10 == Integer.MIN_VALUE || i10 == Integer.MAX_VALUE;
    }

    public final int a(ParentAlignment parentAlignment) {
        int i10;
        if (!this.f4595c) {
            return (parentAlignment.f21124d ? (int) (this.f4596d * parentAlignment.f21123c) : 0) + parentAlignment.f21122b;
        }
        boolean z10 = parentAlignment.f21124d;
        int i11 = parentAlignment.f21122b;
        if (z10) {
            i10 = (int) ((1.0f - parentAlignment.f21123c) * this.f4596d);
        } else {
            i10 = this.f4596d;
        }
        return i10 - i11;
    }

    public final boolean b() {
        return (c(this.f4600h) || c(this.f4599g)) ? false : true;
    }

    public final boolean d(int i10, int i11, ParentAlignment parentAlignment) {
        ParentAlignment.b bVar;
        boolean z10;
        if (!c(this.f4599g) && (((bVar = parentAlignment.f21121a) == ParentAlignment.b.f21129d || ((!(z10 = this.f4595c) && bVar == ParentAlignment.b.f21128c) || (z10 && bVar == ParentAlignment.b.f21127b))) && bVar != ParentAlignment.b.f21126a)) {
            if (b()) {
                if (!parentAlignment.f21125e && (this.f4596d - this.f4598f) + i10 >= this.f4599g + i11) {
                    return true;
                }
            } else if (i10 > i11) {
                return true;
            }
        }
        return false;
    }

    public final boolean e(int i10, int i11, ParentAlignment parentAlignment) {
        ParentAlignment.b bVar;
        boolean z10;
        if (!c(this.f4600h) && (((bVar = parentAlignment.f21121a) == ParentAlignment.b.f21129d || ((!(z10 = this.f4595c) && bVar == ParentAlignment.b.f21127b) || (z10 && bVar == ParentAlignment.b.f21128c))) && bVar != ParentAlignment.b.f21126a)) {
            if (b()) {
                if (!parentAlignment.f21125e && i10 + this.f4597e <= this.f4600h + i11) {
                    return true;
                }
            } else if (i10 < i11) {
                return true;
            }
        }
        return false;
    }

    public final void f(int i10, int i11, int i12, int i13, ParentAlignment parentAlignment, ParentAlignment parentAlignment2) {
        int i14;
        boolean z10;
        boolean z11;
        this.f4600h = i10;
        this.f4599g = i11;
        int iA = a(parentAlignment);
        ParentAlignment.b bVar = parentAlignment.f21121a;
        int iA2 = a(parentAlignment2);
        ParentAlignment.b bVar2 = parentAlignment2.f21121a;
        int i15 = 0;
        if (c(this.f4600h)) {
            i14 = Integer.MIN_VALUE;
        } else if (e(i12, iA, parentAlignment)) {
            i14 = i10 - this.f4597e;
        } else {
            i14 = ((bVar == ParentAlignment.b.f21129d || ((!(z10 = this.f4595c) && bVar == ParentAlignment.b.f21127b) || (z10 && bVar == ParentAlignment.b.f21128c))) && !((parentAlignment.f21125e && b()) || bVar == ParentAlignment.b.f21126a)) ? 0 : i12 - iA;
        }
        this.f4593a = i14;
        if (c(this.f4599g)) {
            i15 = NetworkUtil.UNAVAILABLE;
        } else if (d(i13, iA2, parentAlignment2)) {
            i15 = i11 - (this.f4596d - this.f4598f);
        } else if ((bVar2 != ParentAlignment.b.f21129d && (((z11 = this.f4595c) || bVar2 != ParentAlignment.b.f21128c) && (!z11 || bVar2 != ParentAlignment.b.f21127b))) || ((parentAlignment2.f21125e && b()) || bVar2 == ParentAlignment.b.f21126a)) {
            i15 = i13 - iA2;
        }
        this.f4594b = i15;
    }
}
