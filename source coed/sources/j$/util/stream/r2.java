package j$.util.stream;

import java.util.function.IntFunction;

/* JADX INFO: loaded from: classes2.dex */
public abstract class r2 extends j2 implements g2 {
    @Override // j$.util.stream.g2
    public final Object b() {
        long j = this.f25153c;
        if (j >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        Object objNewArray = newArray((int) j);
        f(0, objNewArray);
        return objNewArray;
    }

    @Override // j$.util.stream.g2
    public final void f(int i10, Object obj) {
        h2 h2Var = this.f25151a;
        ((g2) h2Var).f(i10, obj);
        ((g2) this.f25152b).f(i10 + ((int) ((g2) h2Var).count()), obj);
    }

    @Override // j$.util.stream.g2
    public final void g(Object obj) {
        ((g2) this.f25151a).g(obj);
        ((g2) this.f25152b).g(obj);
    }

    @Override // j$.util.stream.h2
    public final /* synthetic */ Object[] m(IntFunction intFunction) {
        return w3.L(this, intFunction);
    }

    public final String toString() {
        long j = this.f25153c;
        return j < 32 ? String.format("%s[%s.%s]", getClass().getName(), this.f25151a, this.f25152b) : String.format("%s[size=%d]", getClass().getName(), Long.valueOf(j));
    }
}
