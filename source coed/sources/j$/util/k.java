package j$.util;

import java.util.RandomAccess;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends i implements RandomAccess {
    private static final long serialVersionUID = 1530674583602358482L;

    private Object writeReplace() {
        return new i(this.f24965c);
    }

    @Override // j$.util.i, java.util.List
    public final java.util.List subList(int i10, int i11) {
        k kVar;
        synchronized (this.f24960b) {
            kVar = new k(this.f24965c.subList(i10, i11), this.f24960b);
        }
        return kVar;
    }
}
