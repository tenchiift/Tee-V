package l3;

import h3.e;
import h3.h;
import h3.p;

/* JADX INFO: loaded from: classes.dex */
public final class b implements c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j3.a f27134a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h f27135b;

    public static final class a implements c.a {
        @Override // l3.c.a
        public final c a(j3.a aVar, h hVar) {
            return new b(aVar, hVar);
        }

        public final boolean equals(Object obj) {
            return obj instanceof a;
        }

        public final int hashCode() {
            return a.class.hashCode();
        }
    }

    public b(j3.a aVar, h hVar) {
        this.f27134a = aVar;
        this.f27135b = hVar;
    }

    @Override // l3.c
    public final void a() {
        h hVar = this.f27135b;
        boolean z10 = hVar instanceof p;
        j3.a aVar = this.f27134a;
        if (z10) {
            aVar.d(((p) hVar).f23806a);
        } else {
            if (!(hVar instanceof e)) {
                throw new cc.h();
            }
            aVar.h(((e) hVar).f23736a);
        }
    }
}
