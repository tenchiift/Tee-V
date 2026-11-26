package g4;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f23131a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f23132b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f23133c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f23134d;

    public g(String str, long j, long j10) {
        this.f23133c = str == null ? "" : str;
        this.f23131a = j;
        this.f23132b = j10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && g.class == obj.getClass()) {
            g gVar = (g) obj;
            if (this.f23131a == gVar.f23131a && this.f23132b == gVar.f23132b && this.f23133c.equals(gVar.f23133c)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        if (this.f23134d == 0) {
            this.f23134d = this.f23133c.hashCode() + ((((527 + ((int) this.f23131a)) * 31) + ((int) this.f23132b)) * 31);
        }
        return this.f23134d;
    }
}
