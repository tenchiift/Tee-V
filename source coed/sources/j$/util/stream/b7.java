package j$.util.stream;

import j$.util.Spliterator;
import java.util.Comparator;
import java.util.function.BooleanSupplier;
import java.util.function.Supplier;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b7 implements Spliterator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f25046a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a f25047b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Supplier f25048c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Spliterator f25049d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public m5 f25050e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public BooleanSupplier f25051f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f25052g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public c f25053h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f25054i;

    public b7(a aVar, Spliterator spliterator, boolean z10) {
        this.f25047b = aVar;
        this.f25048c = null;
        this.f25049d = spliterator;
        this.f25046a = z10;
    }

    public b7(a aVar, Supplier supplier, boolean z10) {
        this.f25047b = aVar;
        this.f25048c = supplier;
        this.f25049d = null;
        this.f25046a = z10;
    }

    public final boolean a() {
        c cVar = this.f25053h;
        if (cVar == null) {
            if (this.f25054i) {
                return false;
            }
            c();
            d();
            this.f25052g = 0L;
            this.f25050e.c(this.f25049d.getExactSizeIfKnown());
            return b();
        }
        long j = this.f25052g + 1;
        this.f25052g = j;
        boolean z10 = j < cVar.count();
        if (z10) {
            return z10;
        }
        this.f25052g = 0L;
        this.f25053h.clear();
        return b();
    }

    public final boolean b() {
        while (this.f25053h.count() == 0) {
            if (this.f25050e.e() || !this.f25051f.getAsBoolean()) {
                if (this.f25054i) {
                    return false;
                }
                this.f25050e.end();
                this.f25054i = true;
            }
        }
        return true;
    }

    public final void c() {
        if (this.f25049d == null) {
            this.f25049d = (Spliterator) this.f25048c.get();
            this.f25048c = null;
        }
    }

    @Override // j$.util.Spliterator
    public final int characteristics() {
        c();
        int i10 = this.f25047b.f25024m;
        int i11 = i10 & ((~i10) >> 1) & z6.j & z6.f25394f;
        return (i11 & 64) != 0 ? (i11 & (-16449)) | (this.f25049d.characteristics() & 16448) : i11;
    }

    public abstract void d();

    public abstract b7 e(Spliterator spliterator);

    @Override // j$.util.Spliterator
    public final long estimateSize() {
        c();
        return this.f25049d.estimateSize();
    }

    @Override // j$.util.Spliterator
    public final Comparator getComparator() {
        if (j$.util.e.e(this, 4)) {
            return null;
        }
        throw new IllegalStateException();
    }

    @Override // j$.util.Spliterator
    public final long getExactSizeIfKnown() {
        c();
        if (z6.SIZED.l(this.f25047b.f25024m)) {
            return this.f25049d.getExactSizeIfKnown();
        }
        return -1L;
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ boolean hasCharacteristics(int i10) {
        return j$.util.e.e(this, i10);
    }

    public final String toString() {
        return String.format("%s[%s]", getClass().getName(), this.f25049d);
    }

    @Override // j$.util.Spliterator
    public Spliterator trySplit() {
        if (!this.f25046a || this.f25053h != null || this.f25054i) {
            return null;
        }
        c();
        Spliterator spliteratorTrySplit = this.f25049d.trySplit();
        if (spliteratorTrySplit == null) {
            return null;
        }
        return e(spliteratorTrySplit);
    }
}
