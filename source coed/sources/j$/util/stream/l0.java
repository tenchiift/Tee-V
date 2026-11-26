package j$.util.stream;

import j$.util.Spliterator;
import java.util.concurrent.CountedCompleter;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes2.dex */
public final class l0 extends b {
    public final f0 j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f25189k;

    public l0(f0 f0Var, boolean z10, a aVar, Spliterator spliterator) {
        super(aVar, spliterator);
        this.f25189k = z10;
        this.j = f0Var;
    }

    public l0(l0 l0Var, Spliterator spliterator) {
        super(l0Var, spliterator);
        this.f25189k = l0Var.f25189k;
        this.j = l0Var.j;
    }

    @Override // j$.util.stream.d
    public final Object a() {
        w3 w3Var = this.f25077a;
        h8 h8Var = (h8) this.j.f25102d.get();
        w3Var.F0(this.f25078b, h8Var);
        Object obj = h8Var.get();
        if (this.f25189k) {
            if (obj != null) {
                d dVar = this;
                while (dVar != null) {
                    d dVar2 = (d) dVar.getCompleter();
                    if (dVar2 != null && dVar2.f25080d != dVar) {
                        g();
                        return obj;
                    }
                    dVar = dVar2;
                }
                AtomicReference atomicReference = this.f25040h;
                while (!atomicReference.compareAndSet(null, obj) && atomicReference.get() == null) {
                }
                return obj;
            }
        } else if (obj != null) {
            AtomicReference atomicReference2 = this.f25040h;
            while (!atomicReference2.compareAndSet(null, obj) && atomicReference2.get() == null) {
            }
        }
        return null;
    }

    @Override // j$.util.stream.d
    public final d c(Spliterator spliterator) {
        return new l0(this, spliterator);
    }

    @Override // j$.util.stream.b
    public final Object h() {
        return this.j.f25100b;
    }

    @Override // j$.util.stream.d, java.util.concurrent.CountedCompleter
    public final void onCompletion(CountedCompleter countedCompleter) {
        if (this.f25189k) {
            l0 l0Var = (l0) this.f25080d;
            l0 l0Var2 = null;
            while (l0Var != l0Var2) {
                Object objI = l0Var.i();
                if (objI != null && this.j.f25101c.test(objI)) {
                    d(objI);
                    d dVar = this;
                    while (true) {
                        if (dVar != null) {
                            d dVar2 = (d) dVar.getCompleter();
                            if (dVar2 != null && dVar2.f25080d != dVar) {
                                g();
                                break;
                            }
                            dVar = dVar2;
                        } else {
                            AtomicReference atomicReference = this.f25040h;
                            while (!atomicReference.compareAndSet(null, objI) && atomicReference.get() == null) {
                            }
                            break;
                        }
                    }
                } else {
                    l0Var2 = l0Var;
                    l0Var = (l0) this.f25081e;
                }
            }
        }
        super.onCompletion(countedCompleter);
    }
}
