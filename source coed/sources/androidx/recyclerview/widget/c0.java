package androidx.recyclerview.widget;

/* JADX INFO: loaded from: classes.dex */
public final class c0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final v.g<RecyclerView.d0, a> f3915a = new v.g();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final v.d<RecyclerView.d0> f3916b = new v.d();

    public static class a {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final s0.d f3917d = new s0.d(20);

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f3918a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public RecyclerView.l.b f3919b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public RecyclerView.l.b f3920c;

        public static a a() {
            a aVar = (a) f3917d.a();
            return aVar == null ? new a() : aVar;
        }
    }

    public final void a(RecyclerView.d0 d0Var, RecyclerView.l.b bVar) {
        v.g<RecyclerView.d0, a> gVar = this.f3915a;
        a aVarA = (a) gVar.get(d0Var);
        if (aVarA == null) {
            aVarA = a.a();
            gVar.put(d0Var, aVarA);
        }
        aVarA.f3920c = bVar;
        aVarA.f3918a |= 8;
    }

    public final RecyclerView.l.b b(RecyclerView.d0 d0Var, int i10) {
        a aVar;
        RecyclerView.l.b bVar;
        v.g<RecyclerView.d0, a> gVar = this.f3915a;
        int iD = gVar.d(d0Var);
        if (iD >= 0 && (aVar = (a) gVar.i(iD)) != null) {
            int i11 = aVar.f3918a;
            if ((i11 & i10) != 0) {
                int i12 = i11 & (~i10);
                aVar.f3918a = i12;
                if (i10 == 4) {
                    bVar = aVar.f3919b;
                } else {
                    if (i10 != 8) {
                        throw new IllegalArgumentException("Must provide flag PRE or POST");
                    }
                    bVar = aVar.f3920c;
                }
                if ((i12 & 12) == 0) {
                    gVar.g(iD);
                    aVar.f3918a = 0;
                    aVar.f3919b = null;
                    aVar.f3920c = null;
                    a.f3917d.c(aVar);
                }
                return bVar;
            }
        }
        return null;
    }

    public final void c(RecyclerView.d0 d0Var) {
        a aVar = (a) this.f3915a.get(d0Var);
        if (aVar == null) {
            return;
        }
        aVar.f3918a &= -2;
    }

    public final void d(RecyclerView.d0 d0Var) {
        v.d<RecyclerView.d0> dVar = this.f3916b;
        for (int iH = dVar.h() - 1; iH >= 0; iH--) {
            if (d0Var == dVar.i(iH)) {
                Object[] objArr = dVar.f34872c;
                Object obj = objArr[iH];
                Object obj2 = v.e.f34874a;
                if (obj == obj2) {
                    break;
                }
                objArr[iH] = obj2;
                dVar.f34870a = true;
                break;
            }
        }
        a aVar = (a) this.f3915a.remove(d0Var);
        if (aVar != null) {
            aVar.f3918a = 0;
            aVar.f3919b = null;
            aVar.f3920c = null;
            a.f3917d.c(aVar);
        }
    }
}
