package c5;

import android.os.Looper;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.source.TrackGroupArray;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public interface g1 {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final d7.i f4999a;

        /* JADX INFO: renamed from: c5.g1$a$a, reason: collision with other inner class name */
        public static final class C0051a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final d7.i.a f5000a = new d7.i.a();

            public final void a(int i10, boolean z10) {
                d7.i.a aVar = this.f5000a;
                if (z10) {
                    aVar.a(i10);
                } else {
                    aVar.getClass();
                }
            }
        }

        static {
            new d7.i.a().b();
        }

        public a(d7.i iVar) {
            this.f4999a = iVar;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj instanceof a) {
                return this.f4999a.equals(((a) obj).f4999a);
            }
            return false;
        }

        public final int hashCode() {
            return this.f4999a.hashCode();
        }
    }

    @Deprecated
    public interface b {
        void C(TrackGroupArray trackGroupArray, b7.g gVar);

        @Deprecated
        void E(int i10);

        void H(d1 d1Var);

        void J(boolean z10);

        void L(int i10, boolean z10);

        void P(int i10, e eVar, e eVar2);

        void R(t0 t0Var, int i10);

        @Deprecated
        void S(int i10, boolean z10);

        void V(d1 d1Var);

        void Z(boolean z10);

        @Deprecated
        void f();

        void g(int i10);

        @Deprecated
        void h(boolean z10);

        void i(g1 g1Var, c cVar);

        @Deprecated
        void j(List<Metadata> list);

        void k(u0 u0Var);

        void m(f1 f1Var);

        void n(int i10);

        void p(boolean z10);

        void t(int i10);

        void w(a aVar);

        void x(q1 q1Var, int i10);
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final d7.i f5001a;

        public c(d7.i iVar) {
            this.f5001a = iVar;
        }

        public final boolean a(int... iArr) {
            for (int i10 : iArr) {
                if (this.f5001a.f21505a.get(i10)) {
                    return true;
                }
            }
            return false;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj instanceof c) {
                return this.f5001a.equals(((c) obj).f5001a);
            }
            return false;
        }

        public final int hashCode() {
            return this.f5001a.hashCode();
        }
    }

    public interface d extends e7.j, e5.f, r6.j, y5.c, g5.b, b {
    }

    public static final class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Object f5002a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f5003b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Object f5004c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f5005d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final long f5006e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final long f5007f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final int f5008g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final int f5009h;

        public e(Object obj, int i10, Object obj2, int i11, long j, long j10, int i12, int i13) {
            this.f5002a = obj;
            this.f5003b = i10;
            this.f5004c = obj2;
            this.f5005d = i11;
            this.f5006e = j;
            this.f5007f = j10;
            this.f5008g = i12;
            this.f5009h = i13;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && e.class == obj.getClass()) {
                e eVar = (e) obj;
                if (this.f5003b == eVar.f5003b && this.f5005d == eVar.f5005d && this.f5006e == eVar.f5006e && this.f5007f == eVar.f5007f && this.f5008g == eVar.f5008g && this.f5009h == eVar.f5009h && p9.e.a(this.f5002a, eVar.f5002a) && p9.e.a(this.f5004c, eVar.f5004c)) {
                    return true;
                }
            }
            return false;
        }

        public final int hashCode() {
            int i10 = this.f5003b;
            return Arrays.hashCode(new Object[]{this.f5002a, Integer.valueOf(i10), this.f5004c, Integer.valueOf(this.f5005d), Integer.valueOf(i10), Long.valueOf(this.f5006e), Long.valueOf(this.f5007f), Integer.valueOf(this.f5008g), Integer.valueOf(this.f5009h)});
        }
    }

    a A();

    boolean B();

    void C(boolean z10);

    @Deprecated
    void D(boolean z10);

    void E();

    int F();

    e7.q G();

    int H();

    long I();

    long J();

    long K();

    boolean L();

    long M();

    void N();

    void O();

    u0 P();

    long Q();

    boolean a();

    long b();

    t0 c();

    void d(d dVar);

    boolean f();

    boolean g();

    long getCurrentPosition();

    long getDuration();

    f1 getPlaybackParameters();

    int h();

    void i();

    boolean isPlaying();

    void j();

    int k();

    d1 l();

    void m(boolean z10);

    void n(d dVar);

    int o();

    boolean p(int i10);

    int q();

    TrackGroupArray r();

    void s(long j);

    void setPlaybackParameters(f1 f1Var);

    q1 t();

    void u(int i10);

    Looper v();

    int w();

    void x();

    b7.g y();

    void z(int i10, long j);
}
