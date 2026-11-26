package i3;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {

    /* JADX INFO: renamed from: i3.a$a, reason: collision with other inner class name */
    public static final class C0245a extends a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f24187a;

        public C0245a(int i10) {
            this.f24187a = i10;
            if (i10 <= 0) {
                throw new IllegalArgumentException("px must be > 0.");
            }
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj instanceof C0245a) {
                return this.f24187a == ((C0245a) obj).f24187a;
            }
            return false;
        }

        public final int hashCode() {
            return this.f24187a;
        }

        public final String toString() {
            return String.valueOf(this.f24187a);
        }
    }

    public static final class b extends a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final b f24188a = new b();

        public final String toString() {
            return "Dimension.Undefined";
        }
    }
}
