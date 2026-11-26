package androidx.recyclerview.widget;

import android.view.View;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f4069a;

    public w(RecyclerView recyclerView) {
        this.f4069a = recyclerView;
    }

    public final void a(a.C0037a c0037a) {
        int i10 = c0037a.f3894a;
        RecyclerView recyclerView = this.f4069a;
        if (i10 == 1) {
            recyclerView.f3731n.i0(c0037a.f3895b, c0037a.f3897d);
            return;
        }
        if (i10 == 2) {
            recyclerView.f3731n.l0(c0037a.f3895b, c0037a.f3897d);
        } else if (i10 == 4) {
            recyclerView.f3731n.m0(c0037a.f3895b, c0037a.f3897d);
        } else {
            if (i10 != 8) {
                return;
            }
            recyclerView.f3731n.k0(c0037a.f3895b, c0037a.f3897d);
        }
    }

    public final void b(int i10, int i11, Object obj) {
        int i12;
        int i13;
        RecyclerView recyclerView = this.f4069a;
        int iH = recyclerView.f3716f.h();
        int i14 = i11 + i10;
        for (int i15 = 0; i15 < iH; i15++) {
            View viewG = recyclerView.f3716f.g(i15);
            RecyclerView.d0 d0VarO = RecyclerView.O(viewG);
            if (d0VarO != null && !d0VarO.shouldIgnore() && (i13 = d0VarO.mPosition) >= i10 && i13 < i14) {
                d0VarO.addFlags(2);
                d0VarO.addChangePayload(obj);
                ((RecyclerView.p) viewG.getLayoutParams()).f3800c = true;
            }
        }
        RecyclerView.v vVar = recyclerView.f3710c;
        ArrayList<RecyclerView.d0> arrayList = vVar.f3811c;
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            RecyclerView.d0 d0Var = arrayList.get(size);
            if (d0Var != null && (i12 = d0Var.mPosition) >= i10 && i12 < i14) {
                d0Var.addFlags(2);
                vVar.h(size);
            }
        }
        recyclerView.f3730m0 = true;
    }

    public final void c(int i10, int i11) {
        RecyclerView recyclerView = this.f4069a;
        int iH = recyclerView.f3716f.h();
        for (int i12 = 0; i12 < iH; i12++) {
            RecyclerView.d0 d0VarO = RecyclerView.O(recyclerView.f3716f.g(i12));
            if (d0VarO != null && !d0VarO.shouldIgnore() && d0VarO.mPosition >= i10) {
                if (RecyclerView.F0) {
                    d0VarO.toString();
                }
                d0VarO.offsetPosition(i11, false);
                recyclerView.f3723i0.f3838f = true;
            }
        }
        ArrayList<RecyclerView.d0> arrayList = recyclerView.f3710c.f3811c;
        int size = arrayList.size();
        for (int i13 = 0; i13 < size; i13++) {
            RecyclerView.d0 d0Var = arrayList.get(i13);
            if (d0Var != null && d0Var.mPosition >= i10) {
                if (RecyclerView.F0) {
                    d0Var.toString();
                }
                d0Var.offsetPosition(i11, false);
            }
        }
        recyclerView.requestLayout();
        recyclerView.f3728l0 = true;
    }

    public final void d(int i10, int i11) {
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        RecyclerView recyclerView = this.f4069a;
        int iH = recyclerView.f3716f.h();
        int i19 = -1;
        if (i10 < i11) {
            i13 = i10;
            i12 = i11;
            i14 = -1;
        } else {
            i12 = i10;
            i13 = i11;
            i14 = 1;
        }
        for (int i20 = 0; i20 < iH; i20++) {
            RecyclerView.d0 d0VarO = RecyclerView.O(recyclerView.f3716f.g(i20));
            if (d0VarO != null && (i18 = d0VarO.mPosition) >= i13 && i18 <= i12) {
                if (RecyclerView.F0) {
                    d0VarO.toString();
                }
                if (d0VarO.mPosition == i10) {
                    d0VarO.offsetPosition(i11 - i10, false);
                } else {
                    d0VarO.offsetPosition(i14, false);
                }
                recyclerView.f3723i0.f3838f = true;
            }
        }
        ArrayList<RecyclerView.d0> arrayList = recyclerView.f3710c.f3811c;
        if (i10 < i11) {
            i16 = i10;
            i15 = i11;
        } else {
            i15 = i10;
            i16 = i11;
            i19 = 1;
        }
        int size = arrayList.size();
        for (int i21 = 0; i21 < size; i21++) {
            RecyclerView.d0 d0Var = arrayList.get(i21);
            if (d0Var != null && (i17 = d0Var.mPosition) >= i16 && i17 <= i15) {
                if (i17 == i10) {
                    d0Var.offsetPosition(i11 - i10, false);
                } else {
                    d0Var.offsetPosition(i19, false);
                }
                if (RecyclerView.F0) {
                    d0Var.toString();
                }
            }
        }
        recyclerView.requestLayout();
        recyclerView.f3728l0 = true;
    }
}
