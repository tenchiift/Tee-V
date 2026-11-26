package kg;

import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public final class d3 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final cc.n f26534e = new cc.n(new ah.m0(9));

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final cc.n f26535f = new cc.n(new ah.q0(7));

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final cc.n f26536g = new cc.n(new ah.a3(8));

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f26537a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f26538b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f26539c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f26540d;

    public static final class a {

        /* JADX INFO: renamed from: kg.d3$a$a, reason: collision with other inner class name */
        public static final class C0266a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final String f26541a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final int f26542b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final int f26543c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final int f26544d;

            public C0266a(int i10, String str, int i11, int i12) {
                ah.a.f(201476915855360L, xa.k.f36809a);
                this.f26541a = str;
                this.f26542b = i10;
                this.f26543c = i11;
                this.f26544d = i12;
            }
        }

        public static C0266a a(String str) {
            return (C0266a) ((Map) d3.f26536g.getValue()).get(str);
        }

        public static Integer b(String str) {
            C0266a c0266a;
            g3 g3Var = (g3) c().get(str);
            if (g3Var == null || (c0266a = (C0266a) ((Map) d3.f26536g.getValue()).get(g3Var.y(true))) == null) {
                return null;
            }
            return Integer.valueOf(ag.h0.z(c0266a.f26544d));
        }

        public static Map c() {
            String[] strArr = xa.k.f36809a;
            return dc.b0.g(new cc.j(ah.a.f(152007482540032L, strArr), g3.f26676g0), new cc.j(ah.a.f(152020367441920L, strArr), g3.f26681h0));
        }
    }

    public d3(int i10, String str, int i11, String str2) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(187144609988608L, strArr);
        ah.a.f(187157494890496L, strArr);
        this.f26537a = str;
        this.f26538b = i10;
        this.f26539c = i11;
        if (i11 == 0) {
            str2 = str2.concat(" Glass");
        } else if (i11 == 1) {
            str2 = str2.concat(" Transparent");
        }
        this.f26540d = str2;
    }
}
