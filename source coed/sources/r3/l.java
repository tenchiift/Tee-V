package r3;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class l extends r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f31988a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f31989b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final j f31990c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Integer f31991d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f31992e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ArrayList f31993f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final t f31994g;

    public l() {
        throw null;
    }

    public l(long j, long j10, j jVar, Integer num, String str, ArrayList arrayList) {
        t tVar = t.f32004a;
        this.f31988a = j;
        this.f31989b = j10;
        this.f31990c = jVar;
        this.f31991d = num;
        this.f31992e = str;
        this.f31993f = arrayList;
        this.f31994g = tVar;
    }

    @Override // r3.r
    public final p a() {
        return this.f31990c;
    }

    @Override // r3.r
    public final List<q> b() {
        return this.f31993f;
    }

    @Override // r3.r
    public final Integer c() {
        return this.f31991d;
    }

    @Override // r3.r
    public final String d() {
        return this.f31992e;
    }

    @Override // r3.r
    public final t e() {
        return this.f31994g;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof r)) {
            return false;
        }
        r rVar = (r) obj;
        if (this.f31988a != rVar.f() || this.f31989b != rVar.g()) {
            return false;
        }
        j jVar = this.f31990c;
        if (jVar == null) {
            if (rVar.a() != null) {
                return false;
            }
        } else if (!jVar.equals(rVar.a())) {
            return false;
        }
        Integer num = this.f31991d;
        if (num == null) {
            if (rVar.c() != null) {
                return false;
            }
        } else if (!num.equals(rVar.c())) {
            return false;
        }
        String str = this.f31992e;
        if (str == null) {
            if (rVar.d() != null) {
                return false;
            }
        } else if (!str.equals(rVar.d())) {
            return false;
        }
        ArrayList arrayList = this.f31993f;
        if (arrayList == null) {
            if (rVar.b() != null) {
                return false;
            }
        } else if (!arrayList.equals(rVar.b())) {
            return false;
        }
        t tVar = this.f31994g;
        if (tVar == null) {
            return rVar.e() == null;
        }
        return tVar.equals(rVar.e());
    }

    @Override // r3.r
    public final long f() {
        return this.f31988a;
    }

    @Override // r3.r
    public final long g() {
        return this.f31989b;
    }

    public final int hashCode() {
        long j = this.f31988a;
        long j10 = this.f31989b;
        int i10 = (((((int) (j ^ (j >>> 32))) ^ 1000003) * 1000003) ^ ((int) (j10 ^ (j10 >>> 32)))) * 1000003;
        j jVar = this.f31990c;
        int iHashCode = (i10 ^ (jVar == null ? 0 : jVar.hashCode())) * 1000003;
        Integer num = this.f31991d;
        int iHashCode2 = (iHashCode ^ (num == null ? 0 : num.hashCode())) * 1000003;
        String str = this.f31992e;
        int iHashCode3 = (iHashCode2 ^ (str == null ? 0 : str.hashCode())) * 1000003;
        ArrayList arrayList = this.f31993f;
        int iHashCode4 = (iHashCode3 ^ (arrayList == null ? 0 : arrayList.hashCode())) * 1000003;
        t tVar = this.f31994g;
        return iHashCode4 ^ (tVar != null ? tVar.hashCode() : 0);
    }

    public final String toString() {
        return "LogRequest{requestTimeMs=" + this.f31988a + ", requestUptimeMs=" + this.f31989b + ", clientInfo=" + this.f31990c + ", logSource=" + this.f31991d + ", logSourceName=" + this.f31992e + ", logEvents=" + this.f31993f + ", qosTier=" + this.f31994g + "}";
    }
}
