package j$.util.stream;

import j$.util.Objects;
import java.util.Comparator;
import java.util.function.DoubleConsumer;
import java.util.function.IntConsumer;
import java.util.function.LongConsumer;

/* JADX INFO: loaded from: classes2.dex */
public abstract class u6 implements j$.util.e1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f25315a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f25316b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f25317c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f25318d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f25319e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ v6 f25320f;

    public u6(v6 v6Var, int i10, int i11, int i12, int i13) {
        this.f25320f = v6Var;
        this.f25315a = i10;
        this.f25316b = i11;
        this.f25317c = i12;
        this.f25318d = i13;
        Object[] objArr = v6Var.f25340f;
        this.f25319e = objArr == null ? v6Var.f25339e : objArr[i10];
    }

    public abstract void a(int i10, Object obj, Object obj2);

    public abstract j$.util.e1 b(Object obj, int i10, int i11);

    public abstract j$.util.e1 c(int i10, int i11, int i12, int i13);

    @Override // j$.util.Spliterator
    public final int characteristics() {
        return 16464;
    }

    @Override // j$.util.Spliterator
    public final long estimateSize() {
        int i10 = this.f25315a;
        int i11 = this.f25318d;
        int i12 = this.f25316b;
        if (i10 == i12) {
            return ((long) i11) - ((long) this.f25317c);
        }
        long[] jArr = this.f25320f.f25063d;
        return ((jArr[i12] + ((long) i11)) - jArr[i10]) - ((long) this.f25317c);
    }

    @Override // j$.util.e1
    public final void forEachRemaining(Object obj) {
        v6 v6Var;
        Objects.requireNonNull(obj);
        int i10 = this.f25315a;
        int i11 = this.f25318d;
        int i12 = this.f25316b;
        if (i10 < i12 || (i10 == i12 && this.f25317c < i11)) {
            int i13 = this.f25317c;
            while (true) {
                v6Var = this.f25320f;
                if (i10 >= i12) {
                    break;
                }
                Object obj2 = v6Var.f25340f[i10];
                v6Var.p(obj2, i13, v6Var.q(obj2), obj);
                i10++;
                i13 = 0;
            }
            v6Var.p(this.f25315a == i12 ? this.f25319e : v6Var.f25340f[i12], i13, i11, obj);
            this.f25315a = i12;
            this.f25317c = i11;
        }
    }

    public /* bridge */ /* synthetic */ void forEachRemaining(DoubleConsumer doubleConsumer) {
        forEachRemaining((Object) doubleConsumer);
    }

    public /* bridge */ /* synthetic */ void forEachRemaining(IntConsumer intConsumer) {
        forEachRemaining((Object) intConsumer);
    }

    public /* bridge */ /* synthetic */ void forEachRemaining(LongConsumer longConsumer) {
        forEachRemaining((Object) longConsumer);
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

    @Override // j$.util.e1
    public final boolean tryAdvance(Object obj) {
        Objects.requireNonNull(obj);
        int i10 = this.f25315a;
        int i11 = this.f25316b;
        if (i10 >= i11 && (i10 != i11 || this.f25317c >= this.f25318d)) {
            return false;
        }
        Object obj2 = this.f25319e;
        int i12 = this.f25317c;
        this.f25317c = i12 + 1;
        a(i12, obj2, obj);
        int i13 = this.f25317c;
        Object obj3 = this.f25319e;
        v6 v6Var = this.f25320f;
        if (i13 == v6Var.q(obj3)) {
            this.f25317c = 0;
            int i14 = this.f25315a + 1;
            this.f25315a = i14;
            Object[] objArr = v6Var.f25340f;
            if (objArr != null && i14 <= i11) {
                this.f25319e = objArr[i14];
            }
        }
        return true;
    }

    public /* bridge */ /* synthetic */ boolean tryAdvance(DoubleConsumer doubleConsumer) {
        return tryAdvance((Object) doubleConsumer);
    }

    public /* bridge */ /* synthetic */ boolean tryAdvance(IntConsumer intConsumer) {
        return tryAdvance((Object) intConsumer);
    }

    public /* bridge */ /* synthetic */ boolean tryAdvance(LongConsumer longConsumer) {
        return tryAdvance((Object) longConsumer);
    }

    @Override // j$.util.e1, j$.util.Spliterator
    public /* bridge */ /* synthetic */ j$.util.b1 trySplit() {
        return (j$.util.b1) trySplit();
    }

    @Override // j$.util.Spliterator
    public final j$.util.e1 trySplit() {
        int i10 = this.f25315a;
        int i11 = this.f25316b;
        if (i10 < i11) {
            int i12 = i11 - 1;
            int i13 = this.f25317c;
            v6 v6Var = this.f25320f;
            j$.util.e1 e1VarC = c(i10, i12, i13, v6Var.q(v6Var.f25340f[i12]));
            this.f25315a = i11;
            this.f25317c = 0;
            this.f25319e = v6Var.f25340f[i11];
            return e1VarC;
        }
        if (i10 != i11) {
            return null;
        }
        int i14 = this.f25317c;
        int i15 = (this.f25318d - i14) / 2;
        if (i15 == 0) {
            return null;
        }
        j$.util.e1 e1VarB = b(this.f25319e, i14, i15);
        this.f25317c += i15;
        return e1VarB;
    }

    @Override // j$.util.e1, j$.util.Spliterator
    public /* bridge */ /* synthetic */ j$.util.v0 trySplit() {
        return (j$.util.v0) trySplit();
    }

    @Override // j$.util.e1, j$.util.Spliterator
    public /* bridge */ /* synthetic */ j$.util.y0 trySplit() {
        return (j$.util.y0) trySplit();
    }
}
