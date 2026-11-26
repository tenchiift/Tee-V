package zc;

import java.util.ArrayList;
import java.util.Collections;
import java.util.IdentityHashMap;
import java.util.Set;
import java.util.concurrent.CancellationException;
import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public class p1 implements j1, w1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f37535a = AtomicReferenceFieldUpdater.newUpdater(p1.class, Object.class, "_state$volatile");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f37536b = AtomicReferenceFieldUpdater.newUpdater(p1.class, Object.class, "_parentHandle$volatile");
    private volatile /* synthetic */ Object _parentHandle$volatile;
    private volatile /* synthetic */ Object _state$volatile;

    public static final class a<T> extends i<T> {

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final p1 f37537i;

        public a(gc.d<? super T> dVar, p1 p1Var) {
            super(1, dVar);
            this.f37537i = p1Var;
        }

        @Override // zc.i
        public final Throwable q(p1 p1Var) {
            Throwable thB;
            Object objR = this.f37537i.R();
            if (!(objR instanceof c) || (thB = ((c) objR).b()) == null) {
                return objR instanceof s ? ((s) objR).f37558a : p1Var.q();
            }
            return thB;
        }

        @Override // zc.i
        public final String y() {
            return "AwaitContinuation";
        }
    }

    public static final class b extends o1 {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final p1 f37538e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final c f37539f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final n f37540g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final Object f37541h;

        public b(p1 p1Var, c cVar, n nVar, Object obj) {
            this.f37538e = p1Var;
            this.f37539f = cVar;
            this.f37540g = nVar;
            this.f37541h = obj;
        }

        @Override // zc.f1
        public final void a(Throwable th2) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = p1.f37535a;
            p1 p1Var = this.f37538e;
            p1Var.getClass();
            n nVarB0 = p1.b0(this.f37540g);
            c cVar = this.f37539f;
            Object obj = this.f37541h;
            if (nVarB0 != null) {
                while (a1.h.n(nVarB0.f37531e, false, new b(p1Var, cVar, nVarB0, obj), 1) == u1.f37562a) {
                    nVarB0 = p1.b0(nVarB0);
                    if (nVarB0 == null) {
                    }
                }
                return;
            }
            p1Var.y(p1Var.M(cVar, obj));
        }
    }

    public static final class c implements d1 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final /* synthetic */ AtomicIntegerFieldUpdater f37542b = AtomicIntegerFieldUpdater.newUpdater(c.class, "_isCompleting$volatile");

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final /* synthetic */ AtomicReferenceFieldUpdater f37543c = AtomicReferenceFieldUpdater.newUpdater(c.class, Object.class, "_rootCause$volatile");

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final /* synthetic */ AtomicReferenceFieldUpdater f37544d = AtomicReferenceFieldUpdater.newUpdater(c.class, Object.class, "_exceptionsHolder$volatile");
        private volatile /* synthetic */ Object _exceptionsHolder$volatile;
        private volatile /* synthetic */ int _isCompleting$volatile = 0;
        private volatile /* synthetic */ Object _rootCause$volatile;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final s1 f37545a;

        public c(s1 s1Var, Throwable th2) {
            this.f37545a = s1Var;
            this._rootCause$volatile = th2;
        }

        public final void a(Throwable th2) {
            Throwable thB = b();
            if (thB == null) {
                f37543c.set(this, th2);
                return;
            }
            if (th2 == thB) {
                return;
            }
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f37544d;
            Object obj = atomicReferenceFieldUpdater.get(this);
            if (obj == null) {
                atomicReferenceFieldUpdater.set(this, th2);
                return;
            }
            if (!(obj instanceof Throwable)) {
                if (obj instanceof ArrayList) {
                    ((ArrayList) obj).add(th2);
                    return;
                } else {
                    throw new IllegalStateException(("State is " + obj).toString());
                }
            }
            if (th2 == obj) {
                return;
            }
            ArrayList arrayList = new ArrayList(4);
            arrayList.add(obj);
            arrayList.add(th2);
            atomicReferenceFieldUpdater.set(this, arrayList);
        }

        public final Throwable b() {
            return (Throwable) f37543c.get(this);
        }

        @Override // zc.d1
        public final s1 c() {
            return this.f37545a;
        }

        public final boolean d() {
            return b() != null;
        }

        public final boolean e() {
            return f37542b.get(this) != 0;
        }

        public final ArrayList f(Throwable th2) {
            ArrayList arrayList;
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f37544d;
            Object obj = atomicReferenceFieldUpdater.get(this);
            if (obj == null) {
                arrayList = new ArrayList(4);
            } else if (obj instanceof Throwable) {
                ArrayList arrayList2 = new ArrayList(4);
                arrayList2.add(obj);
                arrayList = arrayList2;
            } else {
                if (!(obj instanceof ArrayList)) {
                    throw new IllegalStateException(("State is " + obj).toString());
                }
                arrayList = (ArrayList) obj;
            }
            Throwable thB = b();
            if (thB != null) {
                arrayList.add(0, thB);
            }
            if (th2 != null && !th2.equals(thB)) {
                arrayList.add(th2);
            }
            atomicReferenceFieldUpdater.set(this, j.f37520f);
            return arrayList;
        }

        @Override // zc.d1
        public final boolean isActive() {
            return b() == null;
        }

        public final String toString() {
            return "Finishing[cancelling=" + d() + ", completing=" + e() + ", rootCause=" + b() + ", exceptions=" + f37544d.get(this) + ", list=" + this.f37545a + ']';
        }
    }

    public p1(boolean z10) {
        this._state$volatile = z10 ? j.f37522h : j.f37521g;
    }

    public static n b0(ed.n nVar) {
        while (nVar.i()) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = ed.n.f22560b;
            ed.n nVarE = nVar.e();
            if (nVarE == null) {
                Object obj = atomicReferenceFieldUpdater.get(nVar);
                while (true) {
                    nVar = (ed.n) obj;
                    if (!nVar.i()) {
                        break;
                    }
                    obj = atomicReferenceFieldUpdater.get(nVar);
                }
            } else {
                nVar = nVarE;
            }
        }
        while (true) {
            nVar = nVar.h();
            if (!nVar.i()) {
                if (nVar instanceof n) {
                    return (n) nVar;
                }
                if (nVar instanceof s1) {
                    return null;
                }
            }
        }
    }

    public static String h0(Object obj) {
        if (!(obj instanceof c)) {
            if (obj instanceof d1) {
                return ((d1) obj).isActive() ? "Active" : "New";
            }
            return obj instanceof s ? "Cancelled" : "Completed";
        }
        c cVar = (c) obj;
        if (cVar.d()) {
            return "Cancelling";
        }
        return cVar.e() ? "Completing" : "Active";
    }

    public final Object B(gc.d<Object> dVar) throws Throwable {
        Object objR;
        do {
            objR = R();
            if (!(objR instanceof d1)) {
                if (objR instanceof s) {
                    throw ((s) objR).f37558a;
                }
                return j.a(objR);
            }
        } while (g0(objR) < 0);
        a aVar = new a(androidx.appcompat.widget.i.n(dVar), this);
        aVar.s();
        aVar.v(new t0(a1.h.n(this, false, new x1(aVar), 3)));
        return aVar.r();
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0040 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:101:? A[LOOP:2: B:59:0x00b4->B:101:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:18:0x003a A[PHI: r0
      0x003a: PHI (r0v1 java.lang.Object) = (r0v0 java.lang.Object), (r0v12 java.lang.Object) binds: [B:3:0x0008, B:16:0x0036] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:20:0x003e  */
    /* JADX WARN: Code duplicated, block: B:26:0x0056  */
    /* JADX WARN: Code duplicated, block: B:27:0x0058  */
    /* JADX WARN: Code duplicated, block: B:29:0x005b A[Catch: all -> 0x0061, TRY_LEAVE, TryCatch #0 {, blocks: (B:24:0x0049, B:29:0x005b, B:34:0x0063, B:40:0x007a, B:38:0x0070, B:39:0x0074), top: B:84:0x0049 }] */
    /* JADX WARN: Code duplicated, block: B:34:0x0063 A[Catch: all -> 0x0061, TRY_ENTER, TryCatch #0 {, blocks: (B:24:0x0049, B:29:0x005b, B:34:0x0063, B:40:0x007a, B:38:0x0070, B:39:0x0074), top: B:84:0x0049 }] */
    /* JADX WARN: Code duplicated, block: B:37:0x006e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:38:0x0070 A[Catch: all -> 0x0061, TryCatch #0 {, blocks: (B:24:0x0049, B:29:0x005b, B:34:0x0063, B:40:0x007a, B:38:0x0070, B:39:0x0074), top: B:84:0x0049 }] */
    /* JADX WARN: Code duplicated, block: B:42:0x0083  */
    /* JADX WARN: Code duplicated, block: B:45:0x0087  */
    /* JADX WARN: Code duplicated, block: B:49:0x0093  */
    /* JADX WARN: Code duplicated, block: B:51:0x0097 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:52:0x0099  */
    /* JADX WARN: Code duplicated, block: B:62:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:67:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:81:0x0105 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:82:0x0106  */
    /* JADX WARN: Code duplicated, block: B:84:0x0049 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:89:0x00f3 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:90:0x00c8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:91:0x0048 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:92:0x00ad A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:93:0x00ba A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:94:0x00db A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:95:0x00d9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:96:0x00a6 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:98:0x0040 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:99:0x0040 A[SYNTHETIC] */
    /* JADX WARN: Instruction removed from duplicated block: B:20:0x003e, please report this as an issue */
    public final boolean C(Object obj) {
        Throwable thJ;
        Object objR;
        boolean z10;
        Throwable thB;
        ed.z zVar;
        d1 d1Var;
        s1 s1VarQ;
        c cVar;
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater;
        Object objI0;
        Object objI1 = j.f37516b;
        if (P()) {
            do {
                Object objR2 = R();
                if (!(objR2 instanceof d1) || ((objR2 instanceof c) && ((c) objR2).e())) {
                    objI1 = j.f37516b;
                    break;
                }
                objI1 = i0(objR2, new s(J(obj), false));
            } while (objI1 == j.f37518d);
            if (objI1 != j.f37517c) {
                if (objI1 == j.f37516b) {
                    thJ = null;
                    loop1: while (true) {
                        objR = R();
                        if (objR instanceof c) {
                            synchronized (objR) {
                                if (c.f37544d.get((c) objR) == j.f37520f) {
                                    z10 = true;
                                } else {
                                    z10 = false;
                                }
                                if (z10) {
                                    zVar = j.f37519e;
                                } else {
                                    boolean zD = ((c) objR).d();
                                    if (obj == null || !zD) {
                                        if (thJ == null) {
                                            thJ = J(obj);
                                        }
                                        ((c) objR).a(thJ);
                                    }
                                    thB = zD ? null : ((c) objR).b();
                                    if (thB != null) {
                                        c0(((c) objR).f37545a, thB);
                                    }
                                    zVar = j.f37516b;
                                }
                            }
                        } else if (objR instanceof d1) {
                            if (thJ == null) {
                                thJ = J(obj);
                            }
                            d1Var = (d1) objR;
                            if (d1Var.isActive()) {
                                s1VarQ = Q(d1Var);
                                if (s1VarQ == null) {
                                    continue;
                                } else {
                                    cVar = new c(s1VarQ, thJ);
                                    atomicReferenceFieldUpdater = f37535a;
                                    while (true) {
                                        if (atomicReferenceFieldUpdater.compareAndSet(this, d1Var, cVar)) {
                                            c0(s1VarQ, thJ);
                                            zVar = j.f37516b;
                                        } else if (atomicReferenceFieldUpdater.get(this) != d1Var) {
                                        }
                                    }
                                }
                            } else {
                                objI0 = i0(objR, new s(thJ, false));
                                if (objI0 != j.f37516b) {
                                    throw new IllegalStateException(("Cannot happen in " + objR).toString());
                                }
                                if (objI0 != j.f37518d) {
                                    objI1 = objI0;
                                    break;
                                }
                            }
                        } else {
                            zVar = j.f37519e;
                        }
                        objI1 = zVar;
                        break;
                    }
                }
                if (objI1 != j.f37516b && objI1 != j.f37517c) {
                    if (objI1 == j.f37519e) {
                        return false;
                    }
                    y(objI1);
                    return true;
                }
            }
        } else {
            if (objI1 == j.f37516b) {
                thJ = null;
                loop1: while (true) {
                    objR = R();
                    if (objR instanceof c) {
                        synchronized (objR) {
                            if (c.f37544d.get((c) objR) == j.f37520f) {
                                z10 = true;
                            } else {
                                z10 = false;
                            }
                            if (z10) {
                                zVar = j.f37519e;
                            } else {
                                boolean zD2 = ((c) objR).d();
                                if (obj == null) {
                                    if (thJ == null) {
                                        thJ = J(obj);
                                    }
                                    ((c) objR).a(thJ);
                                } else {
                                    if (thJ == null) {
                                        thJ = J(obj);
                                    }
                                    ((c) objR).a(thJ);
                                }
                                if (zD2) {
                                }
                                if (thB != null) {
                                    c0(((c) objR).f37545a, thB);
                                }
                                zVar = j.f37516b;
                            }
                        }
                    } else if (objR instanceof d1) {
                        if (thJ == null) {
                            thJ = J(obj);
                        }
                        d1Var = (d1) objR;
                        if (d1Var.isActive()) {
                            s1VarQ = Q(d1Var);
                            if (s1VarQ == null) {
                                continue;
                            } else {
                                cVar = new c(s1VarQ, thJ);
                                atomicReferenceFieldUpdater = f37535a;
                                while (true) {
                                    if (atomicReferenceFieldUpdater.compareAndSet(this, d1Var, cVar)) {
                                        c0(s1VarQ, thJ);
                                        zVar = j.f37516b;
                                    } else if (atomicReferenceFieldUpdater.get(this) != d1Var) {
                                    }
                                }
                            }
                        } else {
                            objI0 = i0(objR, new s(thJ, false));
                            if (objI0 != j.f37516b) {
                                throw new IllegalStateException(("Cannot happen in " + objR).toString());
                            }
                            if (objI0 != j.f37518d) {
                                objI1 = objI0;
                                break;
                            }
                        }
                    } else {
                        zVar = j.f37519e;
                    }
                    objI1 = zVar;
                    break;
                }
            }
            if (objI1 != j.f37516b) {
                if (objI1 == j.f37519e) {
                    return false;
                }
                y(objI1);
                return true;
            }
        }
        return true;
    }

    public void D(CancellationException cancellationException) {
        C(cancellationException);
    }

    public final boolean E(Throwable th2) {
        if (!W()) {
            boolean z10 = th2 instanceof CancellationException;
            m mVar = (m) f37536b.get(this);
            if (mVar == null || mVar == u1.f37562a) {
                return z10;
            }
            return mVar.b(th2) || z10;
        }
        return true;
    }

    public String F() {
        return "Job was cancelled";
    }

    public boolean H(Throwable th2) {
        if (th2 instanceof CancellationException) {
            return true;
        }
        return C(th2) && O();
    }

    public final void I(d1 d1Var, Object obj) {
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f37536b;
        m mVar = (m) atomicReferenceFieldUpdater.get(this);
        if (mVar != null) {
            mVar.d();
            atomicReferenceFieldUpdater.set(this, u1.f37562a);
        }
        u uVar = null;
        s sVar = obj instanceof s ? (s) obj : null;
        Throwable th2 = sVar != null ? sVar.f37558a : null;
        if (d1Var instanceof o1) {
            try {
                ((o1) d1Var).a(th2);
                return;
            } catch (Throwable th3) {
                T(new u("Exception in completion handler " + d1Var + " for " + this, th3));
                return;
            }
        }
        s1 s1VarC = d1Var.c();
        if (s1VarC != null) {
            for (ed.n nVarH = (ed.n) s1VarC.g(); !kotlin.jvm.internal.l.a(nVarH, s1VarC); nVarH = nVarH.h()) {
                if (nVarH instanceof o1) {
                    o1 o1Var = (o1) nVarH;
                    try {
                        o1Var.a(th2);
                    } catch (Throwable th4) {
                        if (uVar != null) {
                            a1.h.b(uVar, th4);
                        } else {
                            uVar = new u("Exception in completion handler " + o1Var + " for " + this, th4);
                            cc.r rVar = cc.r.f5602a;
                        }
                    }
                }
            }
            if (uVar != null) {
                T(uVar);
            }
        }
    }

    public final Throwable J(Object obj) {
        if (!(obj == null ? true : obj instanceof Throwable)) {
            return ((w1) obj).v();
        }
        Throwable th2 = (Throwable) obj;
        return th2 == null ? new k1(F(), null, this) : th2;
    }

    @Override // zc.j1
    public final s0 K(boolean z10, boolean z11, n1 n1Var) {
        return V(z10, z11, new f1.a(n1Var));
    }

    public final Object M(c cVar, Object obj) {
        Throwable thN;
        s sVar = obj instanceof s ? (s) obj : null;
        Throwable th2 = sVar != null ? sVar.f37558a : null;
        synchronized (cVar) {
            cVar.d();
            ArrayList arrayListF = cVar.f(th2);
            thN = N(cVar, arrayListF);
            if (thN != null && arrayListF.size() > 1) {
                Set setNewSetFromMap = Collections.newSetFromMap(new IdentityHashMap(arrayListF.size()));
                int size = arrayListF.size();
                int i10 = 0;
                while (i10 < size) {
                    Object obj2 = arrayListF.get(i10);
                    i10++;
                    Throwable th3 = (Throwable) obj2;
                    if (th3 != thN && th3 != thN && !(th3 instanceof CancellationException) && setNewSetFromMap.add(th3)) {
                        a1.h.b(thN, th3);
                    }
                }
            }
        }
        if (thN != null && thN != th2) {
            obj = new s(thN, false);
        }
        if (thN != null && (E(thN) || S(thN))) {
            s sVar2 = (s) obj;
            sVar2.getClass();
            s.f37557b.compareAndSet(sVar2, 0, 1);
        }
        d0(obj);
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f37535a;
        Object e1Var = obj instanceof d1 ? new e1((d1) obj) : obj;
        while (!atomicReferenceFieldUpdater.compareAndSet(this, cVar, e1Var) && atomicReferenceFieldUpdater.get(this) == cVar) {
        }
        I(cVar, obj);
        return obj;
    }

    public final Throwable N(c cVar, ArrayList arrayList) {
        Object obj;
        Object obj2 = null;
        if (arrayList.isEmpty()) {
            if (cVar.d()) {
                return new k1(F(), null, this);
            }
            return null;
        }
        int size = arrayList.size();
        int i10 = 0;
        int i11 = 0;
        do {
            if (i11 >= size) {
                obj = null;
                break;
            }
            obj = arrayList.get(i11);
            i11++;
        } while (((Throwable) obj) instanceof CancellationException);
        Throwable th2 = (Throwable) obj;
        if (th2 != null) {
            return th2;
        }
        Throwable th3 = (Throwable) arrayList.get(0);
        if (th3 instanceof e2) {
            int size2 = arrayList.size();
            while (i10 < size2) {
                Object obj3 = arrayList.get(i10);
                i10++;
                Throwable th4 = (Throwable) obj3;
                if (th4 != th3 && (th4 instanceof e2)) {
                    obj2 = obj3;
                    break;
                }
            }
            Throwable th5 = (Throwable) obj2;
            if (th5 != null) {
                return th5;
            }
        }
        return th3;
    }

    public boolean O() {
        return true;
    }

    public boolean P() {
        return this instanceof p;
    }

    public final s1 Q(d1 d1Var) {
        s1 s1VarC = d1Var.c();
        if (s1VarC != null) {
            return s1VarC;
        }
        if (d1Var instanceof v0) {
            return new s1();
        }
        if (d1Var instanceof o1) {
            f0((o1) d1Var);
            return null;
        }
        throw new IllegalStateException(("State should have list: " + d1Var).toString());
    }

    public final Object R() {
        while (true) {
            Object obj = f37535a.get(this);
            if (!(obj instanceof ed.t)) {
                return obj;
            }
            ((ed.t) obj).a(this);
        }
    }

    public boolean S(Throwable th2) {
        return false;
    }

    public void T(u uVar) {
        throw uVar;
    }

    public final void U(j1 j1Var) {
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f37536b;
        u1 u1Var = u1.f37562a;
        if (j1Var == null) {
            atomicReferenceFieldUpdater.set(this, u1Var);
            return;
        }
        j1Var.start();
        m mVarS = j1Var.s(this);
        atomicReferenceFieldUpdater.set(this, mVarS);
        if (x()) {
            mVarS.d();
            atomicReferenceFieldUpdater.set(this, u1Var);
        }
    }

    /* JADX WARN: Code duplicated, block: B:100:0x00c1 A[EDGE_INSN: B:100:0x00c1->B:79:0x00c1 BREAK  A[LOOP:0: B:18:0x0027->B:109:0x0027], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:110:0x0027 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:75:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:77:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:99:0x00b5 A[SYNTHETIC] */
    public final s0 V(boolean z10, boolean z11, f1 f1Var) {
        o1 i1Var;
        Throwable thB;
        if (z10) {
            i1Var = f1Var instanceof l1 ? (l1) f1Var : null;
            if (i1Var == null) {
                i1Var = new h1(f1Var);
            }
        } else {
            i1Var = f1Var instanceof o1 ? (o1) f1Var : null;
            if (i1Var == null) {
                i1Var = new i1(f1Var);
            }
        }
        i1Var.f37533d = this;
        loop0: while (true) {
            Object objR = R();
            if (objR instanceof v0) {
                v0 v0Var = (v0) objR;
                if (v0Var.f37563a) {
                    AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f37535a;
                    while (!atomicReferenceFieldUpdater.compareAndSet(this, objR, i1Var)) {
                        if (atomicReferenceFieldUpdater.get(this) != objR) {
                        }
                    }
                    break loop0;
                }
                s1 s1Var = new s1();
                d1 c1Var = v0Var.f37563a ? s1Var : new c1(s1Var);
                AtomicReferenceFieldUpdater atomicReferenceFieldUpdater2 = f37535a;
                while (!atomicReferenceFieldUpdater2.compareAndSet(this, v0Var, c1Var) && atomicReferenceFieldUpdater2.get(this) == v0Var) {
                }
            } else {
                if (!(objR instanceof d1)) {
                    if (z11) {
                        s sVar = objR instanceof s ? (s) objR : null;
                        f1Var.a(sVar != null ? sVar.f37558a : null);
                    }
                    return u1.f37562a;
                }
                d1 d1Var = (d1) objR;
                s1 s1VarC = d1Var.c();
                if (s1VarC == null) {
                    f0((o1) objR);
                } else {
                    s0 s0Var = u1.f37562a;
                    if (z10 && (objR instanceof c)) {
                        synchronized (objR) {
                            try {
                                thB = ((c) objR).b();
                                if (thB == null || ((f1Var instanceof n) && !((c) objR).e())) {
                                    if (t((d1) objR, s1VarC, i1Var)) {
                                        if (thB == null) {
                                            return i1Var;
                                        }
                                        s0Var = i1Var;
                                    }
                                }
                                cc.r rVar = cc.r.f5602a;
                            } catch (Throwable th2) {
                                throw th2;
                            }
                        }
                        if (thB != null) {
                            if (z11) {
                                f1Var.a(thB);
                            }
                            return s0Var;
                        }
                        if (t(d1Var, s1VarC, i1Var)) {
                            break;
                            break;
                        }
                    } else {
                        thB = null;
                        if (thB != null) {
                            if (z11) {
                                f1Var.a(thB);
                            }
                            return s0Var;
                        }
                        if (t(d1Var, s1VarC, i1Var)) {
                            break;
                        }
                    }
                }
            }
        }
        return i1Var;
    }

    public boolean W() {
        return this instanceof d;
    }

    public final Object X(gc.d<? super cc.r> dVar) {
        Object objR;
        do {
            objR = R();
            if (!(objR instanceof d1)) {
                a1.h.i(dVar.getContext());
                return cc.r.f5602a;
            }
        } while (g0(objR) < 0);
        i iVar = new i(1, androidx.appcompat.widget.i.n(dVar));
        iVar.s();
        iVar.v(new t0(a1.h.n(this, false, new y1(iVar), 3)));
        Object objR2 = iVar.r();
        hc.a aVar = hc.a.f23978a;
        if (objR2 != aVar) {
            objR2 = cc.r.f5602a;
        }
        return objR2 == aVar ? objR2 : cc.r.f5602a;
    }

    public final boolean Y(Object obj) {
        Object objI0;
        do {
            objI0 = i0(R(), obj);
            if (objI0 == j.f37516b) {
                return false;
            }
            if (objI0 == j.f37517c) {
                return true;
            }
        } while (objI0 == j.f37518d);
        y(objI0);
        return true;
    }

    public final Object Z(Object obj) {
        Object objI0;
        do {
            objI0 = i0(R(), obj);
            if (objI0 == j.f37516b) {
                String str = "Job " + this + " is already complete or completing, but is being completed with " + obj;
                s sVar = obj instanceof s ? (s) obj : null;
                throw new IllegalStateException(str, sVar != null ? sVar.f37558a : null);
            }
        } while (objI0 == j.f37518d);
        return objI0;
    }

    @Override // zc.j1, bd.w
    public void a(CancellationException cancellationException) {
        if (cancellationException == null) {
            cancellationException = new k1(F(), null, this);
        }
        D(cancellationException);
    }

    public String a0() {
        return getClass().getSimpleName();
    }

    public final void c0(s1 s1Var, Throwable th2) {
        u uVar = null;
        for (ed.n nVarH = (ed.n) s1Var.g(); !kotlin.jvm.internal.l.a(nVarH, s1Var); nVarH = nVarH.h()) {
            if (nVarH instanceof l1) {
                o1 o1Var = (o1) nVarH;
                try {
                    o1Var.a(th2);
                } catch (Throwable th3) {
                    if (uVar != null) {
                        a1.h.b(uVar, th3);
                    } else {
                        uVar = new u("Exception in completion handler " + o1Var + " for " + this, th3);
                        cc.r rVar = cc.r.f5602a;
                    }
                }
            }
        }
        if (uVar != null) {
            T(uVar);
        }
        E(th2);
    }

    public void d0(Object obj) {
    }

    public void e0() {
    }

    public final void f0(o1 o1Var) {
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater;
        s1 s1Var = new s1();
        o1Var.getClass();
        ed.n.f22560b.set(s1Var, o1Var);
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater2 = ed.n.f22559a;
        atomicReferenceFieldUpdater2.set(s1Var, o1Var);
        loop0: while (o1Var.g() == o1Var) {
            do {
                if (atomicReferenceFieldUpdater2.compareAndSet(o1Var, o1Var, s1Var)) {
                    s1Var.f(o1Var);
                    break loop0;
                }
            } while (atomicReferenceFieldUpdater2.get(o1Var) == o1Var);
        }
        ed.n nVarH = o1Var.h();
        do {
            atomicReferenceFieldUpdater = f37535a;
            if (atomicReferenceFieldUpdater.compareAndSet(this, o1Var, nVarH)) {
                return;
            }
        } while (atomicReferenceFieldUpdater.get(this) == o1Var);
    }

    @Override // gc.f
    public final <R> R fold(R r10, pc.p<? super R, ? super gc.f.b, ? extends R> pVar) {
        return (R) pVar.invoke(r10, this);
    }

    public final int g0(Object obj) {
        boolean z10 = obj instanceof v0;
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f37535a;
        if (z10) {
            if (((v0) obj).f37563a) {
                return 0;
            }
            v0 v0Var = j.f37522h;
            while (!atomicReferenceFieldUpdater.compareAndSet(this, obj, v0Var)) {
                if (atomicReferenceFieldUpdater.get(this) != obj) {
                    return -1;
                }
            }
            e0();
            return 1;
        }
        if (!(obj instanceof c1)) {
            return 0;
        }
        s1 s1Var = ((c1) obj).f37477a;
        while (!atomicReferenceFieldUpdater.compareAndSet(this, obj, s1Var)) {
            if (atomicReferenceFieldUpdater.get(this) != obj) {
                return -1;
            }
        }
        e0();
        return 1;
    }

    @Override // gc.f
    public final <E extends gc.f.b> E get(gc.f.c<E> cVar) {
        return (E) gc.f.b.a.a(this, cVar);
    }

    @Override // gc.f.b
    public final gc.f.c<?> getKey() {
        return j1.a.f37523a;
    }

    @Override // zc.j1
    public final j1 getParent() {
        m mVar = (m) f37536b.get(this);
        if (mVar != null) {
            return mVar.getParent();
        }
        return null;
    }

    public boolean i(Object obj) {
        return Y(obj);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r6v11 */
    /* JADX WARN: Type inference failed for: r6v4 */
    /* JADX WARN: Type inference failed for: r6v5, types: [T, java.lang.Throwable] */
    public final Object i0(Object obj, Object obj2) {
        if (!(obj instanceof d1)) {
            return j.f37516b;
        }
        if (((obj instanceof v0) || (obj instanceof o1)) && !(obj instanceof n) && !(obj2 instanceof s)) {
            d1 d1Var = (d1) obj;
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f37535a;
            Object e1Var = obj2 instanceof d1 ? new e1((d1) obj2) : obj2;
            while (!atomicReferenceFieldUpdater.compareAndSet(this, d1Var, e1Var)) {
                if (atomicReferenceFieldUpdater.get(this) != d1Var) {
                    return j.f37518d;
                }
            }
            d0(obj2);
            I(d1Var, obj2);
            return obj2;
        }
        d1 d1Var2 = (d1) obj;
        s1 s1VarQ = Q(d1Var2);
        if (s1VarQ == null) {
            return j.f37518d;
        }
        n nVarB0 = null;
        c cVar = d1Var2 instanceof c ? (c) d1Var2 : null;
        if (cVar == null) {
            cVar = new c(s1VarQ, null);
        }
        kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
        synchronized (cVar) {
            if (cVar.e()) {
                return j.f37516b;
            }
            c.f37542b.set(cVar, 1);
            if (cVar != d1Var2) {
                AtomicReferenceFieldUpdater atomicReferenceFieldUpdater2 = f37535a;
                while (true) {
                    if (atomicReferenceFieldUpdater2.compareAndSet(this, d1Var2, cVar)) {
                        break;
                    }
                    if (atomicReferenceFieldUpdater2.get(this) != d1Var2) {
                        return j.f37518d;
                    }
                }
            }
            boolean zD = cVar.d();
            s sVar = obj2 instanceof s ? (s) obj2 : null;
            if (sVar != null) {
                cVar.a(sVar.f37558a);
            }
            ?? B = !zD ? cVar.b() : 0;
            a0Var.f27018a = B;
            cc.r rVar = cc.r.f5602a;
            if (B != 0) {
                c0(s1VarQ, B);
            }
            n nVar = d1Var2 instanceof n ? (n) d1Var2 : null;
            if (nVar == null) {
                s1 s1VarC = d1Var2.c();
                if (s1VarC != null) {
                    nVarB0 = b0(s1VarC);
                }
            } else {
                nVarB0 = nVar;
            }
            if (nVarB0 != null) {
                while (true) {
                    if (a1.h.n(nVarB0.f37531e, false, new b(this, cVar, nVarB0, obj2), 1) != u1.f37562a) {
                        return j.f37517c;
                    }
                    nVarB0 = b0(nVarB0);
                    if (nVarB0 == null) {
                    }
                }
            }
            return M(cVar, obj2);
        }
    }

    @Override // zc.j1
    public boolean isActive() {
        Object objR = R();
        return (objR instanceof d1) && ((d1) objR).isActive();
    }

    @Override // zc.j1
    public final boolean isCancelled() {
        Object objR = R();
        if (objR instanceof s) {
            return true;
        }
        return (objR instanceof c) && ((c) objR).d();
    }

    @Override // gc.f
    public final gc.f minusKey(gc.f.c<?> cVar) {
        return gc.f.b.a.b(this, cVar);
    }

    @Override // gc.f
    public final gc.f plus(gc.f fVar) {
        return gc.f.a.a(this, fVar);
    }

    @Override // zc.j1
    public final CancellationException q() {
        CancellationException cancellationException;
        Object objR = R();
        if (!(objR instanceof c)) {
            if (objR instanceof d1) {
                throw new IllegalStateException(("Job is still new or active: " + this).toString());
            }
            if (!(objR instanceof s)) {
                return new k1(getClass().getSimpleName().concat(" has completed normally"), null, this);
            }
            Throwable th2 = ((s) objR).f37558a;
            cancellationException = th2 instanceof CancellationException ? (CancellationException) th2 : null;
            return cancellationException == null ? new k1(F(), th2, this) : cancellationException;
        }
        Throwable thB = ((c) objR).b();
        if (thB == null) {
            throw new IllegalStateException(("Job is still new or active: " + this).toString());
        }
        String strConcat = getClass().getSimpleName().concat(" is cancelling");
        cancellationException = thB instanceof CancellationException ? (CancellationException) thB : null;
        if (cancellationException != null) {
            return cancellationException;
        }
        if (strConcat == null) {
            strConcat = F();
        }
        return new k1(strConcat, thB, this);
    }

    public Object r(gc.d<Object> dVar) {
        return B(dVar);
    }

    @Override // zc.j1
    public final m s(p1 p1Var) {
        return (m) a1.h.n(this, true, new n(p1Var), 2);
    }

    @Override // zc.j1
    public final boolean start() {
        int iG0;
        do {
            iG0 = g0(R());
            if (iG0 == 0) {
                return false;
            }
        } while (iG0 != 1);
        return true;
    }

    public final boolean t(d1 d1Var, s1 s1Var, o1 o1Var) {
        ed.n nVarE;
        q1 q1Var = new q1(o1Var, this, d1Var);
        loop0: while (true) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = ed.n.f22560b;
            nVarE = s1Var.e();
            if (nVarE == null) {
                Object obj = atomicReferenceFieldUpdater.get(s1Var);
                while (true) {
                    nVarE = (ed.n) obj;
                    if (!nVarE.i()) {
                        break;
                    }
                    obj = atomicReferenceFieldUpdater.get(nVarE);
                }
            }
            ed.n.f22560b.set(o1Var, nVarE);
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater2 = ed.n.f22559a;
            atomicReferenceFieldUpdater2.set(o1Var, s1Var);
            q1Var.f22563c = s1Var;
            do {
                if (atomicReferenceFieldUpdater2.compareAndSet(nVarE, s1Var, q1Var)) {
                    break loop0;
                }
            } while (atomicReferenceFieldUpdater2.get(nVarE) == s1Var);
        }
        return q1Var.a(nVarE) == null;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(a0() + '{' + h0(R()) + '}');
        sb2.append('@');
        sb2.append(g0.b(this));
        return sb2.toString();
    }

    @Override // zc.w1
    public final CancellationException v() {
        Throwable thB;
        Object objR = R();
        if (objR instanceof c) {
            thB = ((c) objR).b();
        } else if (objR instanceof s) {
            thB = ((s) objR).f37558a;
        } else {
            if (objR instanceof d1) {
                throw new IllegalStateException(("Cannot be cancelling child in this state: " + objR).toString());
            }
            thB = null;
        }
        CancellationException cancellationException = thB instanceof CancellationException ? (CancellationException) thB : null;
        return cancellationException == null ? new k1("Parent job is ".concat(h0(objR)), thB, this) : cancellationException;
    }

    @Override // zc.j1
    public final s0 w(pc.l<? super Throwable, cc.r> lVar) {
        return V(false, true, new f1.a(lVar));
    }

    @Override // zc.j1
    public final boolean x() {
        return !(R() instanceof d1);
    }

    public void y(Object obj) {
    }

    public void z(Object obj) {
        y(obj);
    }
}
