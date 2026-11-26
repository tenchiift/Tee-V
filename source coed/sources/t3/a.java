package t3;

import java.util.ArrayList;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f34094a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final byte[] f34095b;

    public a() {
        throw null;
    }

    public a(ArrayList arrayList, byte[] bArr) {
        this.f34094a = arrayList;
        this.f34095b = bArr;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        if (this.f34094a.equals(aVar.f34094a)) {
            return Arrays.equals(this.f34095b, aVar instanceof a ? aVar.f34095b : aVar.f34095b);
        }
        return false;
    }

    public final int hashCode() {
        return ((this.f34094a.hashCode() ^ 1000003) * 1000003) ^ Arrays.hashCode(this.f34095b);
    }

    public final String toString() {
        return "BackendRequest{events=" + this.f34094a + ", extras=" + Arrays.toString(this.f34095b) + "}";
    }
}
