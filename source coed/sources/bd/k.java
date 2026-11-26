package bd;

/* JADX INFO: loaded from: classes3.dex */
public final class k<T> {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final b f4645b = new b();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f4646a;

    public static final class a extends b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Throwable f4647a;

        public a(Throwable th2) {
            this.f4647a = th2;
        }

        public final boolean equals(Object obj) {
            if (obj instanceof a) {
                return kotlin.jvm.internal.l.a(this.f4647a, ((a) obj).f4647a);
            }
            return false;
        }

        public final int hashCode() {
            Throwable th2 = this.f4647a;
            if (th2 != null) {
                return th2.hashCode();
            }
            return 0;
        }

        @Override // bd.k.b
        public final String toString() {
            return "Closed(" + this.f4647a + ')';
        }
    }

    public static class b {
        public String toString() {
            return "Failed";
        }
    }

    public final boolean equals(Object obj) {
        if (obj instanceof k) {
            return kotlin.jvm.internal.l.a(this.f4646a, ((k) obj).f4646a);
        }
        return false;
    }

    public final int hashCode() {
        Object obj = this.f4646a;
        if (obj == null) {
            return 0;
        }
        return obj.hashCode();
    }

    public final String toString() {
        Object obj = this.f4646a;
        if (obj instanceof a) {
            return ((a) obj).toString();
        }
        return "Value(" + obj + ')';
    }
}
