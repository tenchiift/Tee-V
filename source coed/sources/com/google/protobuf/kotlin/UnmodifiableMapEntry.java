package com.google.protobuf.kotlin;

import java.util.Map;
import qc.a;

/* JADX INFO: loaded from: classes.dex */
public final class UnmodifiableMapEntry implements Map.Entry, a {
    private final /* synthetic */ Map.Entry<K, V> $$delegate_0;

    /* JADX WARN: Multi-variable type inference failed */
    public UnmodifiableMapEntry(Map.Entry<? extends K, ? extends V> entry) {
        this.$$delegate_0 = entry;
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [K, java.lang.Object] */
    @Override // java.util.Map.Entry
    public K getKey() {
        return this.$$delegate_0.getKey();
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [V, java.lang.Object] */
    @Override // java.util.Map.Entry
    public V getValue() {
        return this.$$delegate_0.getValue();
    }

    @Override // java.util.Map.Entry
    public V setValue(V v3) {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }
}
