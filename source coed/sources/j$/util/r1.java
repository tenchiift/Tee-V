package j$.util;

import java.util.Iterator;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public class r1 implements Spliterator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final java.util.Collection f25005a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Iterator f25006b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f25007c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f25008d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25009e;

    public r1(int i10, java.util.Collection collection) {
        this.f25005a = collection;
        this.f25007c = i10 | 16448;
    }

    @Override // j$.util.Spliterator
    public final int characteristics() {
        return this.f25007c;
    }

    @Override // j$.util.Spliterator
    public final long estimateSize() {
        if (this.f25006b != null) {
            return this.f25008d;
        }
        this.f25006b = this.f25005a.iterator();
        long size = this.f25005a.size();
        this.f25008d = size;
        return size;
    }

    @Override // j$.util.Spliterator
    public final void forEachRemaining(Consumer consumer) {
        consumer.getClass();
        Iterator it = this.f25006b;
        if (it == null) {
            it = this.f25005a.iterator();
            this.f25006b = it;
            this.f25008d = this.f25005a.size();
        }
        e.q(it, consumer);
    }

    @Override // j$.util.Spliterator
    public java.util.Comparator getComparator() {
        if (e.e(this, 4)) {
            return null;
        }
        throw new IllegalStateException();
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ long getExactSizeIfKnown() {
        return e.d(this);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ boolean hasCharacteristics(int i10) {
        return e.e(this, i10);
    }

    @Override // j$.util.Spliterator
    public final boolean tryAdvance(Consumer consumer) {
        consumer.getClass();
        if (this.f25006b == null) {
            this.f25006b = this.f25005a.iterator();
            this.f25008d = this.f25005a.size();
        }
        if (!this.f25006b.hasNext()) {
            return false;
        }
        consumer.accept(this.f25006b.next());
        return true;
    }

    @Override // j$.util.Spliterator
    public final Spliterator trySplit() {
        long size;
        Iterator it = this.f25006b;
        if (it == null) {
            it = this.f25005a.iterator();
            this.f25006b = it;
            size = this.f25005a.size();
            this.f25008d = size;
        } else {
            size = this.f25008d;
        }
        if (size <= 1 || !it.hasNext()) {
            return null;
        }
        int i10 = this.f25009e + 1024;
        if (i10 > size) {
            i10 = (int) size;
        }
        if (i10 > 33554432) {
            i10 = 33554432;
        }
        Object[] objArr = new Object[i10];
        int i11 = 0;
        do {
            objArr[i11] = it.next();
            i11++;
            if (i11 >= i10) {
                break;
            }
        } while (it.hasNext());
        this.f25009e = i11;
        long j = this.f25008d;
        if (j != Long.MAX_VALUE) {
            this.f25008d = j - ((long) i11);
        }
        return new k1(objArr, 0, i11, this.f25007c);
    }
}
