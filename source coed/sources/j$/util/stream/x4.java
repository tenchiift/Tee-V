package j$.util.stream;

import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public abstract class x4 extends s4 implements r4 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f25372b;

    public /* synthetic */ void accept(double d10) {
        w3.C();
        throw null;
    }

    public /* synthetic */ void accept(int i10) {
        w3.J();
        throw null;
    }

    public /* synthetic */ void accept(long j) {
        w3.K();
        throw null;
    }

    public final /* synthetic */ Consumer andThen(Consumer consumer) {
        return j$.com.android.tools.r8.a.c(this, consumer);
    }

    @Override // j$.util.stream.m5
    public final void c(long j) {
        this.f25372b = 0L;
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ boolean e() {
        return false;
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ void end() {
    }
}
