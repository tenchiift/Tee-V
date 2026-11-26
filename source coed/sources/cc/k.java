package cc;

import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public final class k<T> implements Serializable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f5590a;

    public static final class a implements Serializable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Throwable f5591a;

        public a(Throwable th2) {
            this.f5591a = th2;
        }

        public final boolean equals(Object obj) {
            if (obj instanceof a) {
                return kotlin.jvm.internal.l.a(this.f5591a, ((a) obj).f5591a);
            }
            return false;
        }

        public final int hashCode() {
            return this.f5591a.hashCode();
        }

        public final String toString() {
            return "Failure(" + this.f5591a + ')';
        }
    }

    public static final Throwable a(Object obj) {
        if (obj instanceof a) {
            return ((a) obj).f5591a;
        }
        return null;
    }

    public final boolean equals(Object obj) {
        if (obj instanceof k) {
            return kotlin.jvm.internal.l.a(this.f5590a, ((k) obj).f5590a);
        }
        return false;
    }

    public final int hashCode() {
        Object obj = this.f5590a;
        if (obj == null) {
            return 0;
        }
        return obj.hashCode();
    }

    public final String toString() {
        Object obj = this.f5590a;
        if (obj instanceof a) {
            return ((a) obj).toString();
        }
        return "Success(" + obj + ')';
    }
}
