package c5;

import android.os.Handler;
import android.os.Looper;
import android.util.Pair;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class b1 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final m0 f4927d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final g6.u.a f4928e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final com.google.android.exoplayer2.drm.d.a f4929f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final HashMap<c, b> f4930g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HashSet f4931h;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public c7.c0 f4933k;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public g6.c0 f4932i = new g6.c0.a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final IdentityHashMap<g6.o, c> f4925b = new IdentityHashMap<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f4926c = new HashMap();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f4924a = new ArrayList();

    public final class a implements g6.u, com.google.android.exoplayer2.drm.d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final c f4934a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public g6.u.a f4935b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public com.google.android.exoplayer2.drm.d.a f4936c;

        public a(c cVar) {
            this.f4935b = b1.this.f4928e;
            this.f4936c = b1.this.f4929f;
            this.f4934a = cVar;
        }

        @Override // com.google.android.exoplayer2.drm.d
        public final void B(int i10, g6.q.a aVar, int i11) {
            if (a(i10, aVar)) {
                this.f4936c.c(i11);
            }
        }

        @Override // com.google.android.exoplayer2.drm.d
        public final void G(int i10, g6.q.a aVar, Exception exc) {
            if (a(i10, aVar)) {
                this.f4936c.d(exc);
            }
        }

        @Override // g6.u
        public final void K(int i10, g6.q.a aVar, g6.k kVar, g6.n nVar, IOException iOException, boolean z10) {
            if (a(i10, aVar)) {
                this.f4935b.k(kVar, nVar, iOException, z10);
            }
        }

        @Override // com.google.android.exoplayer2.drm.d
        public final void O(int i10, g6.q.a aVar) {
            if (a(i10, aVar)) {
                this.f4936c.b();
            }
        }

        @Override // g6.u
        public final void Q(int i10, g6.q.a aVar, g6.n nVar) {
            if (a(i10, aVar)) {
                this.f4935b.n(nVar);
            }
        }

        @Override // g6.u
        public final void X(int i10, g6.q.a aVar, g6.k kVar, g6.n nVar) {
            if (a(i10, aVar)) {
                this.f4935b.e(kVar, nVar);
            }
        }

        @Override // g6.u
        public final void Y(int i10, g6.q.a aVar, g6.n nVar) {
            if (a(i10, aVar)) {
                this.f4935b.c(nVar);
            }
        }

        public final boolean a(int i10, g6.q.a aVar) {
            c cVar = this.f4934a;
            g6.q.a aVarB = null;
            if (aVar != null) {
                for (int i11 = 0; i11 < cVar.f4943c.size(); i11++) {
                    if (((g6.q.a) cVar.f4943c.get(i11)).f23256d == aVar.f23256d) {
                        Object obj = aVar.f23253a;
                        Object obj2 = cVar.f4942b;
                        int i12 = c5.a.f4912d;
                        aVarB = aVar.b(Pair.create(obj2, obj));
                        break;
                    }
                }
                if (aVarB == null) {
                    return false;
                }
            }
            g6.q.a aVar2 = aVarB;
            int i13 = i10 + cVar.f4944d;
            g6.u.a aVar3 = this.f4935b;
            int i14 = aVar3.f23272a;
            b1 b1Var = b1.this;
            if (i14 != i13 || !d7.j0.a(aVar3.f23273b, aVar2)) {
                this.f4935b = new g6.u.a(b1Var.f4928e.f23274c, i13, aVar2, 0L);
            }
            com.google.android.exoplayer2.drm.d.a aVar4 = this.f4936c;
            if (aVar4.f9528a == i13 && d7.j0.a(aVar4.f9529b, aVar2)) {
                return true;
            }
            this.f4936c = new com.google.android.exoplayer2.drm.d.a(b1Var.f4929f.f9530c, i13, aVar2);
            return true;
        }

        @Override // com.google.android.exoplayer2.drm.d
        public final void l(int i10, g6.q.a aVar) {
            if (a(i10, aVar)) {
                this.f4936c.e();
            }
        }

        @Override // g6.u
        public final void q(int i10, g6.q.a aVar, g6.k kVar, g6.n nVar) {
            if (a(i10, aVar)) {
                this.f4935b.m(kVar, nVar);
            }
        }

        @Override // com.google.android.exoplayer2.drm.d
        public final void s(int i10, g6.q.a aVar) {
            if (a(i10, aVar)) {
                this.f4936c.a();
            }
        }

        @Override // g6.u
        public final void v(int i10, g6.q.a aVar, g6.k kVar, g6.n nVar) {
            if (a(i10, aVar)) {
                this.f4935b.h(kVar, nVar);
            }
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final g6.q f4938a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final a1 f4939b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final a f4940c;

        public b(g6.q qVar, a1 a1Var, a aVar) {
            this.f4938a = qVar;
            this.f4939b = a1Var;
            this.f4940c = aVar;
        }
    }

    public static final class c implements z0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final g6.m f4941a;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f4944d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f4945e;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ArrayList f4943c = new ArrayList();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Object f4942b = new Object();

        public c(g6.q qVar, boolean z10) {
            this.f4941a = new g6.m(qVar, z10);
        }

        @Override // c5.z0
        public final Object a() {
            return this.f4942b;
        }

        @Override // c5.z0
        public final q1 b() {
            return this.f4941a.f23237n;
        }
    }

    public b1(m0 m0Var, d5.a aVar, Handler handler) {
        this.f4927d = m0Var;
        g6.u.a aVar2 = new g6.u.a();
        this.f4928e = aVar2;
        com.google.android.exoplayer2.drm.d.a aVar3 = new com.google.android.exoplayer2.drm.d.a();
        this.f4929f = aVar3;
        this.f4930g = new HashMap<>();
        this.f4931h = new HashSet();
        if (aVar != null) {
            g6.u.a.C0232a c0232a = new g6.u.a.C0232a();
            c0232a.f23276a = handler;
            c0232a.f23277b = aVar;
            aVar2.f23274c.add(c0232a);
            com.google.android.exoplayer2.drm.d.a.C0084a c0084a = new com.google.android.exoplayer2.drm.d.a.C0084a();
            c0084a.f9531a = handler;
            c0084a.f9532b = aVar;
            aVar3.f9530c.add(c0084a);
        }
    }

    public final q1 a(int i10, ArrayList arrayList, g6.c0 c0Var) {
        if (!arrayList.isEmpty()) {
            this.f4932i = c0Var;
            for (int i11 = i10; i11 < arrayList.size() + i10; i11++) {
                c cVar = (c) arrayList.get(i11 - i10);
                ArrayList arrayList2 = this.f4924a;
                if (i11 > 0) {
                    c cVar2 = (c) arrayList2.get(i11 - 1);
                    cVar.f4944d = cVar2.f4941a.f23237n.f23219b.o() + cVar2.f4944d;
                    cVar.f4945e = false;
                    cVar.f4943c.clear();
                } else {
                    cVar.f4944d = 0;
                    cVar.f4945e = false;
                    cVar.f4943c.clear();
                }
                int iO = cVar.f4941a.f23237n.f23219b.o();
                for (int i12 = i11; i12 < arrayList2.size(); i12++) {
                    ((c) arrayList2.get(i12)).f4944d += iO;
                }
                arrayList2.add(i11, cVar);
                this.f4926c.put(cVar.f4942b, cVar);
                if (this.j) {
                    e(cVar);
                    if (this.f4925b.isEmpty()) {
                        this.f4931h.add(cVar);
                    } else {
                        b bVar = this.f4930g.get(cVar);
                        if (bVar != null) {
                            bVar.f4938a.g(bVar.f4939b);
                        }
                    }
                }
            }
        }
        return b();
    }

    public final q1 b() {
        ArrayList arrayList = this.f4924a;
        if (arrayList.isEmpty()) {
            return q1.f5213a;
        }
        int iO = 0;
        for (int i10 = 0; i10 < arrayList.size(); i10++) {
            c cVar = (c) arrayList.get(i10);
            cVar.f4944d = iO;
            iO += cVar.f4941a.f23237n.f23219b.o();
        }
        return new i1(arrayList, this.f4932i);
    }

    public final void c() {
        Iterator it = this.f4931h.iterator();
        while (it.hasNext()) {
            c cVar = (c) it.next();
            if (cVar.f4943c.isEmpty()) {
                b bVar = this.f4930g.get(cVar);
                if (bVar != null) {
                    bVar.f4938a.g(bVar.f4939b);
                }
                it.remove();
            }
        }
    }

    public final void d(c cVar) {
        if (cVar.f4945e && cVar.f4943c.isEmpty()) {
            b bVarRemove = this.f4930g.remove(cVar);
            bVarRemove.getClass();
            a aVar = bVarRemove.f4940c;
            g6.q qVar = bVarRemove.f4938a;
            qVar.f(bVarRemove.f4939b);
            qVar.b(aVar);
            qVar.j(aVar);
            this.f4931h.remove(cVar);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0, types: [c5.a1, g6.q$b] */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void e(c cVar) {
        g6.m mVar = cVar.f4941a;
        ?? r10 = new g6.q.b() { // from class: c5.a1
            @Override // g6.q.b
            public final void a(g6.a aVar, q1 q1Var) {
                this.f4916a.f4927d.f5105g.k(22);
            }
        };
        a aVar = new a(cVar);
        this.f4930g.put(cVar, new b(mVar, r10, aVar));
        int i10 = d7.j0.f21513a;
        Looper looperMyLooper = Looper.myLooper();
        if (looperMyLooper == null) {
            looperMyLooper = Looper.getMainLooper();
        }
        mVar.a(new Handler(looperMyLooper, null), aVar);
        Looper looperMyLooper2 = Looper.myLooper();
        if (looperMyLooper2 == null) {
            looperMyLooper2 = Looper.getMainLooper();
        }
        mVar.i(new Handler(looperMyLooper2, null), aVar);
        mVar.e(r10, this.f4933k);
    }

    public final void f(g6.o oVar) {
        IdentityHashMap<g6.o, c> identityHashMap = this.f4925b;
        c cVarRemove = identityHashMap.remove(oVar);
        cVarRemove.getClass();
        cVarRemove.f4941a.l(oVar);
        cVarRemove.f4943c.remove(((g6.l) oVar).f23226a);
        if (!identityHashMap.isEmpty()) {
            c();
        }
        d(cVarRemove);
    }

    public final void g(int i10, int i11) {
        for (int i12 = i11 - 1; i12 >= i10; i12--) {
            ArrayList arrayList = this.f4924a;
            c cVar = (c) arrayList.remove(i12);
            this.f4926c.remove(cVar.f4942b);
            int i13 = -cVar.f4941a.f23237n.f23219b.o();
            for (int i14 = i12; i14 < arrayList.size(); i14++) {
                ((c) arrayList.get(i14)).f4944d += i13;
            }
            cVar.f4945e = true;
            if (this.j) {
                d(cVar);
            }
        }
    }
}
