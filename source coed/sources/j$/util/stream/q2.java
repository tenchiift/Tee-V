package j$.util.stream;

import j$.util.Spliterator;
import java.util.function.Consumer;
import java.util.function.IntFunction;

/* JADX INFO: loaded from: classes2.dex */
public final class q2 extends r2 implements f2 {
    @Override // j$.util.stream.h2
    public final /* synthetic */ void forEach(Consumer consumer) {
        w3.R(this, consumer);
    }

    @Override // j$.util.stream.h2
    public final /* synthetic */ h2 i(long j, long j10, IntFunction intFunction) {
        return w3.U(this, j, j10);
    }

    @Override // j$.util.stream.h2
    public final /* synthetic */ void k(Object[] objArr, int i10) {
        w3.O(this, (Long[]) objArr, i10);
    }

    @Override // j$.util.stream.g2
    public final Object newArray(int i10) {
        return new long[i10];
    }

    @Override // j$.util.stream.h2
    public final Spliterator spliterator() {
        return new h3(this);
    }

    @Override // j$.util.stream.h2
    public final j$.util.e1 spliterator() {
        return new h3(this);
    }
}
