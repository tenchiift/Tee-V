package g6;

/* JADX INFO: loaded from: classes.dex */
public class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f23253a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f23254b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f23255c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f23256d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f23257e;

    public p(p pVar) {
        this.f23253a = pVar.f23253a;
        this.f23254b = pVar.f23254b;
        this.f23255c = pVar.f23255c;
        this.f23256d = pVar.f23256d;
        this.f23257e = pVar.f23257e;
    }

    public p(Object obj, int i10, int i11, long j, int i12) {
        this.f23253a = obj;
        this.f23254b = i10;
        this.f23255c = i11;
        this.f23256d = j;
        this.f23257e = i12;
    }

    public final boolean a() {
        return this.f23254b != -1;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof p)) {
            return false;
        }
        p pVar = (p) obj;
        return this.f23253a.equals(pVar.f23253a) && this.f23254b == pVar.f23254b && this.f23255c == pVar.f23255c && this.f23256d == pVar.f23256d && this.f23257e == pVar.f23257e;
    }

    public final int hashCode() {
        return ((((((((this.f23253a.hashCode() + 527) * 31) + this.f23254b) * 31) + this.f23255c) * 31) + ((int) this.f23256d)) * 31) + this.f23257e;
    }
}
