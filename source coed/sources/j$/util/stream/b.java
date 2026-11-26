package j$.util.stream;

import j$.util.Spliterator;
import java.util.concurrent.CountedCompleter;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b extends d {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AtomicReference f25040h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public volatile boolean f25041i;

    public b(b bVar, Spliterator spliterator) {
        super(bVar, spliterator);
        this.f25040h = bVar.f25040h;
    }

    public b(w3 w3Var, Spliterator spliterator) {
        super(w3Var, spliterator);
        this.f25040h = new AtomicReference(null);
    }

    @Override // j$.util.stream.d, java.util.concurrent.CountedCompleter
    public final void compute() {
        Object objH;
        Spliterator spliteratorTrySplit;
        Spliterator spliterator = this.f25078b;
        long jEstimateSize = spliterator.estimateSize();
        long jE = this.f25079c;
        if (jE == 0) {
            jE = d.e(jEstimateSize);
            this.f25079c = jE;
        }
        AtomicReference atomicReference = this.f25040h;
        boolean z10 = false;
        b bVar = this;
        while (true) {
            objH = atomicReference.get();
            if (objH != null) {
                break;
            }
            boolean z11 = bVar.f25041i;
            if (!z11) {
                CountedCompleter<?> completer = bVar.getCompleter();
                while (true) {
                    b bVar2 = (b) ((d) completer);
                    if (z11 || bVar2 == null) {
                        break;
                    }
                    z11 = bVar2.f25041i;
                    completer = bVar2.getCompleter();
                }
            }
            if (z11) {
                objH = bVar.h();
                break;
            }
            if (jEstimateSize <= jE || (spliteratorTrySplit = spliterator.trySplit()) == null) {
                objH = bVar.a();
                break;
            }
            b bVar3 = (b) bVar.c(spliteratorTrySplit);
            bVar.f25080d = bVar3;
            b bVar4 = (b) bVar.c(spliterator);
            bVar.f25081e = bVar4;
            bVar.setPendingCount(1);
            if (z10) {
                spliterator = spliteratorTrySplit;
                bVar = bVar3;
                bVar3 = bVar4;
            } else {
                bVar = bVar4;
            }
            z10 = !z10;
            bVar3.fork();
            jEstimateSize = spliterator.estimateSize();
        }
        bVar.d(objH);
        bVar.tryComplete();
    }

    @Override // j$.util.stream.d
    public final void d(Object obj) {
        if (!b()) {
            this.f25082f = obj;
        } else if (obj != null) {
            AtomicReference atomicReference = this.f25040h;
            while (!atomicReference.compareAndSet(null, obj) && atomicReference.get() == null) {
            }
        }
    }

    public void f() {
        this.f25041i = true;
    }

    public final void g() {
        b bVar = this;
        for (b bVar2 = (b) ((d) getCompleter()); bVar2 != null; bVar2 = (b) ((d) bVar2.getCompleter())) {
            if (bVar2.f25080d == bVar) {
                b bVar3 = (b) bVar2.f25081e;
                if (!bVar3.f25041i) {
                    bVar3.f();
                }
            }
            bVar = bVar2;
        }
    }

    @Override // j$.util.stream.d, java.util.concurrent.CountedCompleter, java.util.concurrent.ForkJoinTask
    public final Object getRawResult() {
        return i();
    }

    public abstract Object h();

    public final Object i() {
        if (!b()) {
            return this.f25082f;
        }
        Object obj = this.f25040h.get();
        return obj == null ? h() : obj;
    }
}
