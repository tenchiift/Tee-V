package com.google.protobuf.kotlin;

import j$.util.Spliterator;
import java.util.Collection;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class UnmodifiableSet extends UnmodifiableCollection implements Set, j$.util.Set {
    public UnmodifiableSet(Collection<? extends E> collection) {
        super(collection);
    }

    @Override // com.google.protobuf.kotlin.UnmodifiableCollection, java.util.Collection, java.lang.Iterable, j$.util.Collection, java.util.List, j$.util.List
    public /* synthetic */ Spliterator spliterator() {
        return j$.util.Set.CC.$default$spliterator(this);
    }

    @Override // com.google.protobuf.kotlin.UnmodifiableCollection, java.util.Collection, java.lang.Iterable
    public /* synthetic */ java.util.Spliterator spliterator() {
        return Spliterator.Wrapper.convert(spliterator());
    }
}
