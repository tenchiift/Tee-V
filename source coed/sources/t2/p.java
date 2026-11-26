package t2;

/* JADX INFO: loaded from: classes.dex */
public final class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f34066a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public k2.p f34067b = k2.p.f26188a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f34068c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f34069d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public androidx.work.b f34070e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public androidx.work.b f34071f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f34072g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f34073h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f34074i;
    public k2.c j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f34075k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public k2.a f34076l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f34077m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f34078n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f34079o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public long f34080p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f34081q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public k2.o f34082r;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f34083a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public k2.p f34084b;

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof a)) {
                return false;
            }
            a aVar = (a) obj;
            if (this.f34084b != aVar.f34084b) {
                return false;
            }
            return this.f34083a.equals(aVar.f34083a);
        }

        public final int hashCode() {
            return this.f34084b.hashCode() + (this.f34083a.hashCode() * 31);
        }
    }

    static {
        k2.k.e("WorkSpec");
    }

    public p(String str, String str2) {
        androidx.work.b bVar = androidx.work.b.f4273c;
        this.f34070e = bVar;
        this.f34071f = bVar;
        this.j = k2.c.f26149i;
        this.f34076l = k2.a.f26144a;
        this.f34077m = 30000L;
        this.f34080p = -1L;
        this.f34082r = k2.o.f26185a;
        this.f34066a = str;
        this.f34068c = str2;
    }

    public final long a() {
        int i10;
        if (this.f34067b == k2.p.f26188a && (i10 = this.f34075k) > 0) {
            return Math.min(18000000L, this.f34076l == k2.a.f26145b ? this.f34077m * ((long) i10) : (long) Math.scalb(this.f34077m, i10 - 1)) + this.f34078n;
        }
        if (!c()) {
            long jCurrentTimeMillis = this.f34078n;
            if (jCurrentTimeMillis == 0) {
                jCurrentTimeMillis = System.currentTimeMillis();
            }
            return jCurrentTimeMillis + this.f34072g;
        }
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        long j = this.f34078n;
        if (j == 0) {
            j = this.f34072g + jCurrentTimeMillis2;
        }
        long j10 = this.f34074i;
        long j11 = this.f34073h;
        if (j10 != j11) {
            return j + j11 + (j == 0 ? j10 * (-1) : 0L);
        }
        return j + (j != 0 ? j11 : 0L);
    }

    public final boolean b() {
        return !k2.c.f26149i.equals(this.j);
    }

    public final boolean c() {
        return this.f34073h != 0;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && p.class == obj.getClass()) {
            p pVar = (p) obj;
            if (this.f34072g != pVar.f34072g || this.f34073h != pVar.f34073h || this.f34074i != pVar.f34074i || this.f34075k != pVar.f34075k || this.f34077m != pVar.f34077m || this.f34078n != pVar.f34078n || this.f34079o != pVar.f34079o || this.f34080p != pVar.f34080p || this.f34081q != pVar.f34081q || !this.f34066a.equals(pVar.f34066a) || this.f34067b != pVar.f34067b || !this.f34068c.equals(pVar.f34068c)) {
                return false;
            }
            String str = this.f34069d;
            if (str == null ? pVar.f34069d != null : !str.equals(pVar.f34069d)) {
                return false;
            }
            if (this.f34070e.equals(pVar.f34070e) && this.f34071f.equals(pVar.f34071f) && this.j.equals(pVar.j) && this.f34076l == pVar.f34076l && this.f34082r == pVar.f34082r) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        int iA = a0.a.a((this.f34067b.hashCode() + (this.f34066a.hashCode() * 31)) * 31, 31, this.f34068c);
        String str = this.f34069d;
        int iHashCode = (this.f34071f.hashCode() + ((this.f34070e.hashCode() + ((iA + (str != null ? str.hashCode() : 0)) * 31)) * 31)) * 31;
        long j = this.f34072g;
        int i10 = (iHashCode + ((int) (j ^ (j >>> 32)))) * 31;
        long j10 = this.f34073h;
        int i11 = (i10 + ((int) (j10 ^ (j10 >>> 32)))) * 31;
        long j11 = this.f34074i;
        int iHashCode2 = (this.f34076l.hashCode() + ((((this.j.hashCode() + ((i11 + ((int) (j11 ^ (j11 >>> 32)))) * 31)) * 31) + this.f34075k) * 31)) * 31;
        long j12 = this.f34077m;
        int i12 = (iHashCode2 + ((int) (j12 ^ (j12 >>> 32)))) * 31;
        long j13 = this.f34078n;
        int i13 = (i12 + ((int) (j13 ^ (j13 >>> 32)))) * 31;
        long j14 = this.f34079o;
        int i14 = (i13 + ((int) (j14 ^ (j14 >>> 32)))) * 31;
        long j15 = this.f34080p;
        return this.f34082r.hashCode() + ((((i14 + ((int) (j15 ^ (j15 >>> 32)))) * 31) + (this.f34081q ? 1 : 0)) * 31);
    }

    public final String toString() {
        return a0.a.c(new StringBuilder("{WorkSpec: "), this.f34066a, "}");
    }
}
