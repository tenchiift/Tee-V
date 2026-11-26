package ed;

import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;
import zc.g0;
import zc.o1;
import zc.s1;

/* JADX INFO: loaded from: classes3.dex */
public class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f22559a = AtomicReferenceFieldUpdater.newUpdater(n.class, Object.class, "_next$volatile");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f22560b = AtomicReferenceFieldUpdater.newUpdater(n.class, Object.class, "_prev$volatile");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f22561c = AtomicReferenceFieldUpdater.newUpdater(n.class, Object.class, "_removedRef$volatile");
    private volatile /* synthetic */ Object _next$volatile = this;
    private volatile /* synthetic */ Object _prev$volatile = this;
    private volatile /* synthetic */ Object _removedRef$volatile;

    public static abstract class a extends ed.b<n> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final o1 f22562b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public s1 f22563c;

        public a(o1 o1Var) {
            this.f22562b = o1Var;
        }

        @Override // ed.b
        public final void b(Object obj, Object obj2) {
            n nVar = (n) obj;
            boolean z10 = obj2 == null;
            n nVar2 = this.f22562b;
            n nVar3 = z10 ? nVar2 : this.f22563c;
            if (nVar3 != null) {
                AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = n.f22559a;
                while (!atomicReferenceFieldUpdater.compareAndSet(nVar, this, nVar3)) {
                    if (atomicReferenceFieldUpdater.get(nVar) != this) {
                        return;
                    }
                }
                if (z10) {
                    nVar2.f(this.f22563c);
                }
            }
        }
    }

    public /* synthetic */ class b extends kotlin.jvm.internal.s {
        @Override // vc.i
        public final Object get() {
            return this.receiver.getClass().getSimpleName();
        }
    }

    public final n e() {
        n nVar;
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater;
        Object obj;
        loop0: while (true) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater2 = f22560b;
            n nVar2 = (n) atomicReferenceFieldUpdater2.get(this);
            nVar = nVar2;
            while (true) {
                n nVar3 = null;
                while (true) {
                    atomicReferenceFieldUpdater = f22559a;
                    obj = atomicReferenceFieldUpdater.get(nVar);
                    if (obj == this) {
                        if (nVar2 != nVar) {
                            while (!atomicReferenceFieldUpdater2.compareAndSet(this, nVar2, nVar)) {
                                if (atomicReferenceFieldUpdater2.get(this) != nVar2) {
                                    break;
                                }
                            }
                            break loop0;
                        }
                        break;
                    }
                    if (i()) {
                        return null;
                    }
                    if (obj == null) {
                        break loop0;
                    }
                    if (obj instanceof t) {
                        ((t) obj).a(nVar);
                        break;
                    }
                    if (!(obj instanceof u)) {
                        nVar3 = nVar;
                        nVar = (n) obj;
                    } else {
                        if (nVar3 != null) {
                            break;
                        }
                        nVar = (n) atomicReferenceFieldUpdater2.get(nVar);
                    }
                }
                n nVar4 = ((u) obj).f22574a;
                while (!atomicReferenceFieldUpdater.compareAndSet(nVar3, nVar, nVar4)) {
                    if (atomicReferenceFieldUpdater.get(nVar3) != nVar) {
                        break;
                    }
                }
                nVar = nVar3;
            }
        }
        return nVar;
    }

    public final void f(n nVar) {
        while (true) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f22560b;
            n nVar2 = (n) atomicReferenceFieldUpdater.get(nVar);
            if (g() != nVar) {
                return;
            }
            do {
                if (atomicReferenceFieldUpdater.compareAndSet(nVar, nVar2, this)) {
                    if (i()) {
                        nVar.e();
                        return;
                    }
                    return;
                }
            } while (atomicReferenceFieldUpdater.get(nVar) == nVar2);
        }
    }

    public final Object g() {
        while (true) {
            Object obj = f22559a.get(this);
            if (!(obj instanceof t)) {
                return obj;
            }
            ((t) obj).a(this);
        }
    }

    public final n h() {
        n nVar;
        Object objG = g();
        u uVar = objG instanceof u ? (u) objG : null;
        return (uVar == null || (nVar = uVar.f22574a) == null) ? (n) objG : nVar;
    }

    public boolean i() {
        return g() instanceof u;
    }

    public String toString() {
        return new b(this, g0.class, "classSimpleName", "getClassSimpleName(Ljava/lang/Object;)Ljava/lang/String;", 1) + '@' + g0.b(this);
    }
}
