package j$.util.stream;

import java.util.function.Consumer;
import java.util.function.DoubleBinaryOperator;
import java.util.function.DoubleConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class c4 implements r4, j5 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f25069a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public double f25070b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ DoubleBinaryOperator f25071c;

    public c4(DoubleBinaryOperator doubleBinaryOperator) {
        this.f25071c = doubleBinaryOperator;
    }

    @Override // j$.util.stream.m5, j$.util.stream.j5, java.util.function.DoubleConsumer
    public final void accept(double d10) {
        if (!this.f25069a) {
            this.f25070b = this.f25071c.applyAsDouble(this.f25070b, d10);
        } else {
            this.f25069a = false;
            this.f25070b = d10;
        }
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ void accept(int i10) {
        w3.J();
        throw null;
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ void accept(long j) {
        w3.K();
        throw null;
    }

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public final /* bridge */ /* synthetic */ void n(Object obj) {
        n((Double) obj);
    }

    public final /* synthetic */ Consumer andThen(Consumer consumer) {
        return j$.com.android.tools.r8.a.c(this, consumer);
    }

    public final /* synthetic */ DoubleConsumer andThen(DoubleConsumer doubleConsumer) {
        return j$.com.android.tools.r8.a.d(this, doubleConsumer);
    }

    @Override // j$.util.stream.m5
    public final void c(long j) {
        this.f25069a = true;
        this.f25070b = 0.0d;
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ boolean e() {
        return false;
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ void end() {
    }

    @Override // java.util.function.Supplier
    public final Object get() {
        return this.f25069a ? j$.util.c0.f24852c : new j$.util.c0(this.f25070b);
    }

    @Override // j$.util.stream.r4
    public final void j(r4 r4Var) {
        c4 c4Var = (c4) r4Var;
        if (c4Var.f25069a) {
            return;
        }
        accept(c4Var.f25070b);
    }

    @Override // j$.util.stream.j5
    public final /* synthetic */ void n(Double d10) {
        w3.D(this, d10);
    }
}
