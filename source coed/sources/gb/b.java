package gb;

import android.view.View;
import androidx.appcompat.widget.x;
import androidx.recyclerview.widget.RecyclerView;
import com.huawei.hms.framework.common.NetworkUtil;
import db.d;
import java.util.List;
import v.h;
import v.i;

/* JADX INFO: loaded from: classes3.dex */
public final class b implements c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h<RecyclerView.d0> f23462a = new h(0);

    @Override // gb.c
    public final View a(d dVar) {
        RecyclerView.d0 d0VarC = c(dVar);
        if (d0VarC == null) {
            throw new IllegalStateException();
        }
        int i10 = dVar.f21678e;
        h<RecyclerView.d0> hVar = this.f23462a;
        int iA = w.a.a(hVar.f34885b, hVar.f34887d, i10);
        if (iA >= 0) {
            Object[] objArr = hVar.f34886c;
            Object obj = objArr[iA];
            Object obj2 = i.f34888a;
            if (obj != obj2) {
                objArr[iA] = obj2;
                hVar.f34884a = true;
            }
        }
        d(dVar);
        return d0VarC.itemView;
    }

    @Override // gb.c
    public final boolean b(d dVar, RecyclerView.z zVar) {
        RecyclerView.d0 d0VarC;
        h<RecyclerView.d0> hVar = this.f23462a;
        if (hVar.f() == 0 || (d0VarC = c(dVar)) == null) {
            return false;
        }
        int iA = w.a.a(hVar.f34885b, hVar.f34887d, d0VarC.getLayoutPosition());
        if (iA >= 0) {
            Object[] objArr = hVar.f34886c;
            Object obj = objArr[iA];
            Object obj2 = i.f34888a;
            if (obj != obj2) {
                objArr[iA] = obj2;
                hVar.f34884a = true;
            }
        }
        hVar.e(dVar.f21678e, d0VarC);
        return true;
    }

    public final RecyclerView.d0 c(d dVar) {
        int i10 = dVar.f21678e;
        h<RecyclerView.d0> hVar = this.f23462a;
        RecyclerView.d0 d0Var = (RecyclerView.d0) hVar.c(i10);
        if (d0Var != null) {
            return d0Var;
        }
        int iF = hVar.f();
        RecyclerView.d0 d0Var2 = null;
        int i11 = NetworkUtil.UNAVAILABLE;
        for (int i12 = 0; i12 < iF; i12++) {
            int iD = hVar.d(i12);
            RecyclerView.d0 d0Var3 = (RecyclerView.d0) hVar.g(i12);
            int iB = x.b(dVar.f21676c) * (iD - dVar.f21678e);
            if (iB >= 0 && iB < i11) {
                d0Var2 = d0Var3;
                i11 = iB;
            }
        }
        return d0Var2;
    }

    public final void d(d dVar) {
        RecyclerView.d0 d0VarC = c(dVar);
        if (d0VarC == null) {
            dVar.f21678e = -1;
        } else {
            dVar.f21678e = d0VarC.getLayoutPosition();
        }
    }

    public final void e(List<? extends RecyclerView.d0> list) {
        h<RecyclerView.d0> hVar = this.f23462a;
        int i10 = hVar.f34887d;
        Object[] objArr = hVar.f34886c;
        for (int i11 = 0; i11 < i10; i11++) {
            objArr[i11] = null;
        }
        hVar.f34887d = 0;
        hVar.f34884a = false;
        if (list != null) {
            for (RecyclerView.d0 d0Var : list) {
                if (!((RecyclerView.p) d0Var.itemView.getLayoutParams()).f3798a.isRemoved()) {
                    hVar.e(d0Var.getLayoutPosition(), d0Var);
                }
            }
        }
    }
}
