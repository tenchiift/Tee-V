package k2;

import android.annotation.SuppressLint;

/* JADX INFO: loaded from: classes.dex */
public interface n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @SuppressLint({"SyntheticAccessor"})
    public static final a.c f26182a = new a.c();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @SuppressLint({"SyntheticAccessor"})
    public static final a.b f26183b = new a.b();

    public static abstract class a {

        /* JADX INFO: renamed from: k2.n$a$a, reason: collision with other inner class name */
        public static final class C0259a extends a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final Throwable f26184a;

            public C0259a(Throwable th2) {
                this.f26184a = th2;
            }

            public final String toString() {
                return a0.a.b("FAILURE (", this.f26184a.getMessage(), ")");
            }
        }

        public static final class b extends a {
            public final String toString() {
                return "IN_PROGRESS";
            }
        }

        public static final class c extends a {
            public final String toString() {
                return "SUCCESS";
            }
        }
    }
}
