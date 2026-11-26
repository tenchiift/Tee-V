package j$.util.stream;

import java.util.function.IntConsumer;
import java.util.function.IntFunction;
import java.util.function.IntPredicate;
import java.util.function.IntToDoubleFunction;
import java.util.function.IntToLongFunction;
import java.util.function.IntUnaryOperator;

/* JADX INFO: loaded from: classes2.dex */
public final class u0 extends g5 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f25308b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ a f25309c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ u0(a aVar, m5 m5Var, int i10) {
        super(m5Var);
        this.f25308b = i10;
        this.f25309c = aVar;
    }

    @Override // j$.util.stream.k5, j$.util.stream.m5
    public final void accept(int i10) {
        switch (this.f25308b) {
            case 0:
                this.f25121a.accept(((IntFunction) ((s) this.f25309c).f25272t).apply(i10));
                return;
            case 1:
                ((IntConsumer) ((v0) this.f25309c).f25333t).accept(i10);
                this.f25121a.accept(i10);
                return;
            case 2:
                ((u) this.f25309c).getClass();
                IntUnaryOperator intUnaryOperator = null;
                intUnaryOperator.applyAsInt(i10);
                throw null;
            case 3:
                ((v) this.f25309c).getClass();
                IntToLongFunction intToLongFunction = null;
                intToLongFunction.applyAsLong(i10);
                throw null;
            case 4:
                ((t) this.f25309c).getClass();
                IntToDoubleFunction intToDoubleFunction = null;
                intToDoubleFunction.applyAsDouble(i10);
                throw null;
            default:
                ((u) this.f25309c).getClass();
                IntPredicate intPredicate = null;
                intPredicate.test(i10);
                throw null;
        }
    }

    @Override // j$.util.stream.g5, j$.util.stream.m5
    public void c(long j) {
        switch (this.f25308b) {
            case 5:
                this.f25121a.c(-1L);
                break;
            default:
                super.c(j);
                break;
        }
    }
}
