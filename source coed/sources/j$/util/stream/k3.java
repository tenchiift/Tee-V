package j$.util.stream;

import j$.util.Spliterator;
import java.util.ArrayDeque;
import java.util.Comparator;
import java.util.Deque;

/* JADX INFO: loaded from: classes2.dex */
public abstract class k3 implements Spliterator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public h2 f25170a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f25171b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Spliterator f25172c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Spliterator f25173d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Deque f25174e;

    public k3(h2 h2Var) {
        this.f25170a = h2Var;
    }

    public static h2 a(Deque deque) {
        while (true) {
            ArrayDeque arrayDeque = (ArrayDeque) deque;
            h2 h2Var = (h2) arrayDeque.pollFirst();
            if (h2Var == null) {
                return null;
            }
            if (h2Var.o() != 0) {
                for (int iO = h2Var.o() - 1; iO >= 0; iO--) {
                    arrayDeque.addFirst(h2Var.a(iO));
                }
            } else if (h2Var.count() > 0) {
                return h2Var;
            }
        }
    }

    public final Deque b() {
        ArrayDeque arrayDeque = new ArrayDeque(8);
        int iO = this.f25170a.o();
        while (true) {
            iO--;
            if (iO < this.f25171b) {
                return arrayDeque;
            }
            arrayDeque.addFirst(this.f25170a.a(iO));
        }
    }

    public final boolean c() {
        if (this.f25170a == null) {
            return false;
        }
        if (this.f25173d != null) {
            return true;
        }
        Spliterator spliterator = this.f25172c;
        if (spliterator != null) {
            this.f25173d = spliterator;
            return true;
        }
        Deque dequeB = b();
        this.f25174e = dequeB;
        h2 h2VarA = a(dequeB);
        if (h2VarA != null) {
            this.f25173d = h2VarA.spliterator();
            return true;
        }
        this.f25170a = null;
        return false;
    }

    @Override // j$.util.Spliterator
    public final int characteristics() {
        return 64;
    }

    @Override // j$.util.Spliterator
    public final long estimateSize() {
        long jCount = 0;
        if (this.f25170a == null) {
            return 0L;
        }
        Spliterator spliterator = this.f25172c;
        if (spliterator != null) {
            return spliterator.estimateSize();
        }
        for (int i10 = this.f25171b; i10 < this.f25170a.o(); i10++) {
            jCount += this.f25170a.a(i10).count();
        }
        return jCount;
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
    public final Spliterator trySplit() {
        h2 h2Var = this.f25170a;
        if (h2Var == null || this.f25173d != null) {
            return null;
        }
        Spliterator spliterator = this.f25172c;
        if (spliterator != null) {
            return spliterator.trySplit();
        }
        if (this.f25171b < h2Var.o() - 1) {
            h2 h2Var2 = this.f25170a;
            int i10 = this.f25171b;
            this.f25171b = i10 + 1;
            return h2Var2.a(i10).spliterator();
        }
        h2 h2VarA = this.f25170a.a(this.f25171b);
        this.f25170a = h2VarA;
        if (h2VarA.o() == 0) {
            Spliterator spliterator2 = this.f25170a.spliterator();
            this.f25172c = spliterator2;
            return spliterator2.trySplit();
        }
        h2 h2Var3 = this.f25170a;
        this.f25171b = 1;
        return h2Var3.a(0).spliterator();
    }

    @Override // j$.util.Spliterator
    public /* bridge */ /* synthetic */ j$.util.b1 trySplit() {
        return (j$.util.b1) trySplit();
    }

    @Override // j$.util.Spliterator
    public /* bridge */ /* synthetic */ j$.util.e1 trySplit() {
        return (j$.util.e1) trySplit();
    }

    @Override // j$.util.Spliterator
    public /* bridge */ /* synthetic */ j$.util.v0 trySplit() {
        return (j$.util.v0) trySplit();
    }

    @Override // j$.util.Spliterator
    public /* bridge */ /* synthetic */ j$.util.y0 trySplit() {
        return (j$.util.y0) trySplit();
    }
}
