package c5;

/* JADX INFO: loaded from: classes.dex */
public final class l1 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final l1 f5090b = new l1(false);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f5091a;

    public l1(boolean z10) {
        this.f5091a = z10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return obj != null && l1.class == obj.getClass() && this.f5091a == ((l1) obj).f5091a;
    }

    public final int hashCode() {
        return !this.f5091a ? 1 : 0;
    }
}
