package j$.util.stream;

import j$.util.Spliterator;
import java.util.concurrent.CountedCompleter;

/* JADX INFO: loaded from: classes2.dex */
public final class t0 extends CountedCompleter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Spliterator f25292a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final m5 f25293b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final w3 f25294c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f25295d;

    public t0(t0 t0Var, Spliterator spliterator) {
        super(t0Var);
        this.f25292a = spliterator;
        this.f25293b = t0Var.f25293b;
        this.f25295d = t0Var.f25295d;
        this.f25294c = t0Var.f25294c;
    }

    public t0(w3 w3Var, Spliterator spliterator, m5 m5Var) {
        super(null);
        this.f25293b = m5Var;
        this.f25294c = w3Var;
        this.f25292a = spliterator;
        this.f25295d = 0L;
    }

    @Override // java.util.concurrent.CountedCompleter
    public final void compute() {
        Spliterator spliteratorTrySplit;
        Spliterator spliterator = this.f25292a;
        long jEstimateSize = spliterator.estimateSize();
        long jE = this.f25295d;
        if (jE == 0) {
            jE = d.e(jEstimateSize);
            this.f25295d = jE;
        }
        boolean zL = z6.SHORT_CIRCUIT.l(((a) this.f25294c).f25024m);
        m5 m5Var = this.f25293b;
        boolean z10 = false;
        t0 t0Var = this;
        while (true) {
            if (zL && m5Var.e()) {
                break;
            }
            if (jEstimateSize <= jE || (spliteratorTrySplit = spliterator.trySplit()) == null) {
                t0Var.f25294c.f0(spliterator, m5Var);
                break;
            }
            t0 t0Var2 = new t0(t0Var, spliteratorTrySplit);
            t0Var.addToPendingCount(1);
            if (z10) {
                spliterator = spliteratorTrySplit;
            } else {
                t0 t0Var3 = t0Var;
                t0Var = t0Var2;
                t0Var2 = t0Var3;
            }
            z10 = !z10;
            t0Var.fork();
            t0Var = t0Var2;
            jEstimateSize = spliterator.estimateSize();
        }
        t0Var.f25292a = null;
        t0Var.propagateCompletion();
    }
}
