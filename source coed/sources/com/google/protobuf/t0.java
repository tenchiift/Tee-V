package com.google.protobuf;

import j$.util.DesugarCollections;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class t0 extends u0 {
    @Override // com.google.protobuf.u0
    public final void f() {
        if (!this.f12576d) {
            for (int i10 = 0; i10 < this.f12574b.size(); i10++) {
                Map.Entry entryC = c(i10);
                if (((FieldSet.FieldDescriptorLite) entryC.getKey()).isRepeated()) {
                    entryC.setValue(DesugarCollections.unmodifiableList((List) entryC.getValue()));
                }
            }
            for (Map.Entry entry : d()) {
                if (((FieldSet.FieldDescriptorLite) entry.getKey()).isRepeated()) {
                    entry.setValue(DesugarCollections.unmodifiableList((List) entry.getValue()));
                }
            }
        }
        super.f();
    }

    @Override // java.util.AbstractMap, java.util.Map
    public final /* bridge */ /* synthetic */ Object put(Object obj, Object obj2) {
        return g((Comparable) obj, obj2);
    }
}
