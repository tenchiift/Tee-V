package j$.util.stream;

import j$.util.Spliterator;
import java.util.function.Consumer;
import java.util.function.DoubleConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class v7 extends y7 implements j$.util.v0, DoubleConsumer {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public double f25341f;

    @Override // java.util.function.DoubleConsumer
    public final void accept(double d10) {
        this.f25341f = d10;
    }

    public final /* synthetic */ DoubleConsumer andThen(DoubleConsumer doubleConsumer) {
        return j$.com.android.tools.r8.a.d(this, doubleConsumer);
    }

    @Override // j$.util.stream.b8
    public final Spliterator b(Spliterator spliterator) {
        return new v7((j$.util.v0) spliterator, this);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ void forEachRemaining(Consumer consumer) {
        j$.util.e.a(this, consumer);
    }

    @Override // j$.util.stream.y7
    public final void g(Object obj) {
        ((DoubleConsumer) obj).accept(this.f25341f);
    }

    @Override // j$.util.stream.y7
    public final f7 i(int i10) {
        return new c7(i10);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ boolean tryAdvance(Consumer consumer) {
        return j$.util.e.f(this, consumer);
    }
}
