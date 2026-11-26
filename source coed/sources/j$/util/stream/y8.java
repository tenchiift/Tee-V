package j$.util.stream;

import j$.util.Spliterator;
import java.util.function.Consumer;
import java.util.function.Predicate;

/* JADX INFO: loaded from: classes2.dex */
public final class y8 extends z8 implements Consumer {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Predicate f25384e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Object f25385f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ int f25386g;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y8(Spliterator spliterator, y8 y8Var, int i10) {
        super(spliterator, y8Var);
        this.f25386g = i10;
        this.f25384e = y8Var.f25384e;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y8(Spliterator spliterator, Predicate predicate, int i10) {
        super(spliterator);
        this.f25386g = i10;
        this.f25384e = predicate;
    }

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public final void n(Object obj) {
        this.f25418d = (this.f25418d + 1) & 63;
        this.f25385f = obj;
    }

    public final /* synthetic */ Consumer andThen(Consumer consumer) {
        return j$.com.android.tools.r8.a.c(this, consumer);
    }

    @Override // j$.util.stream.z8
    public final Spliterator b(Spliterator spliterator) {
        switch (this.f25386g) {
            case 0:
                return new y8(spliterator, this, 0);
            default:
                return new y8(spliterator, this, 1);
        }
    }

    @Override // j$.util.Spliterator
    public final boolean tryAdvance(Consumer consumer) {
        boolean zTryAdvance;
        boolean zTest;
        switch (this.f25386g) {
            case 0:
                boolean z10 = this.f25417c;
                Spliterator spliterator = this.f25415a;
                if (!z10) {
                    return spliterator.tryAdvance(consumer);
                }
                boolean z11 = false;
                this.f25417c = false;
                while (true) {
                    zTryAdvance = spliterator.tryAdvance(this);
                    if (!zTryAdvance || !a() || !this.f25384e.test(this.f25385f)) {
                        break;
                    }
                    z11 = true;
                }
                if (!zTryAdvance) {
                    return zTryAdvance;
                }
                if (z11) {
                    this.f25416b.set(true);
                }
                consumer.n(this.f25385f);
                return zTryAdvance;
            default:
                if (this.f25417c && a() && this.f25415a.tryAdvance(this)) {
                    zTest = this.f25384e.test(this.f25385f);
                    if (zTest) {
                        consumer.n(this.f25385f);
                        return true;
                    }
                } else {
                    zTest = true;
                }
                this.f25417c = false;
                if (!zTest) {
                    this.f25416b.set(true);
                }
                return false;
        }
    }

    @Override // j$.util.stream.z8, j$.util.Spliterator
    public Spliterator trySplit() {
        switch (this.f25386g) {
            case 1:
                if (this.f25416b.get()) {
                    return null;
                }
                return super.trySplit();
            default:
                return super.trySplit();
        }
    }
}
