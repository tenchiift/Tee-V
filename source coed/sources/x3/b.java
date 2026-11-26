package x3;

import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class b extends f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a4.a f36623a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap f36624b;

    public b(a4.a aVar, HashMap map) {
        this.f36623a = aVar;
        this.f36624b = map;
    }

    @Override // x3.f
    public final a4.a a() {
        return this.f36623a;
    }

    @Override // x3.f
    public final Map<p3.c, f.a> c() {
        return this.f36624b;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof f)) {
            return false;
        }
        f fVar = (f) obj;
        return this.f36623a.equals(fVar.a()) && this.f36624b.equals(fVar.c());
    }

    public final int hashCode() {
        return ((this.f36623a.hashCode() ^ 1000003) * 1000003) ^ this.f36624b.hashCode();
    }

    public final String toString() {
        return "SchedulerConfig{clock=" + this.f36623a + ", values=" + this.f36624b + "}";
    }
}
