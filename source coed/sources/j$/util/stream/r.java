package j$.util.stream;

import java.util.function.DoubleConsumer;
import java.util.function.DoubleFunction;
import java.util.function.DoublePredicate;
import java.util.function.DoubleToIntFunction;
import java.util.function.DoubleToLongFunction;
import java.util.function.DoubleUnaryOperator;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends f5 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f25264b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ a f25265c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ r(a aVar, m5 m5Var, int i10) {
        super(m5Var);
        this.f25264b = i10;
        this.f25265c = aVar;
    }

    @Override // j$.util.stream.j5, java.util.function.DoubleConsumer
    public final void accept(double d10) {
        switch (this.f25264b) {
            case 0:
                this.f25108a.accept(((DoubleFunction) ((s) this.f25265c).f25272t).apply(d10));
                return;
            case 1:
                ((t) this.f25265c).getClass();
                DoubleUnaryOperator doubleUnaryOperator = null;
                doubleUnaryOperator.applyAsDouble(d10);
                throw null;
            case 2:
                ((u) this.f25265c).getClass();
                DoubleToIntFunction doubleToIntFunction = null;
                doubleToIntFunction.applyAsInt(d10);
                throw null;
            case 3:
                ((v) this.f25265c).getClass();
                DoubleToLongFunction doubleToLongFunction = null;
                doubleToLongFunction.applyAsLong(d10);
                throw null;
            case 4:
                ((t) this.f25265c).getClass();
                DoublePredicate doublePredicate = null;
                doublePredicate.test(d10);
                throw null;
            default:
                ((DoubleConsumer) ((x) this.f25265c).f25366t).accept(d10);
                this.f25108a.accept(d10);
                return;
        }
    }

    @Override // j$.util.stream.f5, j$.util.stream.m5
    public void c(long j) {
        switch (this.f25264b) {
            case 4:
                this.f25108a.c(-1L);
                break;
            default:
                super.c(j);
                break;
        }
    }
}
