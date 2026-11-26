package j$.util.stream;

import java.util.function.Consumer;
import java.util.function.DoubleConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class j7 implements j5 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25159a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ DoubleConsumer f25160b;

    public /* synthetic */ j7(DoubleConsumer doubleConsumer, int i10) {
        this.f25159a = i10;
        this.f25160b = doubleConsumer;
    }

    private final /* synthetic */ void a(long j) {
    }

    private final /* synthetic */ void b(long j) {
    }

    private final /* synthetic */ void f() {
    }

    private final /* synthetic */ void g() {
    }

    @Override // j$.util.stream.j5, java.util.function.DoubleConsumer
    public final void accept(double d10) {
        switch (this.f25159a) {
            case 0:
                this.f25160b.accept(d10);
                break;
            default:
                ((p6) this.f25160b).accept(d10);
                break;
        }
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ void accept(int i10) {
        switch (this.f25159a) {
            case 0:
                w3.J();
                throw null;
            default:
                w3.J();
                throw null;
        }
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ void accept(long j) {
        switch (this.f25159a) {
            case 0:
                w3.K();
                throw null;
            default:
                w3.K();
                throw null;
        }
    }

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public final /* bridge */ /* synthetic */ void n(Object obj) {
        switch (this.f25159a) {
            case 0:
                n((Double) obj);
                break;
            default:
                n((Double) obj);
                break;
        }
    }

    public final /* synthetic */ Consumer andThen(Consumer consumer) {
        switch (this.f25159a) {
            case 0:
                break;
        }
        return j$.com.android.tools.r8.a.c(this, consumer);
    }

    public final /* synthetic */ DoubleConsumer andThen(DoubleConsumer doubleConsumer) {
        switch (this.f25159a) {
            case 0:
                break;
        }
        return j$.com.android.tools.r8.a.d(this, doubleConsumer);
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ void c(long j) {
        int i10 = this.f25159a;
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ boolean e() {
        switch (this.f25159a) {
        }
        return false;
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ void end() {
        int i10 = this.f25159a;
    }

    @Override // j$.util.stream.j5
    public final /* synthetic */ void n(Double d10) {
        switch (this.f25159a) {
            case 0:
                w3.D(this, d10);
                break;
            default:
                w3.D(this, d10);
                break;
        }
    }
}
