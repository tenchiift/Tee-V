package ed;

import java.util.concurrent.atomic.AtomicLongFieldUpdater;
import java.util.concurrent.atomic.AtomicReferenceArray;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public final class p<E> {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f22565e = AtomicReferenceFieldUpdater.newUpdater(p.class, Object.class, "_next$volatile");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final /* synthetic */ AtomicLongFieldUpdater f22566f = AtomicLongFieldUpdater.newUpdater(p.class, "_state$volatile");

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final z f22567g = new z("REMOVE_FROZEN", 0);
    private volatile /* synthetic */ Object _next$volatile;
    private volatile /* synthetic */ long _state$volatile;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f22568a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f22569b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f22570c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ AtomicReferenceArray f22571d;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f22572a;

        public a(int i10) {
            this.f22572a = i10;
        }
    }

    public p(int i10, boolean z10) {
        this.f22568a = i10;
        this.f22569b = z10;
        int i11 = i10 - 1;
        this.f22570c = i11;
        this.f22571d = new AtomicReferenceArray(i10);
        if (i11 > 1073741823) {
            throw new IllegalStateException("Check failed.");
        }
        if ((i10 & i11) != 0) {
            throw new IllegalStateException("Check failed.");
        }
    }

    public final int a(E e10) {
        while (true) {
            AtomicLongFieldUpdater atomicLongFieldUpdater = f22566f;
            long j = atomicLongFieldUpdater.get(this);
            if ((3458764513820540928L & j) != 0) {
                return (2305843009213693952L & j) != 0 ? 2 : 1;
            }
            int i10 = (int) (1073741823 & j);
            int i11 = (int) ((1152921503533105152L & j) >> 30);
            int i12 = this.f22570c;
            if (((i11 + 2) & i12) == (i10 & i12)) {
                return 1;
            }
            boolean z10 = this.f22569b;
            AtomicReferenceArray atomicReferenceArray = this.f22571d;
            if (z10 || atomicReferenceArray.get(i11 & i12) == null) {
                if (f22566f.compareAndSet(this, j, ((-1152921503533105153L) & j) | (((long) ((i11 + 1) & 1073741823)) << 30))) {
                    atomicReferenceArray.set(i11 & i12, e10);
                    p<E> pVarC = this;
                    while (true) {
                        if ((atomicLongFieldUpdater.get(pVarC) & 1152921504606846976L) == 0) {
                            return 0;
                        }
                        pVarC = pVarC.c();
                        AtomicReferenceArray atomicReferenceArray2 = pVarC.f22571d;
                        int i13 = pVarC.f22570c & i11;
                        Object obj = atomicReferenceArray2.get(i13);
                        if ((obj instanceof a) && ((a) obj).f22572a == i11) {
                            atomicReferenceArray2.set(i13, e10);
                        } else {
                            pVarC = null;
                        }
                        if (pVarC == null) {
                            return 0;
                        }
                    }
                }
            } else {
                int i14 = this.f22568a;
                if (i14 < 1024 || ((i11 - i10) & 1073741823) > (i14 >> 1)) {
                    return 1;
                }
            }
        }
    }

    public final boolean b() {
        AtomicLongFieldUpdater atomicLongFieldUpdater;
        long j;
        do {
            atomicLongFieldUpdater = f22566f;
            j = atomicLongFieldUpdater.get(this);
            if ((j & 2305843009213693952L) != 0) {
                return true;
            }
            if ((1152921504606846976L & j) != 0) {
                return false;
            }
        } while (!atomicLongFieldUpdater.compareAndSet(this, j, 2305843009213693952L | j));
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final p<E> c() {
        AtomicLongFieldUpdater atomicLongFieldUpdater;
        long j;
        p<E> pVar;
        while (true) {
            atomicLongFieldUpdater = f22566f;
            j = atomicLongFieldUpdater.get(this);
            if ((j & 1152921504606846976L) != 0) {
                pVar = this;
                break;
            }
            long j10 = 1152921504606846976L | j;
            pVar = this;
            if (atomicLongFieldUpdater.compareAndSet(pVar, j, j10)) {
                j = j10;
                break;
            }
        }
        while (true) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f22565e;
            p<E> pVar2 = (p) atomicReferenceFieldUpdater.get(this);
            if (pVar2 != null) {
                return pVar2;
            }
            p pVar3 = new p(pVar.f22568a * 2, pVar.f22569b);
            int i10 = (int) (1073741823 & j);
            int i11 = (int) ((1152921503533105152L & j) >> 30);
            while (true) {
                int i12 = pVar.f22570c;
                int i13 = i10 & i12;
                if (i13 == (i12 & i11)) {
                    break;
                }
                Object aVar = pVar.f22571d.get(i13);
                if (aVar == null) {
                    aVar = new a(i10);
                }
                pVar3.f22571d.set(pVar3.f22570c & i10, aVar);
                i10++;
            }
            atomicLongFieldUpdater.set(pVar3, (-1152921504606846977L) & j);
            while (!atomicReferenceFieldUpdater.compareAndSet(this, null, pVar3) && atomicReferenceFieldUpdater.get(this) == null) {
            }
        }
    }

    public final Object d() {
        p<E> pVarC = this;
        while (true) {
            AtomicLongFieldUpdater atomicLongFieldUpdater = f22566f;
            long j = atomicLongFieldUpdater.get(pVarC);
            if ((j & 1152921504606846976L) != 0) {
                return f22567g;
            }
            int i10 = (int) (j & 1073741823);
            int i11 = (int) ((1152921503533105152L & j) >> 30);
            int i12 = pVarC.f22570c;
            int i13 = i10 & i12;
            if ((i11 & i12) != i13) {
                AtomicReferenceArray atomicReferenceArray = pVarC.f22571d;
                Object obj = atomicReferenceArray.get(i13);
                boolean z10 = pVarC.f22569b;
                if (obj == null) {
                    if (z10) {
                    }
                } else if (!(obj instanceof a)) {
                    long j10 = (i10 + 1) & 1073741823;
                    if (f22566f.compareAndSet(pVarC, j, (j & (-1073741824)) | j10)) {
                        atomicReferenceArray.set(i13, null);
                        return obj;
                    }
                    pVarC = this;
                    if (z10) {
                        while (true) {
                            long j11 = atomicLongFieldUpdater.get(pVarC);
                            int i14 = (int) (j11 & 1073741823);
                            if ((j11 & 1152921504606846976L) != 0) {
                                pVarC = pVarC.c();
                            } else {
                                p<E> pVar = pVarC;
                                if (f22566f.compareAndSet(pVar, j11, (j11 & (-1073741824)) | j10)) {
                                    pVar.f22571d.set(i14 & pVar.f22570c, null);
                                    pVarC = null;
                                } else {
                                    pVarC = pVar;
                                }
                            }
                            if (pVarC == null) {
                                return obj;
                            }
                        }
                    }
                }
            }
            return null;
        }
    }
}
