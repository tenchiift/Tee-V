package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public final class d8 extends b7 {
    @Override // j$.util.stream.b7
    public final void d() {
        w6 w6Var = new w6();
        this.f25053h = w6Var;
        Objects.requireNonNull(w6Var);
        this.f25050e = this.f25047b.G0(new c8(w6Var, 0));
        this.f25051f = new j$.util.q(13, this);
    }

    @Override // j$.util.stream.b7
    public final b7 e(Spliterator spliterator) {
        return new d8(this.f25047b, spliterator, this.f25046a);
    }

    @Override // j$.util.Spliterator
    public final void forEachRemaining(Consumer consumer) {
        if (this.f25053h != null || this.f25054i) {
            while (tryAdvance(consumer)) {
            }
            return;
        }
        Objects.requireNonNull(consumer);
        c();
        Objects.requireNonNull(consumer);
        c8 c8Var = new c8(consumer, 1);
        this.f25047b.F0(this.f25049d, c8Var);
        this.f25054i = true;
    }

    @Override // j$.util.Spliterator
    public final boolean tryAdvance(Consumer consumer) {
        Object obj;
        Objects.requireNonNull(consumer);
        boolean zA = a();
        if (!zA) {
            return zA;
        }
        w6 w6Var = (w6) this.f25053h;
        long j = this.f25052g;
        if (w6Var.f25062c != 0) {
            if (j >= w6Var.count()) {
                throw new IndexOutOfBoundsException(Long.toString(j));
            }
            for (int i10 = 0; i10 <= w6Var.f25062c; i10++) {
                long j10 = w6Var.f25063d[i10];
                Object[] objArr = w6Var.f25361f[i10];
                if (j < ((long) objArr.length) + j10) {
                    obj = objArr[(int) (j - j10)];
                }
            }
            throw new IndexOutOfBoundsException(Long.toString(j));
        }
        if (j >= w6Var.f25061b) {
            throw new IndexOutOfBoundsException(Long.toString(j));
        }
        obj = w6Var.f25360e[(int) j];
        consumer.n(obj);
        return zA;
    }
}
