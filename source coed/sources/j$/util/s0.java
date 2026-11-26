package j$.util;

import java.util.SortedSet;

/* JADX INFO: loaded from: classes2.dex */
public final class s0 extends r1 {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ SortedSet f25011f;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s0(SortedSet sortedSet, java.util.Collection collection) {
        super(21, collection);
        this.f25011f = sortedSet;
    }

    @Override // j$.util.r1, j$.util.Spliterator
    public final java.util.Comparator getComparator() {
        return this.f25011f.comparator();
    }
}
