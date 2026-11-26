package q9;

import java.io.Serializable;
import java.util.Comparator;
import org.checkerframework.checker.nullness.compatqual.NullableDecl;

/* JADX INFO: loaded from: classes.dex */
public final class m extends k0 implements Serializable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Comparator<T> f31546a;

    public m(Comparator<T> comparator) {
        this.f31546a = comparator;
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    @Override // java.util.Comparator
    public final int compare(T t10, T t11) {
        return this.f31546a.compare(t10, t11);
    }

    @Override // java.util.Comparator
    public final boolean equals(@NullableDecl Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof m) {
            return this.f31546a.equals(((m) obj).f31546a);
        }
        return false;
    }

    public final int hashCode() {
        return this.f31546a.hashCode();
    }

    public final String toString() {
        return this.f31546a.toString();
    }
}
