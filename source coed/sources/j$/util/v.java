package j$.util;

import java.util.RandomAccess;

/* JADX INFO: loaded from: classes2.dex */
public final class v extends p implements RandomAccess {
    private static final long serialVersionUID = -2542308836966382001L;

    private Object writeReplace() {
        return new p(this.f24996b);
    }

    @Override // j$.util.p, java.util.List
    public final java.util.List subList(int i10, int i11) {
        return new v(this.f24996b.subList(i10, i11));
    }
}
