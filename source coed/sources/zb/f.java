package zb;

/* JADX INFO: loaded from: classes3.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final g f37448a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d f37449b;

    public f(g gVar, d dVar) {
        this.f37448a = gVar;
        this.f37449b = dVar;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof f)) {
            return false;
        }
        f fVar = (f) obj;
        return this.f37448a == fVar.f37448a && this.f37449b == fVar.f37449b;
    }

    public final int hashCode() {
        return this.f37449b.hashCode() + (this.f37448a.hashCode() * 31);
    }

    public final String toString() {
        return "QRCodeSquareInfo(type=" + this.f37448a + ", region=" + this.f37449b + ')';
    }
}
