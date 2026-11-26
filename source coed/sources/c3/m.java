package c3;

import z2.r;

/* JADX INFO: loaded from: classes.dex */
public final class m extends g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final r f4742a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f4743b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final z2.d f4744c;

    public m(r rVar, String str, z2.d dVar) {
        this.f4742a = rVar;
        this.f4743b = str;
        this.f4744c = dVar;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof m)) {
            return false;
        }
        m mVar = (m) obj;
        return kotlin.jvm.internal.l.a(this.f4742a, mVar.f4742a) && kotlin.jvm.internal.l.a(this.f4743b, mVar.f4743b) && this.f4744c == mVar.f4744c;
    }

    public final int hashCode() {
        int iHashCode = this.f4742a.hashCode() * 31;
        String str = this.f4743b;
        return this.f4744c.hashCode() + ((iHashCode + (str != null ? str.hashCode() : 0)) * 31);
    }
}
