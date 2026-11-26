package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import java.util.Comparator;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public final class n6 implements Spliterator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f25223a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f25224b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f25225c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f25226d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object[] f25227e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ w6 f25228f;

    public n6(w6 w6Var, int i10, int i11, int i12, int i13) {
        this.f25228f = w6Var;
        this.f25223a = i10;
        this.f25224b = i11;
        this.f25225c = i12;
        this.f25226d = i13;
        Object[][] objArr = w6Var.f25361f;
        this.f25227e = objArr == null ? w6Var.f25360e : objArr[i10];
    }

    @Override // j$.util.Spliterator
    public final int characteristics() {
        return 16464;
    }

    @Override // j$.util.Spliterator
    public final long estimateSize() {
        int i10 = this.f25223a;
        int i11 = this.f25226d;
        int i12 = this.f25224b;
        if (i10 == i12) {
            return ((long) i11) - ((long) this.f25225c);
        }
        long[] jArr = this.f25228f.f25063d;
        return ((jArr[i12] + ((long) i11)) - jArr[i10]) - ((long) this.f25225c);
    }

    @Override // j$.util.Spliterator
    public final void forEachRemaining(Consumer consumer) {
        w6 w6Var;
        Objects.requireNonNull(consumer);
        int i10 = this.f25223a;
        int i11 = this.f25226d;
        int i12 = this.f25224b;
        if (i10 < i12 || (i10 == i12 && this.f25225c < i11)) {
            int i13 = this.f25225c;
            while (true) {
                w6Var = this.f25228f;
                if (i10 >= i12) {
                    break;
                }
                Object[] objArr = w6Var.f25361f[i10];
                while (i13 < objArr.length) {
                    consumer.n(objArr[i13]);
                    i13++;
                }
                i10++;
                i13 = 0;
            }
            Object[] objArr2 = this.f25223a == i12 ? this.f25227e : w6Var.f25361f[i12];
            while (i13 < i11) {
                consumer.n(objArr2[i13]);
                i13++;
            }
            this.f25223a = i12;
            this.f25225c = i11;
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
        int i10 = this.f25223a;
        int i11 = this.f25224b;
        if (i10 >= i11 && (i10 != i11 || this.f25225c >= this.f25226d)) {
            return false;
        }
        Object[] objArr = this.f25227e;
        int i12 = this.f25225c;
        this.f25225c = i12 + 1;
        consumer.n(objArr[i12]);
        if (this.f25225c == this.f25227e.length) {
            this.f25225c = 0;
            int i13 = this.f25223a + 1;
            this.f25223a = i13;
            Object[][] objArr2 = this.f25228f.f25361f;
            if (objArr2 != null && i13 <= i11) {
                this.f25227e = objArr2[i13];
            }
        }
        return true;
    }

    @Override // j$.util.Spliterator
    public final Spliterator trySplit() {
        int i10 = this.f25223a;
        int i11 = this.f25224b;
        if (i10 < i11) {
            int i12 = i11 - 1;
            int i13 = this.f25225c;
            w6 w6Var = this.f25228f;
            n6 n6Var = new n6(w6Var, i10, i12, i13, w6Var.f25361f[i12].length);
            this.f25223a = i11;
            this.f25225c = 0;
            this.f25227e = w6Var.f25361f[i11];
            return n6Var;
        }
        if (i10 != i11) {
            return null;
        }
        int i14 = this.f25225c;
        int i15 = (this.f25226d - i14) / 2;
        if (i15 == 0) {
            return null;
        }
        Object[] objArr = this.f25227e;
        int i16 = i14 + i15;
        j$.util.t1.a(((Object[]) Objects.requireNonNull(objArr)).length, i14, i16);
        j$.util.k1 k1Var = new j$.util.k1(objArr, i14, i16, 1040);
        this.f25225c += i15;
        return k1Var;
    }
}
