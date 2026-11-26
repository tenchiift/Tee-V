package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import java.util.function.IntFunction;
import java.util.function.Supplier;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends w3 implements g {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final a f25020h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final a f25021i;
    public final int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final a f25022k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f25023l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f25024m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Spliterator f25025n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f25026o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final boolean f25027p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Runnable f25028q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f25029r;

    public a(Spliterator spliterator, int i10, boolean z10) {
        this.f25021i = null;
        this.f25025n = spliterator;
        this.f25020h = this;
        int i11 = z6.f25395g & i10;
        this.j = i11;
        this.f25024m = (~(i11 << 1)) & z6.f25399l;
        this.f25023l = 0;
        this.f25029r = z10;
    }

    public a(a aVar, int i10) {
        if (aVar.f25026o) {
            throw new IllegalStateException("stream has already been operated upon or closed");
        }
        aVar.f25026o = true;
        aVar.f25022k = this;
        this.f25021i = aVar;
        this.j = z6.f25396h & i10;
        this.f25024m = z6.i(i10, aVar.f25024m);
        a aVar2 = aVar.f25020h;
        this.f25020h = aVar2;
        if (P0()) {
            aVar2.f25027p = true;
        }
        this.f25023l = aVar.f25023l + 1;
    }

    @Override // j$.util.stream.w3
    public final m5 F0(Spliterator spliterator, m5 m5Var) {
        f0(spliterator, G0((m5) Objects.requireNonNull(m5Var)));
        return m5Var;
    }

    @Override // j$.util.stream.w3
    public final m5 G0(m5 m5Var) {
        Objects.requireNonNull(m5Var);
        for (a aVar = this; aVar.f25023l > 0; aVar = aVar.f25021i) {
            m5Var = aVar.Q0(aVar.f25021i.f25024m, m5Var);
        }
        return m5Var;
    }

    @Override // j$.util.stream.w3
    public final Spliterator H0(Spliterator spliterator) {
        return this.f25023l == 0 ? spliterator : T0(this, new j$.util.q(3, spliterator), this.f25020h.f25029r);
    }

    public final Object I0(g8 g8Var) {
        if (this.f25026o) {
            throw new IllegalStateException("stream has already been operated upon or closed");
        }
        this.f25026o = true;
        return this.f25020h.f25029r ? g8Var.i(this, R0(g8Var.v())) : g8Var.f(this, R0(g8Var.v()));
    }

    public final h2 J0(IntFunction intFunction) {
        if (this.f25026o) {
            throw new IllegalStateException("stream has already been operated upon or closed");
        }
        this.f25026o = true;
        if (!this.f25020h.f25029r || this.f25021i == null || !P0()) {
            return j0(R0(0), true, intFunction);
        }
        this.f25023l = 0;
        a aVar = this.f25021i;
        return N0(aVar, aVar.R0(0), intFunction);
    }

    public abstract h2 K0(a aVar, Spliterator spliterator, boolean z10, IntFunction intFunction);

    public abstract boolean L0(Spliterator spliterator, m5 m5Var);

    public abstract a7 M0();

    public h2 N0(w3 w3Var, Spliterator spliterator, IntFunction intFunction) {
        throw new UnsupportedOperationException("Parallel evaluation is not supported");
    }

    public Spliterator O0(a aVar, Spliterator spliterator) {
        return N0(aVar, spliterator, new j$.time.format.b(8)).spliterator();
    }

    public abstract boolean P0();

    public abstract m5 Q0(int i10, m5 m5Var);

    public final Spliterator R0(int i10) {
        int i11;
        int i12;
        a aVar = this.f25020h;
        Spliterator spliteratorO0 = aVar.f25025n;
        if (spliteratorO0 == null) {
            throw new IllegalStateException("source already consumed or closed");
        }
        aVar.f25025n = null;
        if (aVar.f25029r && aVar.f25027p) {
            a aVar2 = aVar.f25022k;
            int i13 = 1;
            while (aVar != this) {
                int i14 = aVar2.j;
                if (aVar2.P0()) {
                    if (z6.SHORT_CIRCUIT.l(i14)) {
                        i14 &= ~z6.u;
                    }
                    spliteratorO0 = aVar2.O0(aVar, spliteratorO0);
                    if (spliteratorO0.hasCharacteristics(64)) {
                        i11 = (~z6.f25407t) & i14;
                        i12 = z6.f25406s;
                    } else {
                        i11 = (~z6.f25406s) & i14;
                        i12 = z6.f25407t;
                    }
                    i14 = i11 | i12;
                    i13 = 0;
                }
                int i15 = i13 + 1;
                aVar2.f25023l = i13;
                aVar2.f25024m = z6.i(i14, aVar.f25024m);
                a aVar3 = aVar2;
                aVar2 = aVar2.f25022k;
                aVar = aVar3;
                i13 = i15;
            }
        }
        if (i10 != 0) {
            this.f25024m = z6.i(i10, this.f25024m);
        }
        return spliteratorO0;
    }

    public final Spliterator S0() {
        a aVar = this.f25020h;
        if (this != aVar) {
            throw new IllegalStateException();
        }
        if (this.f25026o) {
            throw new IllegalStateException("stream has already been operated upon or closed");
        }
        this.f25026o = true;
        Spliterator spliterator = aVar.f25025n;
        if (spliterator == null) {
            throw new IllegalStateException("source already consumed or closed");
        }
        aVar.f25025n = null;
        return spliterator;
    }

    public abstract Spliterator T0(a aVar, Supplier supplier, boolean z10);

    @Override // java.lang.AutoCloseable
    public final void close() {
        this.f25026o = true;
        this.f25025n = null;
        a aVar = this.f25020h;
        Runnable runnable = aVar.f25028q;
        if (runnable != null) {
            aVar.f25028q = null;
            runnable.run();
        }
    }

    @Override // j$.util.stream.w3
    public final void f0(Spliterator spliterator, m5 m5Var) {
        Objects.requireNonNull(m5Var);
        if (z6.SHORT_CIRCUIT.l(this.f25024m)) {
            g0(spliterator, m5Var);
            return;
        }
        m5Var.c(spliterator.getExactSizeIfKnown());
        spliterator.forEachRemaining(m5Var);
        m5Var.end();
    }

    @Override // j$.util.stream.w3
    public final boolean g0(Spliterator spliterator, m5 m5Var) {
        a aVar = this;
        while (aVar.f25023l > 0) {
            aVar = aVar.f25021i;
        }
        m5Var.c(spliterator.getExactSizeIfKnown());
        boolean zL0 = aVar.L0(spliterator, m5Var);
        m5Var.end();
        return zL0;
    }

    @Override // j$.util.stream.g
    public final boolean isParallel() {
        return this.f25020h.f25029r;
    }

    @Override // j$.util.stream.w3
    public final h2 j0(Spliterator spliterator, boolean z10, IntFunction intFunction) {
        if (this.f25020h.f25029r) {
            return K0(this, spliterator, z10, intFunction);
        }
        z1 z1VarB0 = B0(k0(spliterator), intFunction);
        F0(spliterator, z1VarB0);
        return z1VarB0.build();
    }

    @Override // j$.util.stream.w3
    public final long k0(Spliterator spliterator) {
        if (z6.SIZED.l(this.f25024m)) {
            return spliterator.getExactSizeIfKnown();
        }
        return -1L;
    }

    @Override // j$.util.stream.g
    public final g onClose(Runnable runnable) {
        if (this.f25026o) {
            throw new IllegalStateException("stream has already been operated upon or closed");
        }
        Objects.requireNonNull(runnable);
        a aVar = this.f25020h;
        Runnable runnable2 = aVar.f25028q;
        if (runnable2 != null) {
            runnable = new e8(runnable2, runnable);
        }
        aVar.f25028q = runnable;
        return this;
    }

    @Override // j$.util.stream.g
    public final g parallel() {
        this.f25020h.f25029r = true;
        return this;
    }

    @Override // j$.util.stream.g
    public final g sequential() {
        this.f25020h.f25029r = false;
        return this;
    }

    @Override // j$.util.stream.g
    public Spliterator spliterator() {
        if (this.f25026o) {
            throw new IllegalStateException("stream has already been operated upon or closed");
        }
        this.f25026o = true;
        a aVar = this.f25020h;
        if (this != aVar) {
            return T0(this, new j$.util.q(2, this), aVar.f25029r);
        }
        Spliterator spliterator = aVar.f25025n;
        if (spliterator == null) {
            throw new IllegalStateException("source already consumed or closed");
        }
        aVar.f25025n = null;
        return spliterator;
    }
}
