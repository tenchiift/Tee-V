package d5;

import c5.q1;
import g6.q;
import java.util.Arrays;
import p9.e;

/* JADX INFO: loaded from: classes.dex */
public interface b {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f21441a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final q1 f21442b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f21443c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final q.a f21444d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final long f21445e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final q1 f21446f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final int f21447g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final q.a f21448h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final long f21449i;
        public final long j;

        public a(long j, q1 q1Var, int i10, q.a aVar, long j10, q1 q1Var2, int i11, q.a aVar2, long j11, long j12) {
            this.f21441a = j;
            this.f21442b = q1Var;
            this.f21443c = i10;
            this.f21444d = aVar;
            this.f21445e = j10;
            this.f21446f = q1Var2;
            this.f21447g = i11;
            this.f21448h = aVar2;
            this.f21449i = j11;
            this.j = j12;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && a.class == obj.getClass()) {
                a aVar = (a) obj;
                if (this.f21441a == aVar.f21441a && this.f21443c == aVar.f21443c && this.f21445e == aVar.f21445e && this.f21447g == aVar.f21447g && this.f21449i == aVar.f21449i && this.j == aVar.j && e.a(this.f21442b, aVar.f21442b) && e.a(this.f21444d, aVar.f21444d) && e.a(this.f21446f, aVar.f21446f) && e.a(this.f21448h, aVar.f21448h)) {
                    return true;
                }
            }
            return false;
        }

        public final int hashCode() {
            return Arrays.hashCode(new Object[]{Long.valueOf(this.f21441a), this.f21442b, Integer.valueOf(this.f21443c), this.f21444d, Long.valueOf(this.f21445e), this.f21446f, Integer.valueOf(this.f21447g), this.f21448h, Long.valueOf(this.f21449i), Long.valueOf(this.j)});
        }
    }

    void A();

    void B();

    void C();

    void D();

    void E();

    void F();

    @Deprecated
    void G();

    void H();

    void I();

    @Deprecated
    void J();

    void K();

    void L();

    @Deprecated
    void M();

    void N();

    @Deprecated
    void O();

    void P();

    void Q();

    void R();

    void S();

    void T();

    void U();

    void V();

    void W();

    void X();

    void Y();

    void Z();

    @Deprecated
    void a();

    void a0();

    @Deprecated
    void b0();

    void c();

    void c0();

    void d0();

    @Deprecated
    void e();

    void e0();

    @Deprecated
    void f();

    void f0();

    void g();

    void g0();

    void h();

    void h0();

    @Deprecated
    void i();

    void i0();

    @Deprecated
    void j();

    void j0();

    void k();

    void k0();

    void l();

    @Deprecated
    void l0();

    void m();

    @Deprecated
    void m0();

    void n();

    void n0();

    void o();

    void o0();

    @Deprecated
    void p();

    void p0();

    void q();

    @Deprecated
    void q0();

    void r();

    void r0();

    void s();

    @Deprecated
    void t();

    void u();

    void v();

    void w();

    @Deprecated
    void x();

    void y();

    void z();
}
