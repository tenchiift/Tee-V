package g5;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f23166a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f23167b;

    public a(int i10, int i11) {
        this.f23166a = i10;
        this.f23167b = i11;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        return this.f23166a == aVar.f23166a && this.f23167b == aVar.f23167b;
    }

    public final int hashCode() {
        return ((16337 + this.f23166a) * 31) + this.f23167b;
    }
}
