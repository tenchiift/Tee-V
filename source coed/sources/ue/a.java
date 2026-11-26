package ue;

import qe.b0;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b0 f34773a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f34774b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f34775c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f34776d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f34777e = 0;

    public a(b0 b0Var) {
        this.f34773a = b0Var;
    }

    public void a(long j, long j10) throws b0 {
        this.f34774b += (3 + j) & (-4);
        this.f34775c += j10;
        this.f34776d += (long) (a8.d.n(j10) + a8.d.n(j));
        long j11 = this.f34777e + 1;
        this.f34777e = j11;
        if (this.f34774b >= 0 && this.f34775c >= 0 && ((((long) (a8.d.n(j11) + 1)) + this.f34776d + 7) & (-4)) <= 17179869184L) {
            if (((((long) (a8.d.n(this.f34777e) + 1)) + this.f34776d + 7) & (-4)) + this.f34774b + 12 + 12 >= 0) {
                return;
            }
        }
        throw this.f34773a;
    }
}
