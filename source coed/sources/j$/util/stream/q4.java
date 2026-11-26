package j$.util.stream;

import java.util.function.Consumer;
import java.util.function.LongBinaryOperator;
import java.util.function.LongConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class q4 implements r4, l5 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f25258a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f25259b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ LongBinaryOperator f25260c;

    public q4(LongBinaryOperator longBinaryOperator) {
        this.f25260c = longBinaryOperator;
    }

    @Override // j$.util.stream.m5, j$.util.stream.j5, java.util.function.DoubleConsumer
    public final /* synthetic */ void accept(double d10) {
        w3.C();
        throw null;
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ void accept(int i10) {
        w3.J();
        throw null;
    }

    @Override // j$.util.stream.m5
    public final void accept(long j) {
        if (!this.f25258a) {
            this.f25259b = this.f25260c.applyAsLong(this.f25259b, j);
        } else {
            this.f25258a = false;
            this.f25259b = j;
        }
    }

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public final /* bridge */ /* synthetic */ void n(Object obj) {
        l((Long) obj);
    }

    public final /* synthetic */ Consumer andThen(Consumer consumer) {
        return j$.com.android.tools.r8.a.c(this, consumer);
    }

    public final /* synthetic */ LongConsumer andThen(LongConsumer longConsumer) {
        return j$.com.android.tools.r8.a.e(this, longConsumer);
    }

    @Override // j$.util.stream.m5
    public final void c(long j) {
        this.f25258a = true;
        this.f25259b = 0L;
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
        return this.f25258a ? j$.util.e0.f24934c : new j$.util.e0(this.f25259b);
    }

    @Override // j$.util.stream.r4
    public final void j(r4 r4Var) {
        q4 q4Var = (q4) r4Var;
        if (q4Var.f25258a) {
            return;
        }
        accept(q4Var.f25259b);
    }

    @Override // j$.util.stream.l5
    public final /* synthetic */ void l(Long l10) {
        w3.H(this, l10);
    }
}
