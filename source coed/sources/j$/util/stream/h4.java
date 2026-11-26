package j$.util.stream;

import java.util.function.BinaryOperator;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public final class h4 implements r4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f25127a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f25128b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ BinaryOperator f25129c;

    public h4(BinaryOperator binaryOperator) {
        this.f25129c = binaryOperator;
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
    public final /* synthetic */ void accept(long j) {
        w3.K();
        throw null;
    }

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public final void n(Object obj) {
        if (!this.f25127a) {
            this.f25128b = this.f25129c.apply(this.f25128b, obj);
        } else {
            this.f25127a = false;
            this.f25128b = obj;
        }
    }

    public final /* synthetic */ Consumer andThen(Consumer consumer) {
        return j$.com.android.tools.r8.a.c(this, consumer);
    }

    @Override // j$.util.stream.m5
    public final void c(long j) {
        this.f25127a = true;
        this.f25128b = null;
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
        return this.f25127a ? j$.util.b0.f24848b : new j$.util.b0(this.f25128b);
    }

    @Override // j$.util.stream.r4
    public final void j(r4 r4Var) {
        h4 h4Var = (h4) r4Var;
        if (h4Var.f25127a) {
            return;
        }
        n(h4Var.f25128b);
    }
}
