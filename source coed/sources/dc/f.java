package dc;

import java.util.AbstractList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public abstract class f extends AbstractList implements List, qc.c {
    /* JADX WARN: Type inference failed for: r1v1, types: [E, java.lang.Object] */
    @Override // java.util.AbstractList, java.util.List
    public final /* bridge */ E remove(int i10) {
        return w(i10);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final /* bridge */ int size() {
        return v();
    }

    public abstract int v();

    public abstract E w(int i10);
}
