package n6;

import com.google.android.exoplayer2.Format;
import q9.m0;
import q9.t;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f28866a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f28867b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Format f28868c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final t<String, String> f28869d;

    public f(Format format, int i10, int i11, m0 m0Var) {
        this.f28866a = i10;
        this.f28867b = i11;
        this.f28868c = format;
        this.f28869d = t.a(m0Var);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && f.class == obj.getClass()) {
            f fVar = (f) obj;
            if (this.f28866a == fVar.f28866a && this.f28867b == fVar.f28867b && this.f28868c.equals(fVar.f28868c) && this.f28869d.equals(fVar.f28869d)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return this.f28869d.hashCode() + ((this.f28868c.hashCode() + ((((217 + this.f28866a) * 31) + this.f28867b) * 31)) * 31);
    }
}
