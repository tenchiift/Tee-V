package j$.util.stream;

import j$.util.Spliterator;
import java.util.function.Consumer;
import java.util.function.DoubleConsumer;
import java.util.function.DoublePredicate;

/* JADX INFO: loaded from: classes2.dex */
public final class v8 extends z8 implements DoubleConsumer, j$.util.v0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public double f25342e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ int f25343f;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ v8(Spliterator spliterator, int i10) {
        super(spliterator);
        this.f25343f = i10;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ v8(Spliterator spliterator, z8 z8Var, int i10) {
        super(spliterator, z8Var);
        this.f25343f = i10;
    }

    @Override // java.util.function.DoubleConsumer
    public final void accept(double d10) {
        this.f25418d = (this.f25418d + 1) & 63;
        this.f25342e = d10;
    }

    public final /* synthetic */ DoubleConsumer andThen(DoubleConsumer doubleConsumer) {
        return j$.com.android.tools.r8.a.d(this, doubleConsumer);
    }

    @Override // j$.util.stream.z8
    public final Spliterator b(Spliterator spliterator) {
        switch (this.f25343f) {
            case 0:
                return new v8((j$.util.v0) spliterator, this, 0);
            default:
                return new v8((j$.util.v0) spliterator, this, 1);
        }
    }

    @Override // j$.util.stream.z8, j$.util.Spliterator
    public final /* synthetic */ void forEachRemaining(Consumer consumer) {
        j$.util.e.a(this, consumer);
    }

    @Override // j$.util.e1
    public final void forEachRemaining(DoubleConsumer doubleConsumer) {
        while (tryAdvance(doubleConsumer)) {
        }
    }

    @Override // j$.util.e1
    public /* bridge */ /* synthetic */ boolean tryAdvance(Object obj) {
        switch (this.f25343f) {
            case 1:
                tryAdvance((DoubleConsumer) obj);
                return false;
            default:
                return tryAdvance((DoubleConsumer) obj);
        }
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ boolean tryAdvance(Consumer consumer) {
        return j$.util.e.f(this, consumer);
    }

    @Override // j$.util.v0
    public final boolean tryAdvance(DoubleConsumer doubleConsumer) {
        switch (this.f25343f) {
            case 0:
                boolean z10 = this.f25417c;
                Spliterator spliterator = this.f25415a;
                if (!z10) {
                    return ((j$.util.v0) spliterator).tryAdvance(doubleConsumer);
                }
                this.f25417c = false;
                boolean zTryAdvance = ((j$.util.v0) spliterator).tryAdvance((DoubleConsumer) this);
                if (zTryAdvance && a()) {
                    DoublePredicate doublePredicate = null;
                    doublePredicate.test(this.f25342e);
                    throw null;
                }
                if (!zTryAdvance) {
                    return zTryAdvance;
                }
                doubleConsumer.accept(this.f25342e);
                return zTryAdvance;
            default:
                if (!this.f25417c || !a() || !((j$.util.v0) this.f25415a).tryAdvance((DoubleConsumer) this)) {
                    this.f25417c = false;
                    return false;
                }
                DoublePredicate doublePredicate2 = null;
                doublePredicate2.test(this.f25342e);
                throw null;
        }
    }

    @Override // j$.util.stream.z8, j$.util.Spliterator
    public /* bridge */ /* synthetic */ Spliterator trySplit() {
        switch (this.f25343f) {
            case 1:
                return trySplit();
            default:
                return super.trySplit();
        }
    }

    @Override // j$.util.stream.z8, j$.util.Spliterator
    public /* bridge */ /* synthetic */ j$.util.e1 trySplit() {
        switch (this.f25343f) {
            case 1:
                return trySplit();
            default:
                return super.trySplit();
        }
    }

    @Override // j$.util.stream.z8, j$.util.Spliterator
    public j$.util.v0 trySplit() {
        switch (this.f25343f) {
            case 1:
                if (this.f25416b.get()) {
                    return null;
                }
                return (j$.util.v0) super.trySplit();
            default:
                return super.trySplit();
        }
    }
}
