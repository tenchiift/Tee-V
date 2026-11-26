package bd;

import java.util.concurrent.atomic.AtomicReferenceArray;
import zc.k2;

/* JADX INFO: loaded from: classes3.dex */
public final class l extends ed.x {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final b<E> f4648e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ AtomicReferenceArray f4649f;

    public l(long j, l<E> lVar, b<E> bVar, int i10) {
        super(j, lVar, i10);
        this.f4648e = bVar;
        this.f4649f = new AtomicReferenceArray(f.f4625b * 2);
    }

    @Override // ed.x
    public final int g() {
        return f.f4625b;
    }

    @Override // ed.x
    public final void h(int i10, gc.f fVar) {
        x xVar;
        int i11 = f.f4625b;
        boolean z10 = i10 >= i11;
        if (z10) {
            i10 -= i11;
        }
        this.f4649f.get(i10 * 2);
        while (true) {
            Object objL = l(i10);
            boolean z11 = objL instanceof k2;
            xVar = this.f4648e;
            if (z11 || (objL instanceof y)) {
                if (k(i10, objL, z10 ? f.j : f.f4633k)) {
                    n(i10, null);
                    m(i10, !z10);
                    if (z10) {
                        xVar.getClass();
                        return;
                    }
                    return;
                }
            } else {
                if (objL == f.j || objL == f.f4633k) {
                    break;
                }
                if (objL != f.f4630g && objL != f.f4629f) {
                    if (objL == f.f4632i || objL == f.f4627d || objL == f.f4634l) {
                        return;
                    }
                    throw new IllegalStateException(("unexpected state: " + objL).toString());
                }
            }
        }
        n(i10, null);
        if (z10) {
            xVar.getClass();
        }
    }

    public final boolean k(int i10, Object obj, Object obj2) {
        AtomicReferenceArray atomicReferenceArray;
        int i11 = (i10 * 2) + 1;
        do {
            atomicReferenceArray = this.f4649f;
            if (atomicReferenceArray.compareAndSet(i11, obj, obj2)) {
                return true;
            }
        } while (atomicReferenceArray.get(i11) == obj);
        return false;
    }

    public final Object l(int i10) {
        return this.f4649f.get((i10 * 2) + 1);
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void m(int i10, boolean z10) {
        if (z10) {
            this.f4648e.J((this.f22577c * ((long) f.f4625b)) + ((long) i10));
        }
        i();
    }

    public final void n(int i10, Object obj) {
        this.f4649f.set(i10 * 2, obj);
    }

    public final void o(int i10, Object obj) {
        this.f4649f.set((i10 * 2) + 1, obj);
    }
}
