package q9;

import java.util.Comparator;
import org.checkerframework.checker.nullness.compatqual.NullableDecl;

/* JADX INFO: loaded from: classes.dex */
public abstract class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f31560a = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final b f31561b = new b(-1);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final b f31562c = new b(1);

    public static class a extends n {
        public static n f(int i10) {
            if (i10 < 0) {
                return n.f31561b;
            }
            return i10 > 0 ? n.f31562c : n.f31560a;
        }

        @Override // q9.n
        public final n a(int i10, int i11) {
            int i12;
            if (i10 < i11) {
                i12 = -1;
            } else {
                i12 = i10 > i11 ? 1 : 0;
            }
            return f(i12);
        }

        @Override // q9.n
        public final <T> n b(@NullableDecl T t10, @NullableDecl T t11, Comparator<T> comparator) {
            return f(comparator.compare(t10, t11));
        }

        @Override // q9.n
        public final n c(boolean z10, boolean z11) {
            int i10;
            if (z10 == z11) {
                i10 = 0;
            } else {
                i10 = z10 ? 1 : -1;
            }
            return f(i10);
        }

        @Override // q9.n
        public final n d(boolean z10, boolean z11) {
            int i10;
            if (z11 == z10) {
                i10 = 0;
            } else {
                i10 = z11 ? 1 : -1;
            }
            return f(i10);
        }

        @Override // q9.n
        public final int e() {
            return 0;
        }
    }

    public static final class b extends n {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f31563d;

        public b(int i10) {
            this.f31563d = i10;
        }

        @Override // q9.n
        public final n a(int i10, int i11) {
            return this;
        }

        @Override // q9.n
        public final <T> n b(@NullableDecl T t10, @NullableDecl T t11, @NullableDecl Comparator<T> comparator) {
            return this;
        }

        @Override // q9.n
        public final n c(boolean z10, boolean z11) {
            return this;
        }

        @Override // q9.n
        public final n d(boolean z10, boolean z11) {
            return this;
        }

        @Override // q9.n
        public final int e() {
            return this.f31563d;
        }
    }

    public abstract n a(int i10, int i11);

    public abstract <T> n b(@NullableDecl T t10, @NullableDecl T t11, Comparator<T> comparator);

    public abstract n c(boolean z10, boolean z11);

    public abstract n d(boolean z10, boolean z11);

    public abstract int e();
}
