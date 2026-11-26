package ze;

/* JADX INFO: loaded from: classes.dex */
public final class g implements Comparable {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final g f37597c = new g("FATAL", 9000);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final g f37598d = new g("ERROR", 6000);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final g f37599e = new g("WARNING", 5000);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final g f37600f = new g("NOTICE", 4000);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final g f37601g = new g("INFO", 3000);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final g f37602h = new g("DEBUG", 2000);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f37603a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f37604b;

    public g(String str, int i10) {
        this.f37603a = str;
        this.f37604b = i10;
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        return kotlin.jvm.internal.l.b(this.f37604b, ((g) obj).f37604b);
    }

    public final int hashCode() {
        return this.f37603a.hashCode();
    }

    public final String toString() {
        return this.f37603a;
    }
}
