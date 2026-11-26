package j$.util.stream;

import j$.util.Objects;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public abstract class i5 implements m5 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final m5 f25141a;

    public i5(m5 m5Var) {
        this.f25141a = (m5) Objects.requireNonNull(m5Var);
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

    public final /* synthetic */ Consumer andThen(Consumer consumer) {
        return j$.com.android.tools.r8.a.c(this, consumer);
    }

    @Override // j$.util.stream.m5
    public void c(long j) {
        this.f25141a.c(j);
    }

    @Override // j$.util.stream.m5
    public boolean e() {
        return this.f25141a.e();
    }

    @Override // j$.util.stream.m5
    public void end() {
        this.f25141a.end();
    }
}
