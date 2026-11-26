package i7;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f24444a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f24445b;

    public /* synthetic */ e(long j, boolean z10) {
        this.f24444a = j;
        this.f24445b = z10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof e)) {
            return false;
        }
        e eVar = (e) obj;
        return this.f24444a == eVar.f24444a && this.f24445b == eVar.f24445b && t7.f.a(null, null);
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Long.valueOf(this.f24444a), 0, Boolean.valueOf(this.f24445b), null});
    }
}
