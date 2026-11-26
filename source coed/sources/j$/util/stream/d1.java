package j$.util.stream;

import java.util.function.LongConsumer;
import java.util.function.LongFunction;
import java.util.function.LongPredicate;
import java.util.function.LongToDoubleFunction;
import java.util.function.LongToIntFunction;
import java.util.function.LongUnaryOperator;

/* JADX INFO: loaded from: classes2.dex */
public final class d1 extends h5 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f25084b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ a f25085c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ d1(a aVar, m5 m5Var, int i10) {
        super(m5Var);
        this.f25084b = i10;
        this.f25085c = aVar;
    }

    @Override // j$.util.stream.l5, j$.util.stream.m5
    public final void accept(long j) {
        switch (this.f25084b) {
            case 0:
                this.f25130a.accept(((LongFunction) ((s) this.f25085c).f25272t).apply(j));
                return;
            case 1:
                ((v) this.f25085c).getClass();
                LongUnaryOperator longUnaryOperator = null;
                longUnaryOperator.applyAsLong(j);
                throw null;
            case 2:
                ((u) this.f25085c).getClass();
                LongToIntFunction longToIntFunction = null;
                longToIntFunction.applyAsInt(j);
                throw null;
            case 3:
                ((t) this.f25085c).getClass();
                LongToDoubleFunction longToDoubleFunction = null;
                longToDoubleFunction.applyAsDouble(j);
                throw null;
            case 4:
                ((v) this.f25085c).getClass();
                LongPredicate longPredicate = null;
                longPredicate.test(j);
                throw null;
            default:
                ((LongConsumer) ((g1) this.f25085c).f25117t).accept(j);
                this.f25130a.accept(j);
                return;
        }
    }

    @Override // j$.util.stream.h5, j$.util.stream.m5
    public void c(long j) {
        switch (this.f25084b) {
            case 4:
                this.f25130a.c(-1L);
                break;
            default:
                super.c(j);
                break;
        }
    }
}
