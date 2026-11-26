package zc;

import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public abstract class y extends gc.a implements gc.e {
    public y() {
        super(gc.e.a.f23465a);
    }

    @Override // gc.e
    public final void L(gc.d<?> dVar) {
        ed.h hVar = (ed.h) dVar;
        hVar.getClass();
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = ed.h.f22543h;
        while (atomicReferenceFieldUpdater.get(hVar) == ed.i.f22549b) {
        }
        Object obj = atomicReferenceFieldUpdater.get(hVar);
        i iVar = obj instanceof i ? (i) obj : null;
        if (iVar != null) {
            iVar.n();
        }
    }

    public abstract void P(gc.f fVar, Runnable runnable);

    public void Q(gc.f fVar, Runnable runnable) {
        P(fVar, runnable);
    }

    public boolean R() {
        return !(this instanceof h2);
    }

    public y S(int i10) {
        androidx.appcompat.widget.i.f(i10);
        return new ed.k(this, i10);
    }

    @Override // gc.e
    public final ed.h d(ic.c cVar) {
        return new ed.h(this, cVar);
    }

    @Override // gc.a, gc.f
    public final <E extends gc.f.b> E get(gc.f.c<E> cVar) {
        if (!(cVar instanceof gc.b)) {
            if (gc.e.a.f23465a == cVar) {
                return this;
            }
            return null;
        }
        gc.b bVar = (gc.b) cVar;
        gc.f.c<?> key = getKey();
        if (key == bVar || key == null) {
            throw null;
        }
        return null;
    }

    @Override // gc.a, gc.f
    public final gc.f minusKey(gc.f.c<?> cVar) {
        if (!(cVar instanceof gc.b)) {
            return gc.e.a.f23465a == cVar ? gc.g.f23466a : this;
        }
        gc.b bVar = (gc.b) cVar;
        gc.f.c<?> key = getKey();
        if (key == bVar || key == null) {
            throw null;
        }
        return this;
    }

    public String toString() {
        return getClass().getSimpleName() + '@' + g0.b(this);
    }
}
