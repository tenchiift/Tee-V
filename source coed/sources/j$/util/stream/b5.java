package j$.util.stream;

import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public final class b5 extends e5 {
    @Override // j$.util.stream.a
    public final boolean P0() {
        throw new UnsupportedOperationException();
    }

    @Override // j$.util.stream.a
    public final m5 Q0(int i10, m5 m5Var) {
        throw new UnsupportedOperationException();
    }

    @Override // j$.util.stream.e5, j$.util.stream.Stream
    public final void forEach(Consumer consumer) {
        if (this.f25020h.f25029r) {
            super.forEach(consumer);
        } else {
            S0().forEachRemaining(consumer);
        }
    }

    @Override // j$.util.stream.e5, j$.util.stream.Stream
    public final void forEachOrdered(Consumer consumer) {
        if (this.f25020h.f25029r) {
            super.forEachOrdered(consumer);
        } else {
            S0().forEachRemaining(consumer);
        }
    }

    @Override // j$.util.stream.g
    public final g unordered() {
        return !z6.ORDERED.l(this.f25024m) ? this : new a5(this, z6.f25405r);
    }
}
