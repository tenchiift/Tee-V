package z2;

import ah.u3;

/* JADX INFO: loaded from: classes.dex */
public final class o implements f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final r f37313a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h3.l f37314b;

    public static final class a implements f.a {
        @Override // z2.f.a
        public final f a(c3.m mVar, h3.l lVar) {
            vd.g gVarH = mVar.f4742a.h();
            if (gVarH.M(0L, n.f37305b) || gVarH.M(0L, n.f37304a)) {
                return new o(mVar.f4742a, lVar);
            }
            return null;
        }

        public final boolean equals(Object obj) {
            return obj instanceof a;
        }

        public final int hashCode() {
            return a.class.hashCode();
        }
    }

    public o(r rVar, h3.l lVar) {
        this.f37313a = rVar;
        this.f37314b = lVar;
    }

    @Override // z2.f
    public final Object a(gc.d<? super e> dVar) {
        return h3.k.e(new u3(this, 15), (ic.c) dVar);
    }
}
