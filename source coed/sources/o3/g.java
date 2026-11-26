package o3;

import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Picture;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype;
import com.unity3d.services.ads.gmascar.utils.ScarConstants;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public e0 f29335a = null;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final o3.b.p f29336b = new o3.b.p();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f29337c = new HashMap();

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public float f29338a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public float f29339b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public float f29340c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public float f29341d;

        public a(float f10, float f11, float f12, float f13) {
            this.f29338a = f10;
            this.f29339b = f11;
            this.f29340c = f12;
            this.f29341d = f13;
        }

        public a(a aVar) {
            this.f29338a = aVar.f29338a;
            this.f29339b = aVar.f29339b;
            this.f29340c = aVar.f29340c;
            this.f29341d = aVar.f29341d;
        }

        public final float a() {
            return this.f29338a + this.f29340c;
        }

        public final float b() {
            return this.f29339b + this.f29341d;
        }

        public final String toString() {
            return "[" + this.f29338a + " " + this.f29339b + " " + this.f29340c + " " + this.f29341d + "]";
        }
    }

    public static class a0 extends k {

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public o f29342o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public o f29343p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public o f29344q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public o f29345r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public o f29346s;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public o f29347t;

        @Override // o3.g.m0
        public final String o() {
            return "rect";
        }
    }

    public interface a1 {
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public o f29348a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public o f29349b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public o f29350c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public o f29351d;
    }

    public static class b0 extends k0 implements i0 {
        @Override // o3.g.i0
        public final List<m0> a() {
            return Collections.EMPTY_LIST;
        }

        @Override // o3.g.i0
        public final void h(m0 m0Var) {
        }

        @Override // o3.g.m0
        public final String o() {
            return "solidColor";
        }
    }

    public static class b1 extends m0 implements w0 {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f29352c;

        @Override // o3.g.w0
        public final a1 d() {
            return null;
        }

        public final String toString() {
            return a0.a.c(new StringBuilder("TextChild: '"), this.f29352c, "'");
        }
    }

    public static class c extends k {

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public o f29353o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public o f29354p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public o f29355q;

        @Override // o3.g.m0
        public final String o() {
            return "circle";
        }
    }

    public static class c0 extends k0 implements i0 {

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public Float f29356h;

        @Override // o3.g.i0
        public final List<m0> a() {
            return Collections.EMPTY_LIST;
        }

        @Override // o3.g.i0
        public final void h(m0 m0Var) {
        }

        @Override // o3.g.m0
        public final String o() {
            return "stop";
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class c1 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final c1 f29357a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final c1 f29358b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final c1 f29359c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final c1 f29360d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final c1 f29361e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final /* synthetic */ c1[] f29362f;

        static {
            c1 c1Var = new c1("px", 0);
            f29357a = c1Var;
            c1 c1Var2 = new c1("em", 1);
            f29358b = c1Var2;
            c1 c1Var3 = new c1("ex", 2);
            f29359c = c1Var3;
            c1 c1Var4 = new c1(ScarConstants.IN_SIGNAL_KEY, 3);
            c1 c1Var5 = new c1("cm", 4);
            c1 c1Var6 = new c1("mm", 5);
            c1 c1Var7 = new c1("pt", 6);
            f29360d = c1Var7;
            c1 c1Var8 = new c1("pc", 7);
            c1 c1Var9 = new c1("percent", 8);
            f29361e = c1Var9;
            f29362f = new c1[]{c1Var, c1Var2, c1Var3, c1Var4, c1Var5, c1Var6, c1Var7, c1Var8, c1Var9};
        }

        public c1() {
            throw null;
        }

        public static c1 valueOf(String str) {
            return (c1) Enum.valueOf(c1.class, str);
        }

        public static c1[] values() {
            return (c1[]) f29362f.clone();
        }
    }

    public static class d extends l implements s {

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public Boolean f29363o;

        @Override // o3.g.l, o3.g.m0
        public final String o() {
            return "clipPath";
        }
    }

    public static class d0 implements Cloneable {
        public Boolean A;
        public Boolean B;
        public n0 C;
        public Float D;
        public String E;
        public a F;
        public String G;
        public n0 H;
        public Float I;
        public n0 J;
        public Float K;
        public i L;
        public e M;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public long f29364a = 0;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public n0 f29365b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public a f29366c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Float f29367d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public n0 f29368e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public Float f29369f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public o f29370g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public c f29371h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public d f29372i;
        public Float j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public o[] f29373k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public o f29374l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public Float f29375m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public e f29376n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public ArrayList f29377o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public o f29378p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public Integer f29379q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public b f29380r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public EnumC0291g f29381s;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public h f29382t;
        public f u;

        /* JADX INFO: renamed from: v, reason: collision with root package name */
        public Boolean f29383v;

        /* JADX INFO: renamed from: w, reason: collision with root package name */
        public b f29384w;

        /* JADX INFO: renamed from: x, reason: collision with root package name */
        public String f29385x;

        /* JADX INFO: renamed from: y, reason: collision with root package name */
        public String f29386y;

        /* JADX INFO: renamed from: z, reason: collision with root package name */
        public String f29387z;

        /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
        /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
        public static final class a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static final a f29388a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public static final a f29389b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public static final /* synthetic */ a[] f29390c;

            static {
                a aVar = new a("NonZero", 0);
                f29388a = aVar;
                a aVar2 = new a("EvenOdd", 1);
                f29389b = aVar2;
                f29390c = new a[]{aVar, aVar2};
            }

            public a() {
                throw null;
            }

            public static a valueOf(String str) {
                return (a) Enum.valueOf(a.class, str);
            }

            public static a[] values() {
                return (a[]) f29390c.clone();
            }
        }

        /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
        /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
        public static final class b {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static final b f29391a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public static final b f29392b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public static final b f29393c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public static final /* synthetic */ b[] f29394d;

            static {
                b bVar = new b("Normal", 0);
                f29391a = bVar;
                b bVar2 = new b("Italic", 1);
                f29392b = bVar2;
                b bVar3 = new b("Oblique", 2);
                f29393c = bVar3;
                f29394d = new b[]{bVar, bVar2, bVar3};
            }

            public b() {
                throw null;
            }

            public static b valueOf(String str) {
                return (b) Enum.valueOf(b.class, str);
            }

            public static b[] values() {
                return (b[]) f29394d.clone();
            }
        }

        /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
        /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
        public static final class c {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static final c f29395a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public static final c f29396b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public static final c f29397c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public static final /* synthetic */ c[] f29398d;

            static {
                c cVar = new c("Butt", 0);
                f29395a = cVar;
                c cVar2 = new c("Round", 1);
                f29396b = cVar2;
                c cVar3 = new c("Square", 2);
                f29397c = cVar3;
                f29398d = new c[]{cVar, cVar2, cVar3};
            }

            public c() {
                throw null;
            }

            public static c valueOf(String str) {
                return (c) Enum.valueOf(c.class, str);
            }

            public static c[] values() {
                return (c[]) f29398d.clone();
            }
        }

        /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
        /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
        public static final class d {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static final d f29399a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public static final d f29400b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public static final d f29401c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public static final /* synthetic */ d[] f29402d;

            static {
                d dVar = new d("Miter", 0);
                f29399a = dVar;
                d dVar2 = new d("Round", 1);
                f29400b = dVar2;
                d dVar3 = new d("Bevel", 2);
                f29401c = dVar3;
                f29402d = new d[]{dVar, dVar2, dVar3};
            }

            public d() {
                throw null;
            }

            public static d valueOf(String str) {
                return (d) Enum.valueOf(d.class, str);
            }

            public static d[] values() {
                return (d[]) f29402d.clone();
            }
        }

        /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
        /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
        public static final class e {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static final e f29403a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public static final e f29404b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public static final e f29405c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public static final /* synthetic */ e[] f29406d;

            static {
                e eVar = new e("auto", 0);
                f29403a = eVar;
                e eVar2 = new e("optimizeQuality", 1);
                f29404b = eVar2;
                e eVar3 = new e("optimizeSpeed", 2);
                f29405c = eVar3;
                f29406d = new e[]{eVar, eVar2, eVar3};
            }

            public e() {
                throw null;
            }

            public static e valueOf(String str) {
                return (e) Enum.valueOf(e.class, str);
            }

            public static e[] values() {
                return (e[]) f29406d.clone();
            }
        }

        /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
        /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
        public static final class f {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static final f f29407a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public static final f f29408b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public static final f f29409c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public static final /* synthetic */ f[] f29410d;

            static {
                f fVar = new f("Start", 0);
                f29407a = fVar;
                f fVar2 = new f("Middle", 1);
                f29408b = fVar2;
                f fVar3 = new f("End", 2);
                f29409c = fVar3;
                f29410d = new f[]{fVar, fVar2, fVar3};
            }

            public f() {
                throw null;
            }

            public static f valueOf(String str) {
                return (f) Enum.valueOf(f.class, str);
            }

            public static f[] values() {
                return (f[]) f29410d.clone();
            }
        }

        /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
        /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
        /* JADX INFO: renamed from: o3.g$d0$g, reason: collision with other inner class name */
        public static final class EnumC0291g {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static final EnumC0291g f29411a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public static final EnumC0291g f29412b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public static final EnumC0291g f29413c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public static final EnumC0291g f29414d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public static final EnumC0291g f29415e;

            /* JADX INFO: renamed from: f, reason: collision with root package name */
            public static final /* synthetic */ EnumC0291g[] f29416f;

            static {
                EnumC0291g enumC0291g = new EnumC0291g("None", 0);
                f29411a = enumC0291g;
                EnumC0291g enumC0291g2 = new EnumC0291g("Underline", 1);
                f29412b = enumC0291g2;
                EnumC0291g enumC0291g3 = new EnumC0291g("Overline", 2);
                f29413c = enumC0291g3;
                EnumC0291g enumC0291g4 = new EnumC0291g("LineThrough", 3);
                f29414d = enumC0291g4;
                EnumC0291g enumC0291g5 = new EnumC0291g("Blink", 4);
                f29415e = enumC0291g5;
                f29416f = new EnumC0291g[]{enumC0291g, enumC0291g2, enumC0291g3, enumC0291g4, enumC0291g5};
            }

            public EnumC0291g() {
                throw null;
            }

            public static EnumC0291g valueOf(String str) {
                return (EnumC0291g) Enum.valueOf(EnumC0291g.class, str);
            }

            public static EnumC0291g[] values() {
                return (EnumC0291g[]) f29416f.clone();
            }
        }

        /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
        /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
        public static final class h {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static final h f29417a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public static final h f29418b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public static final /* synthetic */ h[] f29419c;

            static {
                h hVar = new h("LTR", 0);
                f29417a = hVar;
                h hVar2 = new h("RTL", 1);
                f29418b = hVar2;
                f29419c = new h[]{hVar, hVar2};
            }

            public h() {
                throw null;
            }

            public static h valueOf(String str) {
                return (h) Enum.valueOf(h.class, str);
            }

            public static h[] values() {
                return (h[]) f29419c.clone();
            }
        }

        /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
        /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
        public static final class i {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static final i f29420a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public static final i f29421b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public static final /* synthetic */ i[] f29422c;

            static {
                i iVar = new i("None", 0);
                f29420a = iVar;
                i iVar2 = new i("NonScalingStroke", 1);
                f29421b = iVar2;
                f29422c = new i[]{iVar, iVar2};
            }

            public i() {
                throw null;
            }

            public static i valueOf(String str) {
                return (i) Enum.valueOf(i.class, str);
            }

            public static i[] values() {
                return (i[]) f29422c.clone();
            }
        }

        public static d0 a() {
            d0 d0Var = new d0();
            d0Var.f29364a = -1L;
            e eVar = e.f29428b;
            d0Var.f29365b = eVar;
            a aVar = a.f29388a;
            d0Var.f29366c = aVar;
            Float fValueOf = Float.valueOf(1.0f);
            d0Var.f29367d = fValueOf;
            d0Var.f29368e = null;
            d0Var.f29369f = fValueOf;
            d0Var.f29370g = new o(1.0f);
            d0Var.f29371h = c.f29395a;
            d0Var.f29372i = d.f29399a;
            d0Var.j = Float.valueOf(4.0f);
            d0Var.f29373k = null;
            d0Var.f29374l = new o(0.0f);
            d0Var.f29375m = fValueOf;
            d0Var.f29376n = eVar;
            d0Var.f29377o = null;
            d0Var.f29378p = new o(12.0f, c1.f29360d);
            d0Var.f29379q = 400;
            d0Var.f29380r = b.f29391a;
            d0Var.f29381s = EnumC0291g.f29411a;
            d0Var.f29382t = h.f29417a;
            d0Var.u = f.f29407a;
            Boolean bool = Boolean.TRUE;
            d0Var.f29383v = bool;
            d0Var.f29384w = null;
            d0Var.f29385x = null;
            d0Var.f29386y = null;
            d0Var.f29387z = null;
            d0Var.A = bool;
            d0Var.B = bool;
            d0Var.C = eVar;
            d0Var.D = fValueOf;
            d0Var.E = null;
            d0Var.F = aVar;
            d0Var.G = null;
            d0Var.H = null;
            d0Var.I = fValueOf;
            d0Var.J = null;
            d0Var.K = fValueOf;
            d0Var.L = i.f29420a;
            d0Var.M = e.f29403a;
            return d0Var;
        }

        public final Object clone() throws CloneNotSupportedException {
            d0 d0Var = (d0) super.clone();
            o[] oVarArr = this.f29373k;
            if (oVarArr != null) {
                d0Var.f29373k = (o[]) oVarArr.clone();
            }
            return d0Var;
        }
    }

    public static class d1 extends l {

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public String f29423o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public o f29424p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public o f29425q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public o f29426r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public o f29427s;

        @Override // o3.g.l, o3.g.m0
        public final String o() {
            return "use";
        }
    }

    public static class e extends n0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final e f29428b = new e(-16777216);

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final e f29429c = new e(0);

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f29430a;

        public e(int i10) {
            this.f29430a = i10;
        }

        public final String toString() {
            return String.format("#%08x", Integer.valueOf(this.f29430a));
        }
    }

    public static class e0 extends q0 {

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public o f29431p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public o f29432q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public o f29433r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public o f29434s;

        @Override // o3.g.m0
        public final String o() {
            return "svg";
        }
    }

    public static class e1 extends q0 implements s {
        @Override // o3.g.m0
        public final String o() {
            return "view";
        }
    }

    public static class f extends n0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final f f29435a = new f();
    }

    public interface f0 {
        Set<String> b();

        String c();

        void e(HashSet hashSet);

        Set<String> f();

        void g(HashSet hashSet);

        void i(HashSet hashSet);

        void j(String str);

        void k(HashSet hashSet);

        Set<String> m();

        Set<String> n();
    }

    /* JADX INFO: renamed from: o3.g$g, reason: collision with other inner class name */
    public static class C0292g extends l implements s {
        @Override // o3.g.l, o3.g.m0
        public final String o() {
            return "defs";
        }
    }

    public static abstract class g0 extends j0 implements i0, f0 {

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public List<m0> f29436i = new ArrayList();
        public HashSet j = null;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public String f29437k = null;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public HashSet f29438l = null;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public HashSet f29439m = null;

        @Override // o3.g.i0
        public final List<m0> a() {
            return this.f29436i;
        }

        @Override // o3.g.f0
        public final Set<String> b() {
            return null;
        }

        @Override // o3.g.f0
        public final String c() {
            return this.f29437k;
        }

        @Override // o3.g.f0
        public final void e(HashSet hashSet) {
            this.j = hashSet;
        }

        @Override // o3.g.f0
        public final Set<String> f() {
            return this.j;
        }

        @Override // o3.g.f0
        public final void g(HashSet hashSet) {
        }

        @Override // o3.g.i0
        public void h(m0 m0Var) throws o3.i {
            this.f29436i.add(m0Var);
        }

        @Override // o3.g.f0
        public final void i(HashSet hashSet) {
            this.f29439m = hashSet;
        }

        @Override // o3.g.f0
        public final void j(String str) {
            this.f29437k = str;
        }

        @Override // o3.g.f0
        public final void k(HashSet hashSet) {
            this.f29438l = hashSet;
        }

        @Override // o3.g.f0
        public final Set<String> m() {
            return this.f29438l;
        }

        @Override // o3.g.f0
        public final Set<String> n() {
            return this.f29439m;
        }
    }

    public static class h extends k {

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public o f29440o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public o f29441p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public o f29442q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public o f29443r;

        @Override // o3.g.m0
        public final String o() {
            return "ellipse";
        }
    }

    public static abstract class h0 extends j0 implements f0 {

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public HashSet f29444i;
        public String j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public HashSet f29445k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public HashSet f29446l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public HashSet f29447m;

        @Override // o3.g.f0
        public final Set<String> b() {
            return this.f29445k;
        }

        @Override // o3.g.f0
        public final String c() {
            return this.j;
        }

        @Override // o3.g.f0
        public final void e(HashSet hashSet) {
            this.f29444i = hashSet;
        }

        @Override // o3.g.f0
        public final Set<String> f() {
            return this.f29444i;
        }

        @Override // o3.g.f0
        public final void g(HashSet hashSet) {
            this.f29445k = hashSet;
        }

        @Override // o3.g.f0
        public final void i(HashSet hashSet) {
            this.f29447m = hashSet;
        }

        @Override // o3.g.f0
        public final void j(String str) {
            this.j = str;
        }

        @Override // o3.g.f0
        public final void k(HashSet hashSet) {
            this.f29446l = hashSet;
        }

        @Override // o3.g.f0
        public final Set<String> m() {
            return this.f29446l;
        }

        @Override // o3.g.f0
        public final Set<String> n() {
            return this.f29447m;
        }
    }

    public static abstract class i extends k0 implements i0 {

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public List<m0> f29448h = new ArrayList();

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public Boolean f29449i;
        public Matrix j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public j f29450k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public String f29451l;

        @Override // o3.g.i0
        public final List<m0> a() {
            return this.f29448h;
        }

        @Override // o3.g.i0
        public final void h(m0 m0Var) throws o3.i {
            if (m0Var instanceof c0) {
                this.f29448h.add(m0Var);
                return;
            }
            throw new o3.i("Gradient elements cannot contain " + m0Var + " elements.");
        }
    }

    public interface i0 {
        List<m0> a();

        void h(m0 m0Var) throws o3.i;
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class j {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final j f29452a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final j f29453b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final /* synthetic */ j[] f29454c;

        /* JADX INFO: Fake field, exist only in values array */
        j EF0;

        static {
            j jVar = new j("pad", 0);
            j jVar2 = new j("reflect", 1);
            f29452a = jVar2;
            j jVar3 = new j("repeat", 2);
            f29453b = jVar3;
            f29454c = new j[]{jVar, jVar2, jVar3};
        }

        public j() {
            throw null;
        }

        public static j valueOf(String str) {
            return (j) Enum.valueOf(j.class, str);
        }

        public static j[] values() {
            return (j[]) f29454c.clone();
        }
    }

    public static abstract class j0 extends k0 {

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public a f29455h = null;
    }

    public static abstract class k extends h0 implements m {

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public Matrix f29456n;

        public k() {
            this.f29444i = null;
            this.j = null;
            this.f29445k = null;
            this.f29446l = null;
            this.f29447m = null;
        }

        @Override // o3.g.m
        public final void l(Matrix matrix) {
            this.f29456n = matrix;
        }
    }

    public static abstract class k0 extends m0 {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f29457c = null;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Boolean f29458d = null;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public d0 f29459e = null;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public d0 f29460f = null;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public ArrayList f29461g = null;

        public final String toString() {
            return o();
        }
    }

    public static class l extends g0 implements m {

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public Matrix f29462n;

        @Override // o3.g.m
        public final void l(Matrix matrix) {
            this.f29462n = matrix;
        }

        @Override // o3.g.m0
        public String o() {
            return "group";
        }
    }

    public static class l0 extends i {

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public o f29463m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public o f29464n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public o f29465o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public o f29466p;

        @Override // o3.g.m0
        public final String o() {
            return "linearGradient";
        }
    }

    public interface m {
        void l(Matrix matrix);
    }

    public static class m0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public g f29467a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public i0 f29468b;

        public String o() {
            return "";
        }
    }

    public static class n extends o0 implements m {

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public String f29469o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public o f29470p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public o f29471q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public o f29472r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public o f29473s;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public Matrix f29474t;

        @Override // o3.g.m
        public final void l(Matrix matrix) {
            this.f29474t = matrix;
        }

        @Override // o3.g.m0
        public final String o() {
            return "image";
        }
    }

    public static abstract class n0 implements Cloneable {
    }

    public static class o implements Cloneable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final float f29475a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final c1 f29476b;

        public o(float f10) {
            this.f29475a = f10;
            this.f29476b = c1.f29357a;
        }

        public o(float f10, c1 c1Var) {
            this.f29475a = f10;
            this.f29476b = c1Var;
        }

        public final float a(o3.h hVar) {
            float fSqrt;
            if (this.f29476b != c1.f29361e) {
                return d(hVar);
            }
            o3.h.g gVar = hVar.f29526c;
            a aVar = gVar.f29561g;
            if (aVar == null) {
                aVar = gVar.f29560f;
            }
            float f10 = this.f29475a;
            if (aVar == null) {
                return f10;
            }
            float f11 = aVar.f29340c;
            float f12 = aVar.f29341d;
            if (f11 == f12) {
                fSqrt = f10 * f11;
            } else {
                fSqrt = f10 * ((float) (Math.sqrt((f12 * f12) + (f11 * f11)) / 1.414213562373095d));
            }
            return fSqrt / 100.0f;
        }

        public final float b(o3.h hVar, float f10) {
            return this.f29476b == c1.f29361e ? (this.f29475a * f10) / 100.0f : d(hVar);
        }

        public final float c() {
            float f10;
            float f11;
            int iOrdinal = this.f29476b.ordinal();
            float f12 = this.f29475a;
            if (iOrdinal == 0) {
                return f12;
            }
            if (iOrdinal == 3) {
                return f12 * 96.0f;
            }
            if (iOrdinal == 4) {
                f10 = f12 * 96.0f;
                f11 = 2.54f;
            } else if (iOrdinal == 5) {
                f10 = f12 * 96.0f;
                f11 = 25.4f;
            } else if (iOrdinal == 6) {
                f10 = f12 * 96.0f;
                f11 = 72.0f;
            } else {
                if (iOrdinal != 7) {
                    return f12;
                }
                f10 = f12 * 96.0f;
                f11 = 6.0f;
            }
            return f10 / f11;
        }

        public final float d(o3.h hVar) {
            float textSize;
            int iOrdinal = this.f29476b.ordinal();
            float f10 = this.f29475a;
            switch (iOrdinal) {
                case 1:
                    textSize = hVar.f29526c.f29558d.getTextSize();
                    break;
                case 2:
                    textSize = hVar.f29526c.f29558d.getTextSize() / 2.0f;
                    break;
                case 3:
                    hVar.getClass();
                    return f10 * 96.0f;
                case 4:
                    hVar.getClass();
                    return (f10 * 96.0f) / 2.54f;
                case 5:
                    hVar.getClass();
                    return (f10 * 96.0f) / 25.4f;
                case 6:
                    hVar.getClass();
                    return (f10 * 96.0f) / 72.0f;
                case 7:
                    hVar.getClass();
                    return (f10 * 96.0f) / 6.0f;
                case 8:
                    o3.h.g gVar = hVar.f29526c;
                    a aVar = gVar.f29561g;
                    if (aVar == null) {
                        aVar = gVar.f29560f;
                    }
                    if (aVar != null) {
                        return (f10 * aVar.f29340c) / 100.0f;
                    }
                default:
                    return f10;
            }
            return textSize * f10;
        }

        public final float e(o3.h hVar) {
            if (this.f29476b != c1.f29361e) {
                return d(hVar);
            }
            o3.h.g gVar = hVar.f29526c;
            a aVar = gVar.f29561g;
            if (aVar == null) {
                aVar = gVar.f29560f;
            }
            float f10 = this.f29475a;
            return aVar == null ? f10 : (f10 * aVar.f29341d) / 100.0f;
        }

        public final boolean f() {
            return this.f29475a < 0.0f;
        }

        public final boolean g() {
            return this.f29475a == 0.0f;
        }

        public final String toString() {
            return String.valueOf(this.f29475a) + this.f29476b;
        }
    }

    public static abstract class o0 extends g0 {

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public o3.e f29477n = null;
    }

    public static class p extends k {

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public o f29478o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public o f29479p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public o f29480q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public o f29481r;

        @Override // o3.g.m0
        public final String o() {
            return "line";
        }
    }

    public static class p0 extends i {

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public o f29482m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public o f29483n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public o f29484o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public o f29485p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public o f29486q;

        @Override // o3.g.m0
        public final String o() {
            return "radialGradient";
        }
    }

    public static class q extends q0 implements s {

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public boolean f29487p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public o f29488q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public o f29489r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public o f29490s;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public o f29491t;
        public Float u;

        @Override // o3.g.m0
        public final String o() {
            return "marker";
        }
    }

    public static abstract class q0 extends o0 {

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public a f29492o;
    }

    public static class r extends g0 implements s {

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public Boolean f29493n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public Boolean f29494o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public o f29495p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public o f29496q;

        @Override // o3.g.m0
        public final String o() {
            return "mask";
        }
    }

    public static class r0 extends l {
        @Override // o3.g.l, o3.g.m0
        public final String o() {
            return "switch";
        }
    }

    public interface s {
    }

    public static class s0 extends q0 implements s {
        @Override // o3.g.m0
        public final String o() {
            return "symbol";
        }
    }

    public static class t extends n0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f29497a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final n0 f29498b;

        public t(String str, n0 n0Var) {
            this.f29497a = str;
            this.f29498b = n0Var;
        }

        public final String toString() {
            return this.f29497a + " " + this.f29498b;
        }
    }

    public static class t0 extends x0 implements w0 {

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public String f29499n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public a1 f29500o;

        @Override // o3.g.w0
        public final a1 d() {
            return this.f29500o;
        }

        @Override // o3.g.m0
        public final String o() {
            return "tref";
        }
    }

    public static class u extends k {

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public v f29501o;

        @Override // o3.g.m0
        public final String o() {
            return "path";
        }
    }

    public static class u0 extends z0 implements w0 {

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public a1 f29502r;

        @Override // o3.g.w0
        public final a1 d() {
            return this.f29502r;
        }

        @Override // o3.g.m0
        public final String o() {
            return "tspan";
        }
    }

    public static class v implements w {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public byte[] f29503a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f29504b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public float[] f29505c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f29506d;

        @Override // o3.g.w
        public final void a(float f10, float f11, float f12, float f13) {
            f((byte) 3);
            g(4);
            float[] fArr = this.f29505c;
            int i10 = this.f29506d;
            int i11 = i10 + 1;
            this.f29506d = i11;
            fArr[i10] = f10;
            int i12 = i10 + 2;
            this.f29506d = i12;
            fArr[i11] = f11;
            int i13 = i10 + 3;
            this.f29506d = i13;
            fArr[i12] = f12;
            this.f29506d = i10 + 4;
            fArr[i13] = f13;
        }

        @Override // o3.g.w
        public final void b(float f10, float f11) {
            f((byte) 0);
            g(2);
            float[] fArr = this.f29505c;
            int i10 = this.f29506d;
            int i11 = i10 + 1;
            this.f29506d = i11;
            fArr[i10] = f10;
            this.f29506d = i10 + 2;
            fArr[i11] = f11;
        }

        @Override // o3.g.w
        public final void c(float f10, float f11, float f12, float f13, float f14, float f15) {
            f((byte) 2);
            g(6);
            float[] fArr = this.f29505c;
            int i10 = this.f29506d;
            int i11 = i10 + 1;
            this.f29506d = i11;
            fArr[i10] = f10;
            int i12 = i10 + 2;
            this.f29506d = i12;
            fArr[i11] = f11;
            int i13 = i10 + 3;
            this.f29506d = i13;
            fArr[i12] = f12;
            int i14 = i10 + 4;
            this.f29506d = i14;
            fArr[i13] = f13;
            int i15 = i10 + 5;
            this.f29506d = i15;
            fArr[i14] = f14;
            this.f29506d = i10 + 6;
            fArr[i15] = f15;
        }

        @Override // o3.g.w
        public final void close() {
            f((byte) 8);
        }

        @Override // o3.g.w
        public final void d(float f10, float f11, float f12, boolean z10, boolean z11, float f13, float f14) {
            f((byte) ((z10 ? 2 : 0) | 4 | (z11 ? 1 : 0)));
            g(5);
            float[] fArr = this.f29505c;
            int i10 = this.f29506d;
            int i11 = i10 + 1;
            this.f29506d = i11;
            fArr[i10] = f10;
            int i12 = i10 + 2;
            this.f29506d = i12;
            fArr[i11] = f11;
            int i13 = i10 + 3;
            this.f29506d = i13;
            fArr[i12] = f12;
            int i14 = i10 + 4;
            this.f29506d = i14;
            fArr[i13] = f13;
            this.f29506d = i10 + 5;
            fArr[i14] = f14;
        }

        @Override // o3.g.w
        public final void e(float f10, float f11) {
            f((byte) 1);
            g(2);
            float[] fArr = this.f29505c;
            int i10 = this.f29506d;
            int i11 = i10 + 1;
            this.f29506d = i11;
            fArr[i10] = f10;
            this.f29506d = i10 + 2;
            fArr[i11] = f11;
        }

        public final void f(byte b10) {
            int i10 = this.f29504b;
            byte[] bArr = this.f29503a;
            if (i10 == bArr.length) {
                byte[] bArr2 = new byte[bArr.length * 2];
                System.arraycopy(bArr, 0, bArr2, 0, bArr.length);
                this.f29503a = bArr2;
            }
            byte[] bArr3 = this.f29503a;
            int i11 = this.f29504b;
            this.f29504b = i11 + 1;
            bArr3[i11] = b10;
        }

        public final void g(int i10) {
            float[] fArr = this.f29505c;
            if (fArr.length < this.f29506d + i10) {
                float[] fArr2 = new float[fArr.length * 2];
                System.arraycopy(fArr, 0, fArr2, 0, fArr.length);
                this.f29505c = fArr2;
            }
        }

        public final void h(w wVar) {
            int i10 = 0;
            for (int i11 = 0; i11 < this.f29504b; i11++) {
                byte b10 = this.f29503a[i11];
                if (b10 == 0) {
                    float[] fArr = this.f29505c;
                    int i12 = i10 + 1;
                    float f10 = fArr[i10];
                    i10 += 2;
                    wVar.b(f10, fArr[i12]);
                } else if (b10 == 1) {
                    float[] fArr2 = this.f29505c;
                    int i13 = i10 + 1;
                    float f11 = fArr2[i10];
                    i10 += 2;
                    wVar.e(f11, fArr2[i13]);
                } else if (b10 == 2) {
                    float[] fArr3 = this.f29505c;
                    wVar.c(fArr3[i10], fArr3[i10 + 1], fArr3[i10 + 2], fArr3[i10 + 3], fArr3[i10 + 4], fArr3[i10 + 5]);
                    i10 += 6;
                } else if (b10 == 3) {
                    float[] fArr4 = this.f29505c;
                    float f12 = fArr4[i10];
                    float f13 = fArr4[i10 + 1];
                    int i14 = i10 + 3;
                    float f14 = fArr4[i10 + 2];
                    i10 += 4;
                    wVar.a(f12, f13, f14, fArr4[i14]);
                } else if (b10 != 8) {
                    boolean z10 = (b10 & 2) != 0;
                    boolean z11 = (b10 & 1) != 0;
                    float[] fArr5 = this.f29505c;
                    wVar.d(fArr5[i10], fArr5[i10 + 1], fArr5[i10 + 2], z10, z11, fArr5[i10 + 3], fArr5[i10 + 4]);
                    i10 += 5;
                } else {
                    wVar.close();
                }
            }
        }
    }

    public static class v0 extends z0 implements a1, m {

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public Matrix f29507r;

        @Override // o3.g.m
        public final void l(Matrix matrix) {
            this.f29507r = matrix;
        }

        @Override // o3.g.m0
        public final String o() {
            return "text";
        }
    }

    public interface w {
        void a(float f10, float f11, float f12, float f13);

        void b(float f10, float f11);

        void c(float f10, float f11, float f12, float f13, float f14, float f15);

        void close();

        void d(float f10, float f11, float f12, boolean z10, boolean z11, float f13, float f14);

        void e(float f10, float f11);
    }

    public interface w0 {
        a1 d();
    }

    public static class x extends q0 implements s {

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public Boolean f29508p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public Boolean f29509q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public Matrix f29510r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public o f29511s;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public o f29512t;
        public o u;

        /* JADX INFO: renamed from: v, reason: collision with root package name */
        public o f29513v;

        /* JADX INFO: renamed from: w, reason: collision with root package name */
        public String f29514w;

        @Override // o3.g.m0
        public final String o() {
            return XSDatatype.FACET_PATTERN;
        }
    }

    public static abstract class x0 extends g0 {
        @Override // o3.g.g0, o3.g.i0
        public final void h(m0 m0Var) throws o3.i {
            if (m0Var instanceof w0) {
                this.f29436i.add(m0Var);
                return;
            }
            throw new o3.i("Text content elements cannot contain " + m0Var + " elements.");
        }
    }

    public static class y extends k {

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public float[] f29515o;

        @Override // o3.g.m0
        public String o() {
            return "polyline";
        }
    }

    public static class y0 extends x0 implements w0 {

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public String f29516n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public o f29517o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public a1 f29518p;

        @Override // o3.g.w0
        public final a1 d() {
            return this.f29518p;
        }

        @Override // o3.g.m0
        public final String o() {
            return "textPath";
        }
    }

    public static class z extends y {
        @Override // o3.g.y, o3.g.m0
        public final String o() {
            return "polygon";
        }
    }

    public static abstract class z0 extends x0 {

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public ArrayList f29519n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public ArrayList f29520o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public ArrayList f29521p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public ArrayList f29522q;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static k0 b(i0 i0Var, String str) {
        k0 k0VarB;
        k0 k0Var = (k0) i0Var;
        if (str.equals(k0Var.f29457c)) {
            return k0Var;
        }
        for (Object obj : i0Var.a()) {
            if (obj instanceof k0) {
                k0 k0Var2 = (k0) obj;
                if (str.equals(k0Var2.f29457c)) {
                    return k0Var2;
                }
                if ((obj instanceof i0) && (k0VarB = b((i0) obj, str)) != null) {
                    return k0VarB;
                }
            }
        }
        return null;
    }

    public final a a() {
        c1 c1Var;
        c1 c1Var2;
        c1 c1Var3;
        c1 c1Var4;
        float fC;
        c1 c1Var5;
        e0 e0Var = this.f29335a;
        o oVar = e0Var.f29433r;
        o oVar2 = e0Var.f29434s;
        if (oVar == null || oVar.g() || (c1Var = oVar.f29476b) == (c1Var2 = c1.f29361e) || c1Var == (c1Var3 = c1.f29358b) || c1Var == (c1Var4 = c1.f29359c)) {
            return new a(-1.0f, -1.0f, -1.0f, -1.0f);
        }
        float fC2 = oVar.c();
        if (oVar2 == null) {
            a aVar = this.f29335a.f29492o;
            fC = aVar != null ? (aVar.f29341d * fC2) / aVar.f29340c : fC2;
        } else {
            if (oVar2.g() || (c1Var5 = oVar2.f29476b) == c1Var2 || c1Var5 == c1Var3 || c1Var5 == c1Var4) {
                return new a(-1.0f, -1.0f, -1.0f, -1.0f);
            }
            fC = oVar2.c();
        }
        return new a(0.0f, 0.0f, fC2, fC);
    }

    public final Picture c(int i10, int i11) {
        Picture picture = new Picture();
        Canvas canvasBeginRecording = picture.beginRecording(i10, i11);
        o3.f fVar = new o3.f();
        fVar.f29334b = new a(0.0f, 0.0f, i10, i11);
        new o3.h(canvasBeginRecording).J(this, fVar);
        picture.endRecording();
        return picture;
    }

    public final k0 d(String str) {
        String strSubstring;
        if (str == null) {
            return null;
        }
        if (str.startsWith("\"") && str.endsWith("\"")) {
            str = str.substring(1, str.length() - 1).replace("\\\"", "\"");
        } else if (str.startsWith("'") && str.endsWith("'")) {
            str = str.substring(1, str.length() - 1).replace("\\'", "'");
        }
        String strReplace = str.replace("\\\n", "").replace("\\A", "\n");
        if (strReplace.length() <= 1 || !strReplace.startsWith("#") || (strSubstring = strReplace.substring(1)) == null || strSubstring.length() == 0) {
            return null;
        }
        if (strSubstring.equals(this.f29335a.f29457c)) {
            return this.f29335a;
        }
        HashMap map = this.f29337c;
        if (map.containsKey(strSubstring)) {
            return (k0) map.get(strSubstring);
        }
        k0 k0VarB = b(this.f29335a, strSubstring);
        map.put(strSubstring, k0VarB);
        return k0VarB;
    }
}
