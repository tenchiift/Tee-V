package r3;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class i extends o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f31971a;

    public i(ArrayList arrayList) {
        this.f31971a = arrayList;
    }

    @Override // r3.o
    public final List<r> a() {
        return this.f31971a;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof o) {
            return this.f31971a.equals(((o) obj).a());
        }
        return false;
    }

    public final int hashCode() {
        return this.f31971a.hashCode() ^ 1000003;
    }

    public final String toString() {
        return "BatchedLogRequest{logRequests=" + this.f31971a + "}";
    }
}
