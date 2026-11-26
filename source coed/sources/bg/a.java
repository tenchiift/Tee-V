package bg;

import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f4671a;

    public final boolean equals(Object obj) {
        if (obj instanceof a) {
            return l.a(this.f4671a, ((a) obj).f4671a);
        }
        return false;
    }

    public final int hashCode() {
        return this.f4671a.hashCode();
    }

    public final String toString() {
        return a0.a.b("DnsSource(s=", this.f4671a, ")");
    }
}
