package xc;

/* JADX INFO: loaded from: classes3.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f36830a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final uc.f f36831b;

    public d(String str, uc.f fVar) {
        this.f36830a = str;
        this.f36831b = fVar;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof d)) {
            return false;
        }
        d dVar = (d) obj;
        return kotlin.jvm.internal.l.a(this.f36830a, dVar.f36830a) && kotlin.jvm.internal.l.a(this.f36831b, dVar.f36831b);
    }

    public final int hashCode() {
        return this.f36831b.hashCode() + (this.f36830a.hashCode() * 31);
    }

    public final String toString() {
        return "MatchGroup(value=" + this.f36830a + ", range=" + this.f36831b + ')';
    }
}
