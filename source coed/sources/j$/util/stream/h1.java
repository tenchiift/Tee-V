package j$.util.stream;

import j$.util.Spliterator;
import java.util.function.LongConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class h1 extends k1 {
    @Override // j$.util.stream.a
    public final boolean P0() {
        throw new UnsupportedOperationException();
    }

    @Override // j$.util.stream.a
    public final m5 Q0(int i10, m5 m5Var) {
        throw new UnsupportedOperationException();
    }

    @Override // j$.util.stream.k1, j$.util.stream.n1
    public final void forEach(LongConsumer longConsumer) {
        if (this.f25020h.f25029r) {
            super.forEach(longConsumer);
        } else {
            k1.U0(S0()).forEachRemaining(longConsumer);
        }
    }

    @Override // j$.util.stream.k1, j$.util.stream.n1
    public final void forEachOrdered(LongConsumer longConsumer) {
        if (this.f25020h.f25029r) {
            super.forEachOrdered(longConsumer);
        } else {
            k1.U0(S0()).forEachRemaining(longConsumer);
        }
    }

    @Override // j$.util.stream.a, j$.util.stream.g
    public final n1 parallel() {
        this.f25020h.f25029r = true;
        return this;
    }

    @Override // j$.util.stream.a, j$.util.stream.g
    public final n1 sequential() {
        this.f25020h.f25029r = false;
        return this;
    }

    @Override // j$.util.stream.a, j$.util.stream.g
    public final /* bridge */ /* synthetic */ Spliterator spliterator() {
        return spliterator();
    }

    @Override // j$.util.stream.g
    public final g unordered() {
        return !z6.ORDERED.l(this.f25024m) ? this : new v(this, z6.f25405r, 4);
    }
}
