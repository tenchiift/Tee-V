package r3;

/* JADX INFO: loaded from: classes.dex */
public final class n extends s {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final s.b f31996a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final s.a f31997b;

    public n(s.b bVar, s.a aVar) {
        this.f31996a = bVar;
        this.f31997b = aVar;
    }

    @Override // r3.s
    public final s.a a() {
        return this.f31997b;
    }

    @Override // r3.s
    public final s.b b() {
        return this.f31996a;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof s)) {
            return false;
        }
        s sVar = (s) obj;
        s.b bVar = this.f31996a;
        if (bVar == null) {
            if (sVar.b() != null) {
                return false;
            }
        } else if (!bVar.equals(sVar.b())) {
            return false;
        }
        s.a aVar = this.f31997b;
        if (aVar == null) {
            return sVar.a() == null;
        }
        return aVar.equals(sVar.a());
    }

    public final int hashCode() {
        s.b bVar = this.f31996a;
        int iHashCode = ((bVar == null ? 0 : bVar.hashCode()) ^ 1000003) * 1000003;
        s.a aVar = this.f31997b;
        return (aVar != null ? aVar.hashCode() : 0) ^ iHashCode;
    }

    public final String toString() {
        return "NetworkConnectionInfo{networkType=" + this.f31996a + ", mobileSubtype=" + this.f31997b + "}";
    }
}
