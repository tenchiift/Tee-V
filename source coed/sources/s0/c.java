package s0;

import j$.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final F f32332a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final S f32333b;

    public c(F f10, S s10) {
        this.f32332a = f10;
        this.f32333b = s10;
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return Objects.equals(cVar.f32332a, this.f32332a) && Objects.equals(cVar.f32333b, this.f32333b);
    }

    public final int hashCode() {
        F f10 = this.f32332a;
        int iHashCode = f10 == 0 ? 0 : f10.hashCode();
        S s10 = this.f32333b;
        return (s10 != 0 ? s10.hashCode() : 0) ^ iHashCode;
    }

    public final String toString() {
        return "Pair{" + this.f32332a + " " + this.f32333b + "}";
    }
}
