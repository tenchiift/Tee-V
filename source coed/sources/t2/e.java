package t2;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f34054a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f34055b;

    public e(String str, int i10) {
        this.f34054a = str;
        this.f34055b = i10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof e)) {
            return false;
        }
        e eVar = (e) obj;
        if (this.f34055b != eVar.f34055b) {
            return false;
        }
        return this.f34054a.equals(eVar.f34054a);
    }

    public final int hashCode() {
        return (this.f34054a.hashCode() * 31) + this.f34055b;
    }
}
