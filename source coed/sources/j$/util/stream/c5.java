package j$.util.stream;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c5 extends e5 {
    @Override // j$.util.stream.a
    public final boolean P0() {
        return true;
    }

    @Override // j$.util.stream.g
    public final g unordered() {
        return !z6.ORDERED.l(this.f25024m) ? this : new a5(this, z6.f25405r);
    }
}
