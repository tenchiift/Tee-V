package a0;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class k extends h {

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public float f120r0 = -1.0f;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public int f121s0 = -1;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public int f122t0 = -1;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public e f123u0 = this.K;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public int f124v0 = 0;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public boolean f125w0;

    public k() {
        this.S.clear();
        this.S.add(this.f123u0);
        int length = this.R.length;
        for (int i10 = 0; i10 < length; i10++) {
            this.R[i10] = this.f123u0;
        }
    }

    @Override // a0.h
    public final boolean A() {
        return this.f125w0;
    }

    @Override // a0.h
    public final boolean B() {
        return this.f125w0;
    }

    @Override // a0.h
    public final void Q(y.d dVar, boolean z10) {
        if (this.V == null) {
            return;
        }
        e eVar = this.f123u0;
        dVar.getClass();
        int iN = y.d.n(eVar);
        if (this.f124v0 == 1) {
            this.f48a0 = iN;
            this.f50b0 = 0;
            L(this.V.k());
            O(0);
            return;
        }
        this.f48a0 = 0;
        this.f50b0 = iN;
        O(this.V.q());
        L(0);
    }

    public final void R(int i10) {
        this.f123u0.l(i10);
        this.f125w0 = true;
    }

    public final void S(int i10) {
        if (this.f124v0 == i10) {
            return;
        }
        this.f124v0 = i10;
        ArrayList<e> arrayList = this.S;
        arrayList.clear();
        if (this.f124v0 == 1) {
            this.f123u0 = this.J;
        } else {
            this.f123u0 = this.K;
        }
        arrayList.add(this.f123u0);
        e[] eVarArr = this.R;
        int length = eVarArr.length;
        for (int i11 = 0; i11 < length; i11++) {
            eVarArr[i11] = this.f123u0;
        }
    }

    @Override // a0.h
    public final void b(y.d dVar, boolean z10) {
        i iVar = (i) this.V;
        if (iVar == null) {
            return;
        }
        Object objI = iVar.i(e.a.f36a);
        Object objI2 = iVar.i(e.a.f38c);
        h hVar = this.V;
        h.a aVar = h.a.f88b;
        boolean z11 = hVar != null && hVar.U[0] == aVar;
        if (this.f124v0 == 0) {
            objI = iVar.i(e.a.f37b);
            objI2 = iVar.i(e.a.f39d);
            h hVar2 = this.V;
            z11 = hVar2 != null && hVar2.U[1] == aVar;
        }
        if (this.f125w0) {
            e eVar = this.f123u0;
            if (eVar.f29c) {
                y.f fVarK = dVar.k(eVar);
                dVar.d(fVarK, this.f123u0.d());
                if (this.f121s0 != -1) {
                    if (z11) {
                        dVar.f(dVar.k(objI2), fVarK, 0, 5);
                    }
                } else if (this.f122t0 != -1 && z11) {
                    y.f fVarK2 = dVar.k(objI2);
                    dVar.f(fVarK, dVar.k(objI), 0, 5);
                    dVar.f(fVarK2, fVarK, 0, 5);
                }
                this.f125w0 = false;
                return;
            }
        }
        if (this.f121s0 != -1) {
            y.f fVarK3 = dVar.k(this.f123u0);
            dVar.e(fVarK3, dVar.k(objI), this.f121s0, 8);
            if (z11) {
                dVar.f(dVar.k(objI2), fVarK3, 0, 5);
                return;
            }
            return;
        }
        if (this.f122t0 != -1) {
            y.f fVarK4 = dVar.k(this.f123u0);
            y.f fVarK5 = dVar.k(objI2);
            dVar.e(fVarK4, fVarK5, -this.f122t0, 8);
            if (z11) {
                dVar.f(fVarK4, dVar.k(objI), 0, 5);
                dVar.f(fVarK5, fVarK4, 0, 5);
                return;
            }
            return;
        }
        if (this.f120r0 != -1.0f) {
            y.f fVarK6 = dVar.k(this.f123u0);
            y.f fVarK7 = dVar.k(objI2);
            float f10 = this.f120r0;
            y.b bVarL = dVar.l();
            bVarL.f36937d.j(fVarK6, -1.0f);
            bVarL.f36937d.j(fVarK7, f10);
            dVar.c(bVarL);
        }
    }

    @Override // a0.h
    public final boolean c() {
        return true;
    }

    @Override // a0.h
    public final e i(e.a aVar) {
        int iOrdinal = aVar.ordinal();
        if (iOrdinal != 1) {
            if (iOrdinal != 2) {
                if (iOrdinal != 3) {
                    if (iOrdinal != 4) {
                        return null;
                    }
                }
            }
            if (this.f124v0 == 0) {
                return this.f123u0;
            }
            return null;
        }
        if (this.f124v0 == 1) {
            return this.f123u0;
        }
        return null;
    }
}
