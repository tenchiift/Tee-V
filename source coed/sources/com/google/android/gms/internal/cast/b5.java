package com.google.android.gms.internal.cast;

import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;
import javax.annotation.CheckForNull;

/* JADX INFO: loaded from: classes.dex */
public final class b5 extends x4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AtomicReferenceFieldUpdater<j5, Thread> f10914a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final AtomicReferenceFieldUpdater<j5, j5> f10915b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final AtomicReferenceFieldUpdater<k5, j5> f10916c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final AtomicReferenceFieldUpdater<k5, a5> f10917d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final AtomicReferenceFieldUpdater<k5, Object> f10918e;

    public b5(AtomicReferenceFieldUpdater<j5, Thread> atomicReferenceFieldUpdater, AtomicReferenceFieldUpdater<j5, j5> atomicReferenceFieldUpdater2, AtomicReferenceFieldUpdater<k5, j5> atomicReferenceFieldUpdater3, AtomicReferenceFieldUpdater<k5, a5> atomicReferenceFieldUpdater4, AtomicReferenceFieldUpdater<k5, Object> atomicReferenceFieldUpdater5) {
        this.f10914a = atomicReferenceFieldUpdater;
        this.f10915b = atomicReferenceFieldUpdater2;
        this.f10916c = atomicReferenceFieldUpdater3;
        this.f10917d = atomicReferenceFieldUpdater4;
        this.f10918e = atomicReferenceFieldUpdater5;
    }

    @Override // com.google.android.gms.internal.cast.x4
    public final void a(j5 j5Var, @CheckForNull j5 j5Var2) {
        this.f10915b.lazySet(j5Var, j5Var2);
    }

    @Override // com.google.android.gms.internal.cast.x4
    public final void b(j5 j5Var, Thread thread) {
        this.f10914a.lazySet(j5Var, thread);
    }

    @Override // com.google.android.gms.internal.cast.x4
    public final boolean c(k5<?> k5Var, @CheckForNull a5 a5Var, a5 a5Var2) {
        AtomicReferenceFieldUpdater<k5, a5> atomicReferenceFieldUpdater;
        do {
            atomicReferenceFieldUpdater = this.f10917d;
            if (atomicReferenceFieldUpdater.compareAndSet(k5Var, a5Var, a5Var2)) {
                return true;
            }
        } while (atomicReferenceFieldUpdater.get(k5Var) == a5Var);
        return false;
    }

    @Override // com.google.android.gms.internal.cast.x4
    public final boolean d(k5<?> k5Var, @CheckForNull Object obj, Object obj2) {
        AtomicReferenceFieldUpdater<k5, Object> atomicReferenceFieldUpdater;
        do {
            atomicReferenceFieldUpdater = this.f10918e;
            if (atomicReferenceFieldUpdater.compareAndSet(k5Var, obj, obj2)) {
                return true;
            }
        } while (atomicReferenceFieldUpdater.get(k5Var) == obj);
        return false;
    }

    @Override // com.google.android.gms.internal.cast.x4
    public final boolean e(k5<?> k5Var, @CheckForNull j5 j5Var, @CheckForNull j5 j5Var2) {
        AtomicReferenceFieldUpdater<k5, j5> atomicReferenceFieldUpdater;
        do {
            atomicReferenceFieldUpdater = this.f10916c;
            if (atomicReferenceFieldUpdater.compareAndSet(k5Var, j5Var, j5Var2)) {
                return true;
            }
        } while (atomicReferenceFieldUpdater.get(k5Var) == j5Var);
        return false;
    }
}
