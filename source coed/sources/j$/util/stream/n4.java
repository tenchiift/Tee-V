package j$.util.stream;

import j$.util.function.IntConsumer$CC;
import java.util.function.Consumer;
import java.util.function.IntBinaryOperator;
import java.util.function.IntConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class n4 implements r4, k5 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f25217a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f25218b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ IntBinaryOperator f25219c;

    public n4(IntBinaryOperator intBinaryOperator) {
        this.f25219c = intBinaryOperator;
    }

    @Override // j$.util.stream.m5, j$.util.stream.j5, java.util.function.DoubleConsumer
    public final /* synthetic */ void accept(double d10) {
        w3.C();
        throw null;
    }

    @Override // j$.util.stream.m5
    public final void accept(int i10) {
        if (!this.f25217a) {
            this.f25218b = this.f25219c.applyAsInt(this.f25218b, i10);
        } else {
            this.f25217a = false;
            this.f25218b = i10;
        }
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ void accept(long j) {
        w3.K();
        throw null;
    }

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public final /* bridge */ /* synthetic */ void n(Object obj) {
        d((Integer) obj);
    }

    public final /* synthetic */ Consumer andThen(Consumer consumer) {
        return j$.com.android.tools.r8.a.c(this, consumer);
    }

    public final /* synthetic */ IntConsumer andThen(IntConsumer intConsumer) {
        return IntConsumer$CC.$default$andThen(this, intConsumer);
    }

    @Override // j$.util.stream.m5
    public final void c(long j) {
        this.f25217a = true;
        this.f25218b = 0;
    }

    @Override // j$.util.stream.k5
    public final /* synthetic */ void d(Integer num) {
        w3.F(this, num);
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
        return this.f25217a ? j$.util.d0.f24930c : new j$.util.d0(this.f25218b);
    }

    @Override // j$.util.stream.r4
    public final void j(r4 r4Var) {
        n4 n4Var = (n4) r4Var;
        if (n4Var.f25217a) {
            return;
        }
        accept(n4Var.f25218b);
    }
}
