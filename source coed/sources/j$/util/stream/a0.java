package j$.util.stream;

import j$.util.Spliterator;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a0 extends b0 {
    @Override // j$.util.stream.a
    public final boolean P0() {
        return false;
    }

    @Override // j$.util.stream.a, j$.util.stream.g
    public final e0 parallel() {
        this.f25020h.f25029r = true;
        return this;
    }

    @Override // j$.util.stream.a, j$.util.stream.g
    public final e0 sequential() {
        this.f25020h.f25029r = false;
        return this;
    }

    @Override // j$.util.stream.a, j$.util.stream.g
    public final /* bridge */ /* synthetic */ Spliterator spliterator() {
        return spliterator();
    }

    @Override // j$.util.stream.g
    public final g unordered() {
        return !z6.ORDERED.l(this.f25024m) ? this : new t(this, z6.f25405r, 1);
    }
}
