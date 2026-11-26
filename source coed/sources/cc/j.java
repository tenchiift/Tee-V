package cc;

import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public final class j implements Serializable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final A f5588a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final B f5589b;

    public j(A a10, B b10) {
        this.f5588a = a10;
        this.f5589b = b10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof j)) {
            return false;
        }
        j jVar = (j) obj;
        return kotlin.jvm.internal.l.a(this.f5588a, jVar.f5588a) && kotlin.jvm.internal.l.a(this.f5589b, jVar.f5589b);
    }

    public final int hashCode() {
        A a10 = this.f5588a;
        int iHashCode = (a10 == 0 ? 0 : a10.hashCode()) * 31;
        B b10 = this.f5589b;
        return iHashCode + (b10 != 0 ? b10.hashCode() : 0);
    }

    public final String toString() {
        return "(" + this.f5588a + ", " + this.f5589b + ')';
    }
}
