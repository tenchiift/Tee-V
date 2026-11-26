package j$.util.stream;

import j$.util.Spliterator;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public abstract class r0 implements g8, h8 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f25266a;

    public r0(boolean z10) {
        this.f25266a = z10;
    }

    public final void a(w3 w3Var, Spliterator spliterator) {
        if (this.f25266a) {
            new s0(w3Var, spliterator, this).invoke();
        } else {
            new t0(w3Var, spliterator, w3Var.G0(this)).invoke();
        }
    }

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
    public final /* synthetic */ void c(long j) {
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ boolean e() {
        return false;
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ void end() {
    }

    @Override // j$.util.stream.g8
    public final int v() {
        if (this.f25266a) {
            return 0;
        }
        return z6.f25405r;
    }
}
