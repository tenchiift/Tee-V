package j$.util.stream;

import j$.util.Spliterator;
import java.util.concurrent.CountedCompleter;
import java.util.concurrent.ForkJoinPool;

/* JADX INFO: loaded from: classes2.dex */
public abstract class d extends CountedCompleter {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final int f25076g = ForkJoinPool.getCommonPoolParallelism() << 2;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final w3 f25077a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Spliterator f25078b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f25079c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public d f25080d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public d f25081e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Object f25082f;

    public d(d dVar, Spliterator spliterator) {
        super(dVar);
        this.f25078b = spliterator;
        this.f25077a = dVar.f25077a;
        this.f25079c = dVar.f25079c;
    }

    public d(w3 w3Var, Spliterator spliterator) {
        super(null);
        this.f25077a = w3Var;
        this.f25078b = spliterator;
        this.f25079c = 0L;
    }

    public static long e(long j) {
        long j10 = j / ((long) f25076g);
        if (j10 > 0) {
            return j10;
        }
        return 1L;
    }

    public abstract Object a();

    public final boolean b() {
        return ((d) getCompleter()) == null;
    }

    public abstract d c(Spliterator spliterator);

    @Override // java.util.concurrent.CountedCompleter
    public void compute() {
        Spliterator spliteratorTrySplit;
        Spliterator spliterator = this.f25078b;
        long jEstimateSize = spliterator.estimateSize();
        long jE = this.f25079c;
        if (jE == 0) {
            jE = e(jEstimateSize);
            this.f25079c = jE;
        }
        boolean z10 = false;
        d dVar = this;
        while (jEstimateSize > jE && (spliteratorTrySplit = spliterator.trySplit()) != null) {
            d dVarC = dVar.c(spliteratorTrySplit);
            dVar.f25080d = dVarC;
            d dVarC2 = dVar.c(spliterator);
            dVar.f25081e = dVarC2;
            dVar.setPendingCount(1);
            if (z10) {
                spliterator = spliteratorTrySplit;
                dVar = dVarC;
                dVarC = dVarC2;
            } else {
                dVar = dVarC2;
            }
            z10 = !z10;
            dVarC.fork();
            jEstimateSize = spliterator.estimateSize();
        }
        dVar.d(dVar.a());
        dVar.tryComplete();
    }

    public void d(Object obj) {
        this.f25082f = obj;
    }

    @Override // java.util.concurrent.CountedCompleter, java.util.concurrent.ForkJoinTask
    public Object getRawResult() {
        return this.f25082f;
    }

    @Override // java.util.concurrent.CountedCompleter
    public void onCompletion(CountedCompleter countedCompleter) {
        this.f25078b = null;
        this.f25081e = null;
        this.f25080d = null;
    }

    @Override // java.util.concurrent.CountedCompleter, java.util.concurrent.ForkJoinTask
    public final void setRawResult(Object obj) {
        if (obj != null) {
            throw new IllegalStateException();
        }
    }
}
