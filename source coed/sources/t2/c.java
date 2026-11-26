package t2;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f34052a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Long f34053b;

    public c(String str, long j) {
        this.f34052a = str;
        this.f34053b = Long.valueOf(j);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        Long l10 = cVar.f34053b;
        if (!this.f34052a.equals(cVar.f34052a)) {
            return false;
        }
        Long l11 = this.f34053b;
        if (l11 != null) {
            return l11.equals(l10);
        }
        return l10 == null;
    }

    public final int hashCode() {
        int iHashCode = this.f34052a.hashCode() * 31;
        Long l10 = this.f34053b;
        return iHashCode + (l10 != null ? l10.hashCode() : 0);
    }
}
