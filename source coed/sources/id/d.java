package id;

import cc.r;
import ed.x;
import ed.z;
import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;
import zc.g0;
import zc.k2;

/* JADX INFO: loaded from: classes3.dex */
public final class d extends i implements id.a {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f24531h = AtomicReferenceFieldUpdater.newUpdater(d.class, Object.class, "owner$volatile");
    private volatile /* synthetic */ Object owner$volatile;

    public final class a implements zc.h<r>, k2 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final zc.i<r> f24532a;

        public a(zc.i iVar) {
            this.f24532a = iVar;
        }

        @Override // zc.k2
        public final void b(x<?> xVar, int i10) {
            this.f24532a.b(xVar, i10);
        }

        @Override // gc.d
        public final gc.f getContext() {
            return this.f24532a.f37511e;
        }

        @Override // zc.h
        public final boolean isActive() {
            return this.f24532a.isActive();
        }

        @Override // zc.h
        public final void k(pc.l lVar, Object obj) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = d.f24531h;
            d dVar = d.this;
            atomicReferenceFieldUpdater.set(dVar, null);
            b bVar = new b(dVar, this);
            this.f24532a.k(bVar, (r) obj);
        }

        @Override // zc.h
        public final z l(pc.l lVar, Object obj) {
            d dVar = d.this;
            c cVar = new c(dVar, this);
            z zVarD = this.f24532a.D(cVar, (r) obj);
            if (zVarD != null) {
                d.f24531h.set(dVar, null);
            }
            return zVarD;
        }

        @Override // zc.h
        public final void o(Object obj) {
            this.f24532a.o(obj);
        }

        @Override // gc.d
        public final void resumeWith(Object obj) {
            this.f24532a.resumeWith(obj);
        }
    }

    public d() {
        super(1);
        this.owner$volatile = g.f24537a;
        new f(this);
    }

    @Override // id.a
    public final void b(Object obj) {
        while (Math.max(i.f24542g.get(this), 0) == 0) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f24531h;
            Object obj2 = atomicReferenceFieldUpdater.get(this);
            z zVar = g.f24537a;
            if (obj2 != zVar) {
                if (obj2 != obj && obj != null) {
                    throw new IllegalStateException(("This mutex is locked by " + obj2 + ", but " + obj + " is expected").toString());
                }
                do {
                    if (atomicReferenceFieldUpdater.compareAndSet(this, obj2, zVar)) {
                        release();
                        return;
                    }
                } while (atomicReferenceFieldUpdater.get(this) == obj2);
            }
        }
        throw new IllegalStateException("This mutex is not locked");
    }

    @Override // id.a
    public final Object c(ic.c cVar) {
        int i10;
        while (true) {
            AtomicIntegerFieldUpdater atomicIntegerFieldUpdater = i.f24542g;
            int i11 = atomicIntegerFieldUpdater.get(this);
            int i12 = this.f24543a;
            if (i11 > i12) {
                do {
                    i10 = atomicIntegerFieldUpdater.get(this);
                    if (i10 <= i12) {
                        break;
                    }
                } while (!atomicIntegerFieldUpdater.compareAndSet(this, i10, i12));
            } else {
                if (i11 <= 0) {
                    zc.i iVarE = cc.f.e(androidx.appcompat.widget.i.n(cVar));
                    try {
                        a aVar = new a(iVarE);
                        while (true) {
                            int andDecrement = atomicIntegerFieldUpdater.getAndDecrement(this);
                            if (andDecrement <= i12) {
                                if (andDecrement > 0) {
                                    aVar.k(this.f24544b, r.f5602a);
                                    break;
                                }
                                if (d(aVar)) {
                                    break;
                                }
                            }
                        }
                        Object objR = iVarE.r();
                        hc.a aVar2 = hc.a.f23978a;
                        if (objR != aVar2) {
                            objR = r.f5602a;
                        }
                        return objR == aVar2 ? objR : r.f5602a;
                    } catch (Throwable th2) {
                        iVarE.z();
                        throw th2;
                    }
                }
                if (atomicIntegerFieldUpdater.compareAndSet(this, i11, i11 - 1)) {
                    f24531h.set(this, null);
                    return r.f5602a;
                }
            }
        }
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("Mutex@");
        sb2.append(g0.b(this));
        sb2.append("[isLocked=");
        sb2.append(Math.max(i.f24542g.get(this), 0) == 0);
        sb2.append(",owner=");
        sb2.append(f24531h.get(this));
        sb2.append(']');
        return sb2.toString();
    }
}
