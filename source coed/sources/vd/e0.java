package vd;

import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes3.dex */
public final class e0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final d0 f35409a = new d0(new byte[0], 0, 0, false, false);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f35410b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final AtomicReference<d0>[] f35411c;

    static {
        int iHighestOneBit = Integer.highestOneBit((Runtime.getRuntime().availableProcessors() * 2) - 1);
        f35410b = iHighestOneBit;
        AtomicReference<d0>[] atomicReferenceArr = new AtomicReference[iHighestOneBit];
        for (int i10 = 0; i10 < iHighestOneBit; i10++) {
            atomicReferenceArr[i10] = new AtomicReference<>();
        }
        f35411c = atomicReferenceArr;
    }

    public static final void a(d0 d0Var) {
        if (d0Var.f35397f != null || d0Var.f35398g != null) {
            throw new IllegalArgumentException("Failed requirement.");
        }
        if (d0Var.f35395d) {
            return;
        }
        AtomicReference<d0> atomicReference = f35411c[(int) (Thread.currentThread().getId() & (((long) f35410b) - 1))];
        d0 d0Var2 = f35409a;
        d0 andSet = atomicReference.getAndSet(d0Var2);
        if (andSet == d0Var2) {
            return;
        }
        int i10 = andSet != null ? andSet.f35394c : 0;
        if (i10 >= 65536) {
            atomicReference.set(andSet);
            return;
        }
        d0Var.f35397f = andSet;
        d0Var.f35393b = 0;
        d0Var.f35394c = i10 + 8192;
        atomicReference.set(d0Var);
    }

    public static final d0 b() {
        AtomicReference<d0> atomicReference = f35411c[(int) (Thread.currentThread().getId() & (((long) f35410b) - 1))];
        d0 d0Var = f35409a;
        d0 andSet = atomicReference.getAndSet(d0Var);
        if (andSet == d0Var) {
            return new d0();
        }
        if (andSet == null) {
            atomicReference.set(null);
            return new d0();
        }
        atomicReference.set(andSet.f35397f);
        andSet.f35397f = null;
        andSet.f35394c = 0;
        return andSet;
    }
}
