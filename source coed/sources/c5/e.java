package c5;

/* JADX INFO: loaded from: classes.dex */
public abstract class e implements g1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final q1.c f4963a = new q1.c();

    @Override // c5.g1
    public int F() {
        return h();
    }

    @Override // c5.g1
    public long J() {
        return getCurrentPosition();
    }

    @Override // c5.g1
    public long K() {
        return getCurrentPosition();
    }

    @Override // c5.g1
    public long M() {
        return getCurrentPosition();
    }

    @Override // c5.g1
    public final void N() {
        long currentPosition = getCurrentPosition() + I();
        long duration = getDuration();
        if (duration != -9223372036854775807L) {
            currentPosition = Math.min(currentPosition, duration);
        }
        s(Math.max(currentPosition, 0L));
    }

    @Override // c5.g1
    public final void O() {
        long currentPosition = getCurrentPosition() + (-Q());
        long duration = getDuration();
        if (duration != -9223372036854775807L) {
            currentPosition = Math.min(currentPosition, duration);
        }
        s(Math.max(currentPosition, 0L));
    }

    /* JADX WARN: Code duplicated, block: B:47:0x00b5  */
    /* JADX WARN: Code duplicated, block: B:83:0x0131  */
    public final g1.a R(g1.a aVar) {
        int iK;
        boolean z10;
        int iE;
        boolean z11;
        int iE2;
        int iK2;
        g1.a.C0051a c0051a = new g1.a.C0051a();
        d7.i iVar = aVar.f4999a;
        d7.i.a aVar2 = c0051a.f5000a;
        aVar2.getClass();
        boolean z12 = false;
        for (int i10 = 0; i10 < iVar.f21505a.size(); i10++) {
            aVar2.a(iVar.a(i10));
        }
        c0051a.a(3, !a());
        c0051a.a(4, f() && !a());
        q1 q1VarT = t();
        if (q1VarT.p()) {
            iK = -1;
        } else {
            int iH = h();
            int iW = w();
            if (iW == 1) {
                iW = 0;
            }
            iK = q1VarT.k(iH, iW, L());
        }
        c0051a.a(5, (iK != -1) && !a());
        if (t().p()) {
            z10 = false;
        } else {
            q1 q1VarT2 = t();
            if (q1VarT2.p()) {
                iK2 = -1;
            } else {
                int iH2 = h();
                int iW2 = w();
                if (iW2 == 1) {
                    iW2 = 0;
                }
                iK2 = q1VarT2.k(iH2, iW2, L());
            }
            if (((iK2 != -1) || !S() || f()) && !a()) {
                z10 = true;
            } else {
                z10 = false;
            }
        }
        c0051a.a(6, z10);
        q1 q1VarT3 = t();
        if (q1VarT3.p()) {
            iE = -1;
        } else {
            int iH3 = h();
            int iW3 = w();
            if (iW3 == 1) {
                iW3 = 0;
            }
            iE = q1VarT3.e(iH3, iW3, L());
        }
        c0051a.a(7, (iE != -1) && !a());
        if (t().p()) {
            z11 = false;
        } else {
            q1 q1VarT4 = t();
            if (q1VarT4.p()) {
                iE2 = -1;
            } else {
                int iH4 = h();
                int iW4 = w();
                if (iW4 == 1) {
                    iW4 = 0;
                }
                iE2 = q1VarT4.e(iH4, iW4, L());
            }
            if (((iE2 != -1) || (S() && g())) && !a()) {
                z11 = true;
            } else {
                z11 = false;
            }
        }
        c0051a.a(8, z11);
        c0051a.a(9, !a());
        c0051a.a(10, f() && !a());
        if (f() && !a()) {
            z12 = true;
        }
        c0051a.a(11, z12);
        return new g1.a(aVar2.b());
    }

    public final boolean S() {
        q1 q1VarT = t();
        return !q1VarT.p() && q1VarT.m(h(), this.f4963a, 0L).a();
    }

    @Override // c5.g1
    public final t0 c() {
        q1 q1VarT = t();
        if (q1VarT.p()) {
            return null;
        }
        return q1VarT.m(h(), this.f4963a, 0L).f5225c;
    }

    @Override // c5.g1
    public final boolean f() {
        q1 q1VarT = t();
        return !q1VarT.p() && q1VarT.m(h(), this.f4963a, 0L).f5230h;
    }

    @Override // c5.g1
    public final boolean g() {
        q1 q1VarT = t();
        return !q1VarT.p() && q1VarT.m(h(), this.f4963a, 0L).f5231i;
    }

    @Override // c5.g1
    public final void i() {
        int iK;
        int iK2;
        int iK3;
        if (t().p() || a()) {
            return;
        }
        q1 q1VarT = t();
        if (q1VarT.p()) {
            iK = -1;
        } else {
            int iH = h();
            int iW = w();
            if (iW == 1) {
                iW = 0;
            }
            iK = q1VarT.k(iH, iW, L());
        }
        boolean z10 = iK != -1;
        if (S() && !f()) {
            if (z10) {
                q1 q1VarT2 = t();
                if (q1VarT2.p()) {
                    iK3 = -1;
                } else {
                    int iH2 = h();
                    int iW2 = w();
                    iK3 = q1VarT2.k(iH2, iW2 != 1 ? iW2 : 0, L());
                }
                if (iK3 != -1) {
                    z(iK3, -9223372036854775807L);
                    return;
                }
                return;
            }
            return;
        }
        if (z10) {
            long currentPosition = getCurrentPosition();
            E();
            if (currentPosition <= 3000) {
                q1 q1VarT3 = t();
                if (q1VarT3.p()) {
                    iK2 = -1;
                } else {
                    int iH3 = h();
                    int iW3 = w();
                    iK2 = q1VarT3.k(iH3, iW3 != 1 ? iW3 : 0, L());
                }
                if (iK2 != -1) {
                    z(iK2, -9223372036854775807L);
                    return;
                }
                return;
            }
        }
        s(0L);
    }

    @Override // c5.g1
    public final boolean isPlaying() {
        return k() == 3 && B() && q() == 0;
    }

    @Override // c5.g1
    public final boolean p(int i10) {
        return A().f4999a.f21505a.get(i10);
    }

    @Override // c5.g1
    public final void s(long j) {
        z(h(), j);
    }

    @Override // c5.g1
    public final void x() {
        int iE;
        int iE2;
        if (t().p() || a()) {
            return;
        }
        q1 q1VarT = t();
        if (q1VarT.p()) {
            iE = -1;
        } else {
            int iH = h();
            int iW = w();
            if (iW == 1) {
                iW = 0;
            }
            iE = q1VarT.e(iH, iW, L());
        }
        if (!(iE != -1)) {
            if (S() && g()) {
                z(h(), -9223372036854775807L);
                return;
            }
            return;
        }
        q1 q1VarT2 = t();
        if (q1VarT2.p()) {
            iE2 = -1;
        } else {
            int iH2 = h();
            int iW2 = w();
            iE2 = q1VarT2.e(iH2, iW2 != 1 ? iW2 : 0, L());
        }
        if (iE2 != -1) {
            z(iE2, -9223372036854775807L);
        }
    }
}
