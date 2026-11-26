package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import java.util.Comparator;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public final class z7 extends b8 implements Spliterator, Consumer {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Object f25414f;

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public final void n(Object obj) {
        this.f25414f = obj;
    }

    public final /* synthetic */ Consumer andThen(Consumer consumer) {
        return j$.com.android.tools.r8.a.c(this, consumer);
    }

    @Override // j$.util.stream.b8
    public final Spliterator b(Spliterator spliterator) {
        return new z7(spliterator, this);
    }

    @Override // j$.util.Spliterator
    public final void forEachRemaining(Consumer consumer) {
        Objects.requireNonNull(consumer);
        g7 g7Var = null;
        while (true) {
            a8 a8VarF = f();
            if (a8VarF == a8.NO_MORE) {
                return;
            }
            a8 a8Var = a8.MAYBE_MORE;
            Spliterator spliterator = this.f25055a;
            if (a8VarF != a8Var) {
                spliterator.forEachRemaining(consumer);
                return;
            }
            int i10 = this.f25057c;
            if (g7Var == null) {
                g7Var = new g7(i10);
            } else {
                g7Var.f25133a = 0;
            }
            long j = 0;
            while (spliterator.tryAdvance(g7Var)) {
                j++;
                if (j >= i10) {
                    break;
                }
            }
            if (j == 0) {
                return;
            }
            long jA = a(j);
            for (int i11 = 0; i11 < jA; i11++) {
                consumer.n(g7Var.f25123b[i11]);
            }
        }
    }

    @Override // j$.util.Spliterator
    public final Comparator getComparator() {
        throw new IllegalStateException();
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ long getExactSizeIfKnown() {
        return j$.util.e.d(this);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ boolean hasCharacteristics(int i10) {
        return j$.util.e.e(this, i10);
    }

    @Override // j$.util.Spliterator
    public final boolean tryAdvance(Consumer consumer) {
        Objects.requireNonNull(consumer);
        while (f() != a8.NO_MORE && this.f25055a.tryAdvance(this)) {
            if (a(1L) == 1) {
                consumer.n(this.f25414f);
                this.f25414f = null;
                return true;
            }
        }
        return false;
    }
}
