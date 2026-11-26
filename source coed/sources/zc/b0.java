package zc;

/* JADX INFO: loaded from: classes3.dex */
public final class b0 extends gc.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f37467b = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f37468a;

    public static final class a implements gc.f.c<b0> {
    }

    public b0(String str) {
        super(f37467b);
        this.f37468a = str;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof b0) && kotlin.jvm.internal.l.a(this.f37468a, ((b0) obj).f37468a);
    }

    public final int hashCode() {
        return this.f37468a.hashCode();
    }

    public final String toString() {
        return androidx.appcompat.widget.x.e(new StringBuilder("CoroutineName("), this.f37468a, ')');
    }
}
