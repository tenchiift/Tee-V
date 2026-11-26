package hd;

import dc.s;
import ed.x;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;
import kotlin.jvm.internal.l;
import zc.g;
import zc.h;
import zc.k2;

/* JADX INFO: loaded from: classes3.dex */
public final class a<R> implements g, b, k2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f23988a = AtomicReferenceFieldUpdater.newUpdater(a.class, Object.class, "state$volatile");
    private volatile /* synthetic */ Object state$volatile;

    /* JADX INFO: renamed from: hd.a$a, reason: collision with other inner class name */
    public final class C0242a {
    }

    @Override // zc.g
    public final void a(Throwable th2) {
        while (true) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f23988a;
            Object obj = atomicReferenceFieldUpdater.get(this);
            if (obj == c.f23990b) {
                return;
            }
            while (!atomicReferenceFieldUpdater.compareAndSet(this, obj, c.f23991c)) {
                if (atomicReferenceFieldUpdater.get(this) != obj) {
                }
            }
            return;
        }
    }

    @Override // zc.k2
    public final void b(x<?> xVar, int i10) {
    }

    @Override // hd.b
    public final boolean c(Object obj, Object obj2) {
        return d(obj) == 0;
    }

    public final int d(Object obj) {
        while (true) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f23988a;
            Object obj2 = atomicReferenceFieldUpdater.get(this);
            if (!(obj2 instanceof h)) {
                if (l.a(obj2, c.f23990b) ? true : obj2 instanceof C0242a) {
                    return 3;
                }
                if (l.a(obj2, c.f23991c)) {
                    return 2;
                }
                boolean z10 = false;
                if (l.a(obj2, c.f23989a)) {
                    List listSingletonList = Collections.singletonList(obj);
                    do {
                        if (atomicReferenceFieldUpdater.compareAndSet(this, obj2, listSingletonList)) {
                            z10 = true;
                            break;
                        }
                    } while (atomicReferenceFieldUpdater.get(this) == obj2);
                    if (z10) {
                        return 1;
                    }
                } else {
                    if (!(obj2 instanceof List)) {
                        throw new IllegalStateException(("Unexpected state: " + obj2).toString());
                    }
                    ArrayList arrayListM0 = s.m0((Collection) obj2, obj);
                    do {
                        if (atomicReferenceFieldUpdater.compareAndSet(this, obj2, arrayListM0)) {
                            z10 = true;
                            break;
                        }
                    } while (atomicReferenceFieldUpdater.get(this) == obj2);
                    if (z10) {
                        return 1;
                    }
                }
            }
        }
    }
}
