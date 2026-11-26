package ic;

import kotlin.jvm.internal.b0;
import kotlin.jvm.internal.c0;

/* JADX INFO: loaded from: classes3.dex */
public abstract class h extends g implements kotlin.jvm.internal.i {
    private final int arity;

    public h(int i10) {
        this(i10, null);
    }

    public h(int i10, gc.d<Object> dVar) {
        super(dVar);
        this.arity = i10;
    }

    @Override // kotlin.jvm.internal.i
    public int getArity() {
        return this.arity;
    }

    @Override // ic.a
    public String toString() {
        if (getCompletion() != null) {
            return super.toString();
        }
        b0.f27021a.getClass();
        return c0.a(this);
    }
}
