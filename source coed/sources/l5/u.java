package l5;

/* JADX INFO: loaded from: classes.dex */
public interface u {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final v f27364a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final v f27365b;

        public a(v vVar, v vVar2) {
            this.f27364a = vVar;
            this.f27365b = vVar2;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && a.class == obj.getClass()) {
                a aVar = (a) obj;
                if (this.f27364a.equals(aVar.f27364a) && this.f27365b.equals(aVar.f27365b)) {
                    return true;
                }
            }
            return false;
        }

        public final int hashCode() {
            return this.f27365b.hashCode() + (this.f27364a.hashCode() * 31);
        }

        public final String toString() {
            String str;
            StringBuilder sb2 = new StringBuilder("[");
            v vVar = this.f27364a;
            sb2.append(vVar);
            v vVar2 = this.f27365b;
            if (vVar.equals(vVar2)) {
                str = "";
            } else {
                str = ", " + vVar2;
            }
            return a0.a.c(sb2, str, "]");
        }
    }

    public static class b implements u {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f27366a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final a f27367b;

        public b(long j) {
            this(j, 0L);
        }

        public b(long j, long j10) {
            this.f27366a = j;
            v vVar = j10 == 0 ? v.f27368c : new v(0L, j10);
            this.f27367b = new a(vVar, vVar);
        }

        @Override // l5.u
        public final boolean c() {
            return false;
        }

        @Override // l5.u
        public final long d() {
            return this.f27366a;
        }

        @Override // l5.u
        public final a g(long j) {
            return this.f27367b;
        }
    }

    boolean c();

    long d();

    a g(long j);
}
