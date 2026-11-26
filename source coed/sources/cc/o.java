package cc;

import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public final class o implements Serializable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final A f5598a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final B f5599b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final C f5600c;

    public o(A a10, B b10, C c10) {
        this.f5598a = a10;
        this.f5599b = b10;
        this.f5600c = c10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof o)) {
            return false;
        }
        o oVar = (o) obj;
        return kotlin.jvm.internal.l.a(this.f5598a, oVar.f5598a) && kotlin.jvm.internal.l.a(this.f5599b, oVar.f5599b) && kotlin.jvm.internal.l.a(this.f5600c, oVar.f5600c);
    }

    public final int hashCode() {
        A a10 = this.f5598a;
        int iHashCode = (a10 == 0 ? 0 : a10.hashCode()) * 31;
        B b10 = this.f5599b;
        int iHashCode2 = (iHashCode + (b10 == 0 ? 0 : b10.hashCode())) * 31;
        C c10 = this.f5600c;
        return iHashCode2 + (c10 != 0 ? c10.hashCode() : 0);
    }

    public final String toString() {
        return "(" + this.f5598a + ", " + this.f5599b + ", " + this.f5600c + ')';
    }
}
