package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import java.util.Arrays;
import java.util.Comparator;
import java.util.function.IntFunction;

/* JADX INFO: loaded from: classes2.dex */
public final class h6 extends c5 {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final boolean f25131s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Comparator f25132t;

    public h6(e5 e5Var) {
        super(e5Var, z6.f25404q | z6.f25402o);
        this.f25131s = true;
        this.f25132t = j$.util.f.INSTANCE;
    }

    public h6(e5 e5Var, Comparator comparator) {
        super(e5Var, z6.f25404q | z6.f25403p);
        this.f25131s = false;
        this.f25132t = (Comparator) Objects.requireNonNull(comparator);
    }

    @Override // j$.util.stream.a
    public final h2 N0(w3 w3Var, Spliterator spliterator, IntFunction intFunction) {
        if (z6.SORTED.l(((a) w3Var).f25024m) && this.f25131s) {
            return w3Var.j0(spliterator, false, intFunction);
        }
        Object[] objArrM = w3Var.j0(spliterator, true, intFunction).m(intFunction);
        Arrays.sort(objArrM, this.f25132t);
        return new k2(objArrM);
    }

    @Override // j$.util.stream.a
    public final m5 Q0(int i10, m5 m5Var) {
        Objects.requireNonNull(m5Var);
        if (z6.SORTED.l(i10) && this.f25131s) {
            return m5Var;
        }
        return z6.SIZED.l(i10) ? new m6(m5Var, this.f25132t) : new i6(m5Var, this.f25132t);
    }
}
