package d1;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public double f21285a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public double f21286b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f21287c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public double f21288d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public double f21289e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public double f21290f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public double f21291g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public double f21292h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public double f21293i;
    public final d.g j;

    public f() {
        this.f21285a = Math.sqrt(1500.0d);
        this.f21286b = 0.5d;
        this.f21287c = false;
        this.f21293i = Double.MAX_VALUE;
        this.j = new d.g();
    }

    public f(float f10) {
        this.f21285a = Math.sqrt(1500.0d);
        this.f21286b = 0.5d;
        this.f21287c = false;
        this.j = new d.g();
        this.f21293i = f10;
    }

    public final void a(float f10) {
        if (f10 < 0.0f) {
            throw new IllegalArgumentException("Damping ratio must be non-negative");
        }
        this.f21286b = f10;
        this.f21287c = false;
    }

    public final void b(float f10) {
        if (f10 <= 0.0f) {
            throw new IllegalArgumentException("Spring stiffness constant must be positive.");
        }
        this.f21285a = Math.sqrt(f10);
        this.f21287c = false;
    }

    public final d.g c(double d10, double d11, long j) {
        double dSin;
        double dCos;
        if (!this.f21287c) {
            if (this.f21293i == Double.MAX_VALUE) {
                throw new IllegalStateException("Error: Final position of the spring must be set before the animation starts");
            }
            double d12 = this.f21286b;
            if (d12 > 1.0d) {
                double d13 = this.f21285a;
                this.f21290f = (Math.sqrt((d12 * d12) - 1.0d) * d13) + ((-d12) * d13);
                double d14 = this.f21286b;
                double d15 = this.f21285a;
                this.f21291g = ((-d14) * d15) - (Math.sqrt((d14 * d14) - 1.0d) * d15);
            } else if (d12 >= 0.0d && d12 < 1.0d) {
                this.f21292h = Math.sqrt(1.0d - (d12 * d12)) * this.f21285a;
            }
            this.f21287c = true;
        }
        double d16 = j / 1000.0d;
        double d17 = d10 - this.f21293i;
        double d18 = this.f21286b;
        if (d18 > 1.0d) {
            double d19 = this.f21291g;
            double d20 = ((d19 * d17) - d11) / (d19 - this.f21290f);
            double d21 = d17 - d20;
            dSin = (Math.pow(2.718281828459045d, this.f21290f * d16) * d20) + (Math.pow(2.718281828459045d, d19 * d16) * d21);
            double d22 = this.f21291g;
            double dPow = Math.pow(2.718281828459045d, d22 * d16) * d21 * d22;
            double d23 = this.f21290f;
            dCos = (Math.pow(2.718281828459045d, d23 * d16) * d20 * d23) + dPow;
        } else if (d18 == 1.0d) {
            double d24 = this.f21285a;
            double d25 = (d24 * d17) + d11;
            double d26 = (d25 * d16) + d17;
            double dPow2 = Math.pow(2.718281828459045d, (-d24) * d16) * d26;
            double dPow3 = Math.pow(2.718281828459045d, (-this.f21285a) * d16) * d26;
            double d27 = -this.f21285a;
            dCos = (Math.pow(2.718281828459045d, d27 * d16) * d25) + (dPow3 * d27);
            dSin = dPow2;
        } else {
            double d28 = 1.0d / this.f21292h;
            double d29 = this.f21285a;
            double d30 = ((d18 * d29 * d17) + d11) * d28;
            dSin = ((Math.sin(this.f21292h * d16) * d30) + (Math.cos(this.f21292h * d16) * d17)) * Math.pow(2.718281828459045d, (-d18) * d29 * d16);
            double d31 = this.f21285a;
            double d32 = this.f21286b;
            double d33 = (-d31) * dSin * d32;
            double dPow4 = Math.pow(2.718281828459045d, (-d32) * d31 * d16);
            double d34 = this.f21292h;
            double dSin2 = Math.sin(d34 * d16) * (-d34) * d17;
            double d35 = this.f21292h;
            dCos = (((Math.cos(d35 * d16) * d30 * d35) + dSin2) * dPow4) + d33;
        }
        float f10 = (float) (dSin + this.f21293i);
        d.g gVar = this.j;
        gVar.f21281a = f10;
        gVar.f21282b = (float) dCos;
        return gVar;
    }
}
