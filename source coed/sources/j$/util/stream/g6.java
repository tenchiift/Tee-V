package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import java.util.Arrays;
import java.util.function.IntFunction;

/* JADX INFO: loaded from: classes2.dex */
public final class g6 extends i1 implements r8 {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ int f25122s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ g6(a aVar, int i10, int i11) {
        super(aVar, i10);
        this.f25122s = i11;
    }

    @Override // j$.util.stream.a
    public final h2 N0(w3 w3Var, Spliterator spliterator, IntFunction intFunction) {
        switch (this.f25122s) {
            case 0:
                if (z6.SORTED.l(((a) w3Var).f25024m)) {
                    return w3Var.j0(spliterator, false, intFunction);
                }
                long[] jArr = (long[]) ((f2) w3Var.j0(spliterator, true, intFunction)).b();
                Arrays.sort(jArr);
                return new l3(jArr);
            case 1:
                return (h2) new u8(this, w3Var, spliterator, intFunction).invoke();
            default:
                return (h2) new t8(this, w3Var, spliterator, intFunction).invoke();
        }
    }

    @Override // j$.util.stream.a
    public Spliterator O0(a aVar, Spliterator spliterator) {
        switch (this.f25122s) {
            case 1:
                return z6.ORDERED.l(aVar.f25024m) ? N0(aVar, spliterator, new c1(21)).spliterator() : new x8((j$.util.b1) aVar.H0(spliterator), 1);
            case 2:
                return z6.ORDERED.l(aVar.f25024m) ? N0(aVar, spliterator, new c1(22)).spliterator() : new x8((j$.util.b1) aVar.H0(spliterator), 0);
            default:
                return super.O0(aVar, spliterator);
        }
    }

    @Override // j$.util.stream.a
    public final m5 Q0(int i10, m5 m5Var) {
        switch (this.f25122s) {
            case 0:
                Objects.requireNonNull(m5Var);
                if (z6.SORTED.l(i10)) {
                    return m5Var;
                }
                return z6.SIZED.l(i10) ? new l6(m5Var) : new d6(m5Var);
            case 1:
                return new n8(this, m5Var);
            default:
                return new o8(this, m5Var, false);
        }
    }

    @Override // j$.util.stream.r8
    public s8 h(z1 z1Var, boolean z10) {
        return new o8(this, z1Var, z10);
    }
}
