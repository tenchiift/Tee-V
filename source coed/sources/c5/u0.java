package c5;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class u0 {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final u0 f5273s = new u0(new a());

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final CharSequence f5274a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final CharSequence f5275b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final CharSequence f5276c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final CharSequence f5277d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CharSequence f5278e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final byte[] f5279f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Integer f5280g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Integer f5281h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Integer f5282i;
    public final Integer j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Integer f5283k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Integer f5284l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Integer f5285m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Integer f5286n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final Integer f5287o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final CharSequence f5288p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final CharSequence f5289q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final CharSequence f5290r;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public CharSequence f5291a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public CharSequence f5292b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public CharSequence f5293c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public CharSequence f5294d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public CharSequence f5295e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public byte[] f5296f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public Integer f5297g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public Integer f5298h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public Integer f5299i;
        public Integer j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public Integer f5300k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public Integer f5301l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public Integer f5302m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public Integer f5303n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public Integer f5304o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public CharSequence f5305p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public CharSequence f5306q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public CharSequence f5307r;

        public final void a(int i10, byte[] bArr) {
            if (this.f5296f != null) {
                Integer numValueOf = Integer.valueOf(i10);
                int i11 = d7.j0.f21513a;
                if (!numValueOf.equals(3) && d7.j0.a(this.f5297g, 3)) {
                    return;
                }
            }
            this.f5296f = (byte[]) bArr.clone();
            this.f5297g = Integer.valueOf(i10);
        }
    }

    public u0(a aVar) {
        this.f5274a = aVar.f5291a;
        this.f5275b = aVar.f5292b;
        this.f5276c = aVar.f5293c;
        this.f5277d = aVar.f5294d;
        this.f5278e = aVar.f5295e;
        this.f5279f = aVar.f5296f;
        this.f5280g = aVar.f5297g;
        this.f5281h = aVar.f5298h;
        this.f5282i = aVar.f5299i;
        this.j = aVar.j;
        this.f5283k = aVar.f5300k;
        this.f5284l = aVar.f5301l;
        this.f5285m = aVar.f5302m;
        this.f5286n = aVar.f5303n;
        this.f5287o = aVar.f5304o;
        this.f5288p = aVar.f5305p;
        this.f5289q = aVar.f5306q;
        this.f5290r = aVar.f5307r;
    }

    public final a a() {
        a aVar = new a();
        aVar.f5291a = this.f5274a;
        aVar.f5292b = this.f5275b;
        aVar.f5293c = this.f5276c;
        aVar.f5294d = this.f5277d;
        aVar.f5295e = this.f5278e;
        aVar.f5296f = this.f5279f;
        aVar.f5297g = this.f5280g;
        aVar.f5298h = this.f5281h;
        aVar.f5299i = this.f5282i;
        aVar.j = this.j;
        aVar.f5300k = this.f5283k;
        aVar.f5301l = this.f5284l;
        aVar.f5302m = this.f5285m;
        aVar.f5303n = this.f5286n;
        aVar.f5304o = this.f5287o;
        aVar.f5305p = this.f5288p;
        aVar.f5306q = this.f5289q;
        aVar.f5307r = this.f5290r;
        return aVar;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || u0.class != obj.getClass()) {
            return false;
        }
        u0 u0Var = (u0) obj;
        return d7.j0.a(this.f5274a, u0Var.f5274a) && d7.j0.a(this.f5275b, u0Var.f5275b) && d7.j0.a(this.f5276c, u0Var.f5276c) && d7.j0.a(this.f5277d, u0Var.f5277d) && d7.j0.a(this.f5278e, u0Var.f5278e) && Arrays.equals(this.f5279f, u0Var.f5279f) && d7.j0.a(this.f5280g, u0Var.f5280g) && d7.j0.a(this.f5281h, u0Var.f5281h) && d7.j0.a(this.f5282i, u0Var.f5282i) && d7.j0.a(this.j, u0Var.j) && d7.j0.a(this.f5283k, u0Var.f5283k) && d7.j0.a(this.f5284l, u0Var.f5284l) && d7.j0.a(this.f5285m, u0Var.f5285m) && d7.j0.a(this.f5286n, u0Var.f5286n) && d7.j0.a(this.f5287o, u0Var.f5287o) && d7.j0.a(this.f5288p, u0Var.f5288p) && d7.j0.a(this.f5289q, u0Var.f5289q) && d7.j0.a(this.f5290r, u0Var.f5290r);
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f5274a, this.f5275b, this.f5276c, this.f5277d, null, null, this.f5278e, null, null, null, Integer.valueOf(Arrays.hashCode(this.f5279f)), this.f5280g, null, this.f5281h, this.f5282i, null, null, this.j, this.f5283k, this.f5284l, this.f5285m, this.f5286n, this.f5287o, this.f5288p, this.f5289q, this.f5290r, null, null, null, null});
    }
}
