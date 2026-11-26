package p;

import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class a extends b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HashMap<K, b.c<K, V>> f30742e = new HashMap<>();

    @Override // p.b
    public final b.c<K, V> a(K k10) {
        return (b.c) this.f30742e.get(k10);
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [V, java.lang.Object] */
    @Override // p.b
    public final V b(K k10) {
        ?? B = super.b(k10);
        this.f30742e.remove(k10);
        return B;
    }
}
