package j$.util.stream;

import j$.util.Spliterator;
import java.util.function.Consumer;
import java.util.function.LongConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class x7 extends y7 implements j$.util.b1, LongConsumer {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f25375f;

    @Override // java.util.function.LongConsumer
    public final void accept(long j) {
        this.f25375f = j;
    }

    public final /* synthetic */ LongConsumer andThen(LongConsumer longConsumer) {
        return j$.com.android.tools.r8.a.e(this, longConsumer);
    }

    @Override // j$.util.stream.b8
    public final Spliterator b(Spliterator spliterator) {
        return new x7((j$.util.b1) spliterator, this);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ void forEachRemaining(Consumer consumer) {
        j$.util.e.c(this, consumer);
    }

    @Override // j$.util.stream.y7
    public final void g(Object obj) {
        ((LongConsumer) obj).accept(this.f25375f);
    }

    @Override // j$.util.stream.y7
    public final f7 i(int i10) {
        return new e7(i10);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ boolean tryAdvance(Consumer consumer) {
        return j$.util.e.h(this, consumer);
    }
}
