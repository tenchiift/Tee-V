package j$.util.stream;

import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public abstract class t1 implements m5 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f25296a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f25297b;

    public t1(u1 u1Var) {
        this.f25297b = !u1Var.f25312b;
    }

    @Override // j$.util.stream.m5, j$.util.stream.j5, java.util.function.DoubleConsumer
    public /* synthetic */ void accept(double d10) {
        w3.C();
        throw null;
    }

    @Override // j$.util.stream.m5
    public /* synthetic */ void accept(int i10) {
        w3.J();
        throw null;
    }

    @Override // j$.util.stream.m5
    public /* synthetic */ void accept(long j) {
        w3.K();
        throw null;
    }

    public final /* synthetic */ Consumer andThen(Consumer consumer) {
        return j$.com.android.tools.r8.a.c(this, consumer);
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ void c(long j) {
    }

    @Override // j$.util.stream.m5
    public final boolean e() {
        return this.f25296a;
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ void end() {
    }
}
