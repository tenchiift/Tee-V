package og;

/* JADX INFO: loaded from: classes4.dex */
public final class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f30079a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final pc.a<String> f30080b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final n f30081c;

    public o() {
        throw null;
    }

    public o(String str, pc.a aVar) {
        this.f30079a = str;
        this.f30080b = aVar;
        this.f30081c = n.f30074a;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (o.class.equals(obj != null ? obj.getClass() : null)) {
            return kotlin.jvm.internal.l.a(this.f30079a, ((o) obj).f30079a);
        }
        return false;
    }

    public final int hashCode() {
        return this.f30079a.hashCode();
    }
}
