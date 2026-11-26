package j$.util.stream;

import j$.util.Spliterator;
import java.util.function.Consumer;
import java.util.function.LongConsumer;
import java.util.function.LongPredicate;

/* JADX INFO: loaded from: classes2.dex */
public final class x8 extends z8 implements LongConsumer, j$.util.b1 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f25376e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ int f25377f;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ x8(Spliterator spliterator, int i10) {
        super(spliterator);
        this.f25377f = i10;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ x8(Spliterator spliterator, z8 z8Var, int i10) {
        super(spliterator, z8Var);
        this.f25377f = i10;
    }

    @Override // java.util.function.LongConsumer
    public final void accept(long j) {
        this.f25418d = (this.f25418d + 1) & 63;
        this.f25376e = j;
    }

    public final /* synthetic */ LongConsumer andThen(LongConsumer longConsumer) {
        return j$.com.android.tools.r8.a.e(this, longConsumer);
    }

    @Override // j$.util.stream.z8
    public final Spliterator b(Spliterator spliterator) {
        switch (this.f25377f) {
            case 0:
                return new x8((j$.util.b1) spliterator, this, 0);
            default:
                return new x8((j$.util.b1) spliterator, this, 1);
        }
    }

    @Override // j$.util.stream.z8, j$.util.Spliterator
    public final /* synthetic */ void forEachRemaining(Consumer consumer) {
        j$.util.e.c(this, consumer);
    }

    @Override // j$.util.e1
    public final void forEachRemaining(LongConsumer longConsumer) {
        while (tryAdvance(longConsumer)) {
        }
    }

    @Override // j$.util.e1
    public /* bridge */ /* synthetic */ boolean tryAdvance(Object obj) {
        switch (this.f25377f) {
            case 1:
                tryAdvance((LongConsumer) obj);
                return false;
            default:
                return tryAdvance((LongConsumer) obj);
        }
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ boolean tryAdvance(Consumer consumer) {
        return j$.util.e.h(this, consumer);
    }

    @Override // j$.util.b1
    public final boolean tryAdvance(LongConsumer longConsumer) {
        switch (this.f25377f) {
            case 0:
                boolean z10 = this.f25417c;
                Spliterator spliterator = this.f25415a;
                if (!z10) {
                    return ((j$.util.b1) spliterator).tryAdvance(longConsumer);
                }
                this.f25417c = false;
                boolean zTryAdvance = ((j$.util.b1) spliterator).tryAdvance((LongConsumer) this);
                if (zTryAdvance && a()) {
                    LongPredicate longPredicate = null;
                    longPredicate.test(this.f25376e);
                    throw null;
                }
                if (!zTryAdvance) {
                    return zTryAdvance;
                }
                longConsumer.accept(this.f25376e);
                return zTryAdvance;
            default:
                if (!this.f25417c || !a() || !((j$.util.b1) this.f25415a).tryAdvance((LongConsumer) this)) {
                    this.f25417c = false;
                    return false;
                }
                LongPredicate longPredicate2 = null;
                longPredicate2.test(this.f25376e);
                throw null;
        }
    }

    @Override // j$.util.stream.z8, j$.util.Spliterator
    public /* bridge */ /* synthetic */ Spliterator trySplit() {
        switch (this.f25377f) {
            case 1:
                return trySplit();
            default:
                return super.trySplit();
        }
    }

    @Override // j$.util.stream.z8, j$.util.Spliterator
    public j$.util.b1 trySplit() {
        switch (this.f25377f) {
            case 1:
                if (this.f25416b.get()) {
                    return null;
                }
                return (j$.util.b1) super.trySplit();
            default:
                return super.trySplit();
        }
    }

    @Override // j$.util.stream.z8, j$.util.Spliterator
    public /* bridge */ /* synthetic */ j$.util.e1 trySplit() {
        switch (this.f25377f) {
            case 1:
                return trySplit();
            default:
                return super.trySplit();
        }
    }
}
