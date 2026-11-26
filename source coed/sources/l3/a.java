package l3;

import android.graphics.drawable.Drawable;
import h3.e;
import h3.h;
import h3.p;
import z2.d;

/* JADX INFO: loaded from: classes.dex */
public final class a implements c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j3.a f27130a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h f27131b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f27132c;

    /* JADX INFO: renamed from: l3.a$a, reason: collision with other inner class name */
    public static final class C0267a implements c.a {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f27133b;

        public C0267a(int i10, int i11) {
            i10 = (i11 & 1) != 0 ? 100 : i10;
            this.f27133b = i10;
            if (i10 <= 0) {
                throw new IllegalArgumentException("durationMillis must be > 0.");
            }
        }

        @Override // l3.c.a
        public final c a(j3.a aVar, h hVar) {
            if ((hVar instanceof p) && ((p) hVar).f23808c != d.f37280a) {
                return new a(aVar, hVar, this.f27133b);
            }
            return new b(aVar, hVar);
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj instanceof C0267a) {
                return this.f27133b == ((C0267a) obj).f27133b;
            }
            return false;
        }

        public final int hashCode() {
            return (this.f27133b * 31) + 1237;
        }
    }

    public a(j3.a aVar, h hVar, int i10) {
        this.f27130a = aVar;
        this.f27131b = hVar;
        this.f27132c = i10;
        if (i10 <= 0) {
            throw new IllegalArgumentException("durationMillis must be > 0.");
        }
    }

    @Override // l3.c
    public final void a() {
        j3.a aVar = this.f27130a;
        Drawable drawableJ = aVar.j();
        h hVar = this.f27131b;
        boolean z10 = hVar instanceof p;
        b3.a aVar2 = new b3.a(drawableJ, hVar.a(), hVar.b().u, this.f27132c, (z10 && ((p) hVar).f23812g) ? false : true);
        if (z10) {
            aVar.d(aVar2);
        } else {
            if (!(hVar instanceof e)) {
                throw new cc.h();
            }
            aVar.h(aVar2);
        }
    }
}
