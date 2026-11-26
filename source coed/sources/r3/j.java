package r3;

/* JADX INFO: loaded from: classes.dex */
public final class j extends p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final p.a f31972a = p.a.f31998a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h f31973b;

    public j(h hVar) {
        this.f31973b = hVar;
    }

    @Override // r3.p
    public final a a() {
        return this.f31973b;
    }

    @Override // r3.p
    public final p.a b() {
        return this.f31972a;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof p)) {
            return false;
        }
        p pVar = (p) obj;
        p.a aVar = this.f31972a;
        if (aVar == null) {
            if (pVar.b() != null) {
                return false;
            }
        } else if (!aVar.equals(pVar.b())) {
            return false;
        }
        h hVar = this.f31973b;
        if (hVar == null) {
            return pVar.a() == null;
        }
        return hVar.equals(pVar.a());
    }

    public final int hashCode() {
        p.a aVar = this.f31972a;
        int iHashCode = ((aVar == null ? 0 : aVar.hashCode()) ^ 1000003) * 1000003;
        h hVar = this.f31973b;
        return (hVar != null ? hVar.hashCode() : 0) ^ iHashCode;
    }

    public final String toString() {
        return "ClientInfo{clientType=" + this.f31972a + ", androidClientInfo=" + this.f31973b + "}";
    }
}
