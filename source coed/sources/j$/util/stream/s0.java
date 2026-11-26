package j$.util.stream;

import j$.util.Spliterator;
import j$.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CountedCompleter;

/* JADX INFO: loaded from: classes2.dex */
public final class s0 extends CountedCompleter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final w3 f25273a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Spliterator f25274b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f25275c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ConcurrentHashMap f25276d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final r0 f25277e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final s0 f25278f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public h2 f25279g;

    public s0(s0 s0Var, Spliterator spliterator, s0 s0Var2) {
        super(s0Var);
        this.f25273a = s0Var.f25273a;
        this.f25274b = spliterator;
        this.f25275c = s0Var.f25275c;
        this.f25276d = s0Var.f25276d;
        this.f25277e = s0Var.f25277e;
        this.f25278f = s0Var2;
    }

    public s0(w3 w3Var, Spliterator spliterator, r0 r0Var) {
        super(null);
        this.f25273a = w3Var;
        this.f25274b = spliterator;
        this.f25275c = d.e(spliterator.estimateSize());
        this.f25276d = new ConcurrentHashMap(Math.max(16, d.f25076g << 1));
        this.f25277e = r0Var;
        this.f25278f = null;
    }

    @Override // java.util.concurrent.CountedCompleter
    public final void compute() {
        Spliterator spliteratorTrySplit;
        Spliterator spliterator = this.f25274b;
        long j = this.f25275c;
        boolean z10 = false;
        s0 s0Var = this;
        while (spliterator.estimateSize() > j && (spliteratorTrySplit = spliterator.trySplit()) != null) {
            s0 s0Var2 = new s0(s0Var, spliteratorTrySplit, s0Var.f25278f);
            s0 s0Var3 = new s0(s0Var, spliterator, s0Var2);
            s0Var.addToPendingCount(1);
            s0Var3.addToPendingCount(1);
            s0Var.f25276d.put(s0Var2, s0Var3);
            if (s0Var.f25278f != null) {
                s0Var2.addToPendingCount(1);
                if (s0Var.f25276d.replace(s0Var.f25278f, s0Var, s0Var2)) {
                    s0Var.addToPendingCount(-1);
                } else {
                    s0Var2.addToPendingCount(-1);
                }
            }
            if (z10) {
                spliterator = spliteratorTrySplit;
                s0Var = s0Var2;
                s0Var2 = s0Var3;
            } else {
                s0Var = s0Var3;
            }
            z10 = !z10;
            s0Var2.fork();
        }
        if (s0Var.getPendingCount() > 0) {
            q qVar = new q(11);
            w3 w3Var = s0Var.f25273a;
            z1 z1VarB0 = w3Var.B0(w3Var.k0(spliterator), qVar);
            s0Var.f25273a.F0(spliterator, z1VarB0);
            s0Var.f25279g = z1VarB0.build();
            s0Var.f25274b = null;
        }
        s0Var.tryComplete();
    }

    @Override // java.util.concurrent.CountedCompleter
    public final void onCompletion(CountedCompleter countedCompleter) {
        h2 h2Var = this.f25279g;
        if (h2Var != null) {
            h2Var.forEach(this.f25277e);
            this.f25279g = null;
        } else {
            Spliterator spliterator = this.f25274b;
            if (spliterator != null) {
                this.f25273a.F0(spliterator, this.f25277e);
                this.f25274b = null;
            }
        }
        s0 s0Var = (s0) this.f25276d.remove(this);
        if (s0Var != null) {
            s0Var.tryComplete();
        }
    }
}
