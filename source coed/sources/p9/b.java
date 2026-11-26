package p9;

/* JADX INFO: loaded from: classes.dex */
public abstract class b {

    public static abstract class a extends b {
    }

    /* JADX INFO: renamed from: p9.b$b, reason: collision with other inner class name */
    public static final class C0304b extends a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final char f30909a;

        public C0304b(char c10) {
            this.f30909a = c10;
        }

        @Override // p9.b
        public final boolean a(char c10) {
            return c10 == this.f30909a;
        }

        public final String toString() {
            StringBuilder sb2 = new StringBuilder("CharMatcher.is('");
            char[] cArr = new char[6];
            cArr[0] = '\\';
            cArr[1] = 'u';
            cArr[2] = 0;
            cArr[3] = 0;
            cArr[4] = 0;
            cArr[5] = 0;
            char c10 = this.f30909a;
            for (int i10 = 0; i10 < 4; i10++) {
                cArr[5 - i10] = "0123456789ABCDEF".charAt(c10 & 15);
                c10 = (char) (c10 >> 4);
            }
            sb2.append(String.copyValueOf(cArr));
            sb2.append("')");
            return sb2.toString();
        }
    }

    public static abstract class c extends a {
        public final String toString() {
            return "CharMatcher.none()";
        }
    }

    public static final class d extends c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final d f30910a = new d();

        @Override // p9.b
        public final boolean a(char c10) {
            return false;
        }
    }

    public abstract boolean a(char c10);
}
