package j$.util.stream;

import j$.util.Spliterator;
import j$.util.function.IntConsumer$CC;
import java.util.function.Consumer;
import java.util.function.IntConsumer;
import java.util.function.IntPredicate;

/* JADX INFO: loaded from: classes2.dex */
public final class w8 extends z8 implements IntConsumer, j$.util.y0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25363e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ int f25364f;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ w8(Spliterator spliterator, int i10) {
        super(spliterator);
        this.f25364f = i10;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ w8(Spliterator spliterator, z8 z8Var, int i10) {
        super(spliterator, z8Var);
        this.f25364f = i10;
    }

    @Override // java.util.function.IntConsumer
    public final void accept(int i10) {
        this.f25418d = (this.f25418d + 1) & 63;
        this.f25363e = i10;
    }

    public final /* synthetic */ IntConsumer andThen(IntConsumer intConsumer) {
        return IntConsumer$CC.$default$andThen(this, intConsumer);
    }

    @Override // j$.util.stream.z8
    public final Spliterator b(Spliterator spliterator) {
        switch (this.f25364f) {
            case 0:
                return new w8((j$.util.y0) spliterator, this, 0);
            default:
                return new w8((j$.util.y0) spliterator, this, 1);
        }
    }

    @Override // j$.util.stream.z8, j$.util.Spliterator
    public final /* synthetic */ void forEachRemaining(Consumer consumer) {
        j$.util.e.b(this, consumer);
    }

    @Override // j$.util.e1
    public final void forEachRemaining(IntConsumer intConsumer) {
        while (tryAdvance(intConsumer)) {
        }
    }

    @Override // j$.util.e1
    public /* bridge */ /* synthetic */ boolean tryAdvance(Object obj) {
        switch (this.f25364f) {
            case 1:
                tryAdvance((IntConsumer) obj);
                return false;
            default:
                return tryAdvance((IntConsumer) obj);
        }
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ boolean tryAdvance(Consumer consumer) {
        return j$.util.e.g(this, consumer);
    }

    @Override // j$.util.y0
    public final boolean tryAdvance(IntConsumer intConsumer) {
        switch (this.f25364f) {
            case 0:
                boolean z10 = this.f25417c;
                Spliterator spliterator = this.f25415a;
                if (!z10) {
                    return ((j$.util.y0) spliterator).tryAdvance(intConsumer);
                }
                this.f25417c = false;
                boolean zTryAdvance = ((j$.util.y0) spliterator).tryAdvance((IntConsumer) this);
                if (zTryAdvance && a()) {
                    IntPredicate intPredicate = null;
                    intPredicate.test(this.f25363e);
                    throw null;
                }
                if (!zTryAdvance) {
                    return zTryAdvance;
                }
                intConsumer.accept(this.f25363e);
                return zTryAdvance;
            default:
                if (!this.f25417c || !a() || !((j$.util.y0) this.f25415a).tryAdvance((IntConsumer) this)) {
                    this.f25417c = false;
                    return false;
                }
                IntPredicate intPredicate2 = null;
                intPredicate2.test(this.f25363e);
                throw null;
        }
    }

    @Override // j$.util.stream.z8, j$.util.Spliterator
    public /* bridge */ /* synthetic */ Spliterator trySplit() {
        switch (this.f25364f) {
            case 1:
                return trySplit();
            default:
                return super.trySplit();
        }
    }

    @Override // j$.util.stream.z8, j$.util.Spliterator
    public /* bridge */ /* synthetic */ j$.util.e1 trySplit() {
        switch (this.f25364f) {
            case 1:
                return trySplit();
            default:
                return super.trySplit();
        }
    }

    @Override // j$.util.stream.z8, j$.util.Spliterator
    public j$.util.y0 trySplit() {
        switch (this.f25364f) {
            case 1:
                if (this.f25416b.get()) {
                    return null;
                }
                return (j$.util.y0) super.trySplit();
            default:
                return super.trySplit();
        }
    }
}
