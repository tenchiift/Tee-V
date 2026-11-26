package a1;

import cd.s0;
import cd.t0;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class r<T> implements i<T> {
    public static final LinkedHashSet j = new LinkedHashSet();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final Object f214k = new Object();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final kotlin.jvm.internal.m f215a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final n<T> f216b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a1.b<T> f217c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final cd.i0 f218d = new cd.i0(new v(this, null));

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f219e = ".tmp";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final cc.n f220f = new cc.n(new x(this));

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final s0 f221g = t0.a(k0.f202a);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List<? extends pc.p<? super l<T>, ? super gc.d<? super cc.r>, ? extends Object>> f222h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final q<a<T>> f223i;

    public static abstract class a<T> {

        /* JADX INFO: renamed from: a1.r$a$a, reason: collision with other inner class name */
        public static final class C0000a<T> extends a<T> {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final j0<T> f224a;

            public C0000a(j0<T> j0Var) {
                this.f224a = j0Var;
            }
        }

        public static final class b<T> extends a<T> {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final ic.i f225a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final zc.p f226b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final j0<T> f227c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final gc.f f228d;

            /* JADX WARN: Multi-variable type inference failed */
            public b(pc.p pVar, zc.p pVar2, j0 j0Var, gc.f fVar) {
                this.f225a = (ic.i) pVar;
                this.f226b = pVar2;
                this.f227c = j0Var;
                this.f228d = fVar;
            }
        }
    }

    public static final class b extends OutputStream {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final FileOutputStream f229a;

        public b(FileOutputStream fileOutputStream) {
            this.f229a = fileOutputStream;
        }

        @Override // java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
        public final void close() {
        }

        @Override // java.io.OutputStream, java.io.Flushable
        public final void flush() throws IOException {
            this.f229a.flush();
        }

        @Override // java.io.OutputStream
        public final void write(int i10) throws IOException {
            this.f229a.write(i10);
        }

        @Override // java.io.OutputStream
        public final void write(byte[] bArr) throws IOException {
            this.f229a.write(bArr);
        }

        @Override // java.io.OutputStream
        public final void write(byte[] bArr, int i10, int i11) throws IOException {
            this.f229a.write(bArr, i10, i11);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public r(pc.a aVar, n nVar, List list, a1.b bVar, ed.e eVar) {
        this.f215a = (kotlin.jvm.internal.m) aVar;
        this.f216b = nVar;
        this.f217c = bVar;
        this.f222h = dc.s.x0(list);
        this.f223i = new q(eVar, new s(this, 0), t.f232a, new u(this, null));
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Code restructure failed: missing block: B:43:0x00a0, code lost:
    
        if (r8 == r5) goto L44;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v10, types: [ic.i, pc.p] */
    /* JADX WARN: Type inference failed for: r1v3, types: [ic.i, pc.p] */
    /* JADX WARN: Type inference failed for: r8v0, types: [a1.r] */
    /* JADX WARN: Type inference failed for: r8v12 */
    /* JADX WARN: Type inference failed for: r8v13 */
    /* JADX WARN: Type inference failed for: r8v19 */
    /* JADX WARN: Type inference failed for: r8v20 */
    /* JADX WARN: Type inference failed for: r8v21 */
    /* JADX WARN: Type inference failed for: r8v4 */
    /* JADX WARN: Type inference failed for: r8v6 */
    /* JADX WARN: Type inference failed for: r8v7, types: [a1.r] */
    /* JADX WARN: Type inference failed for: r8v9, types: [zc.o] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public static final java.lang.Object b(a1.r r8, a1.r.a.b r9, ic.c r10) {
        /*
            Method dump skipped, instruction units count: 204
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: a1.r.b(a1.r, a1.r$a$b, ic.c):java.lang.Object");
    }

    @Override // a1.i
    public final Object a(pc.p<? super T, ? super gc.d<? super T>, ? extends Object> pVar, gc.d<? super T> dVar) throws Throwable {
        zc.p pVarA = com.google.android.gms.common.api.internal.n.a();
        this.f223i.a(new a.b(pVar, pVarA, (j0) this.f221g.getValue(), dVar.getContext()));
        return pVarA.B(dVar);
    }

    public final File c() {
        return (File) this.f220f.getValue();
    }

    /* JADX WARN: Code duplicated, block: B:35:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:42:0x010c  */
    /* JADX WARN: Code duplicated, block: B:46:0x011c  */
    /* JADX WARN: Code duplicated, block: B:47:0x0121  */
    /* JADX WARN: Code duplicated, block: B:56:0x010b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:58:? A[LOOP:0: B:33:0x00d0->B:58:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object d(ic.c cVar) {
        z zVar;
        id.a dVar;
        kotlin.jvm.internal.a0 a0Var;
        r<T> rVar;
        kotlin.jvm.internal.a0 a0Var2;
        r<T> rVar2;
        kotlin.jvm.internal.a0 a0Var3;
        b0 b0Var;
        Iterator<T> it;
        id.a aVar;
        kotlin.jvm.internal.w wVar;
        kotlin.jvm.internal.a0 a0Var4;
        id.a aVar2;
        r<T> rVar3;
        kotlin.jvm.internal.w wVar2;
        pc.p pVar;
        T t10;
        int iHashCode;
        if (cVar instanceof z) {
            zVar = (z) cVar;
            int i10 = zVar.f260i;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                zVar.f260i = i10 - Integer.MIN_VALUE;
            } else {
                zVar = new z(this, cVar);
            }
        } else {
            zVar = new z(this, cVar);
        }
        T t11 = (T) zVar.f258g;
        int i11 = zVar.f260i;
        hc.a aVar3 = hc.a.f23978a;
        if (i11 == 0) {
            cc.l.a(t11);
            s0 s0Var = this.f221g;
            if (!kotlin.jvm.internal.l.a(s0Var.getValue(), k0.f202a) && !(s0Var.getValue() instanceof m)) {
                throw new IllegalStateException("Check failed.");
            }
            dVar = new id.d();
            a0Var = new kotlin.jvm.internal.a0();
            zVar.f252a = this;
            zVar.f253b = dVar;
            zVar.f254c = a0Var;
            zVar.f255d = a0Var;
            zVar.f260i = 1;
            t11 = (T) h(zVar);
            if (t11 != aVar3) {
                rVar = this;
                a0Var2 = a0Var;
            }
            return aVar3;
        }
        if (i11 == 1) {
            a0Var = (kotlin.jvm.internal.a0) zVar.f255d;
            a0Var2 = (kotlin.jvm.internal.a0) zVar.f254c;
            dVar = (id.a) zVar.f253b;
            rVar = zVar.f252a;
            cc.l.a(t11);
        } else {
            if (i11 == 2) {
                it = zVar.f257f;
                b0Var = zVar.f256e;
                wVar = (kotlin.jvm.internal.w) zVar.f255d;
                a0Var3 = (kotlin.jvm.internal.a0) zVar.f254c;
                aVar = (id.a) zVar.f253b;
                rVar2 = zVar.f252a;
                cc.l.a(t11);
                while (it.hasNext()) {
                    pVar = (pc.p) it.next();
                    zVar.f252a = rVar2;
                    zVar.f253b = aVar;
                    zVar.f254c = a0Var3;
                    zVar.f255d = wVar;
                    zVar.f256e = b0Var;
                    zVar.f257f = it;
                    zVar.f260i = 2;
                    if (pVar.invoke(b0Var, zVar) == aVar3) {
                        return aVar3;
                    }
                }
                a0Var4 = a0Var3;
                aVar2 = aVar;
                rVar3 = rVar2;
                rVar3.f222h = null;
                zVar.f252a = rVar3;
                zVar.f253b = a0Var4;
                zVar.f254c = wVar;
                zVar.f255d = aVar2;
                zVar.f256e = null;
                zVar.f257f = null;
                zVar.f260i = 3;
                if (aVar2.c(zVar) != aVar3) {
                    wVar2 = wVar;
                }
                return aVar3;
            }
            if (i11 != 3) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            aVar2 = (id.a) zVar.f255d;
            wVar2 = (kotlin.jvm.internal.w) zVar.f254c;
            a0Var4 = (kotlin.jvm.internal.a0) zVar.f253b;
            rVar3 = zVar.f252a;
            cc.l.a(t11);
        }
        try {
            wVar2.f27027a = true;
            cc.r rVar4 = cc.r.f5602a;
            aVar2.b(null);
            s0 s0Var2 = rVar3.f221g;
            t10 = a0Var4.f27018a;
            if (t10 != null) {
                iHashCode = t10.hashCode();
            } else {
                iHashCode = 0;
            }
            c cVar2 = new c(t10, iHashCode);
            s0Var2.getClass();
            s0Var2.g(null, cVar2);
            return cc.r.f5602a;
        } catch (Throwable th2) {
            aVar2.b(null);
            throw th2;
        }
        a0Var.f27018a = t11;
        kotlin.jvm.internal.w wVar3 = new kotlin.jvm.internal.w();
        b0 b0Var2 = new b0(dVar, wVar3, a0Var2, rVar);
        List<? extends pc.p<? super l<T>, ? super gc.d<? super cc.r>, ? extends Object>> list = rVar.f222h;
        if (list == null) {
            a0Var4 = a0Var2;
            aVar2 = dVar;
            wVar = wVar3;
            rVar3 = rVar;
        } else {
            rVar2 = rVar;
            a0Var3 = a0Var2;
            b0Var = b0Var2;
            it = list.iterator();
            aVar = dVar;
            wVar = wVar3;
            while (it.hasNext()) {
                pVar = (pc.p) it.next();
                zVar.f252a = rVar2;
                zVar.f253b = aVar;
                zVar.f254c = a0Var3;
                zVar.f255d = wVar;
                zVar.f256e = b0Var;
                zVar.f257f = it;
                zVar.f260i = 2;
                if (pVar.invoke(b0Var, zVar) == aVar3) {
                    return aVar3;
                }
            }
            a0Var4 = a0Var3;
            aVar2 = aVar;
            rVar3 = rVar2;
        }
        rVar3.f222h = null;
        zVar.f252a = rVar3;
        zVar.f253b = a0Var4;
        zVar.f254c = wVar;
        zVar.f255d = aVar2;
        zVar.f256e = null;
        zVar.f257f = null;
        zVar.f260i = 3;
        if (aVar2.c(zVar) != aVar3) {
            wVar2 = wVar;
            wVar2.f27027a = true;
            cc.r rVar5 = cc.r.f5602a;
            aVar2.b(null);
            s0 s0Var3 = rVar3.f221g;
            t10 = a0Var4.f27018a;
            if (t10 != null) {
                iHashCode = t10.hashCode();
            } else {
                iHashCode = 0;
            }
            c cVar3 = new c(t10, iHashCode);
            s0Var3.getClass();
            s0Var3.g(null, cVar3);
            return cc.r.f5602a;
        }
        return aVar3;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object e(ic.c cVar) throws Throwable {
        c0 c0Var;
        r<T> rVar;
        if (cVar instanceof c0) {
            c0Var = (c0) cVar;
            int i10 = c0Var.f154d;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                c0Var.f154d = i10 - Integer.MIN_VALUE;
            } else {
                c0Var = new c0(this, cVar);
            }
        } else {
            c0Var = new c0(this, cVar);
        }
        Object obj = c0Var.f152b;
        int i11 = c0Var.f154d;
        if (i11 != 0) {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            rVar = c0Var.f151a;
            try {
                cc.l.a(obj);
                return cc.r.f5602a;
            } catch (Throwable th2) {
                th = th2;
                s0 s0Var = rVar.f221g;
                m mVar = new m(th);
                s0Var.getClass();
                s0Var.g(null, mVar);
                throw th;
            }
        }
        cc.l.a(obj);
        try {
            c0Var.f151a = this;
            c0Var.f154d = 1;
            Object objD = d(c0Var);
            hc.a aVar = hc.a.f23978a;
            if (objD == aVar) {
                return aVar;
            }
            return cc.r.f5602a;
        } catch (Throwable th3) {
            th = th3;
            rVar = this;
            s0 s0Var2 = rVar.f221g;
            m mVar2 = new m(th);
            s0Var2.getClass();
            s0Var2.g(null, mVar2);
            throw th;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object f(ic.c cVar) {
        d0 d0Var;
        r<T> rVar;
        if (cVar instanceof d0) {
            d0Var = (d0) cVar;
            int i10 = d0Var.f158d;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                d0Var.f158d = i10 - Integer.MIN_VALUE;
            } else {
                d0Var = new d0(this, cVar);
            }
        } else {
            d0Var = new d0(this, cVar);
        }
        Object obj = d0Var.f156b;
        int i11 = d0Var.f158d;
        if (i11 == 0) {
            cc.l.a(obj);
            try {
                d0Var.f155a = this;
                d0Var.f158d = 1;
                Object objD = d(d0Var);
                hc.a aVar = hc.a.f23978a;
                if (objD == aVar) {
                    return aVar;
                }
            } catch (Throwable th2) {
                th = th2;
                rVar = this;
                s0 s0Var = rVar.f221g;
                m mVar = new m(th);
                s0Var.getClass();
                s0Var.g(null, mVar);
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            rVar = d0Var.f155a;
            try {
                cc.l.a(obj);
            } catch (Throwable th3) {
                th = th3;
                s0 s0Var2 = rVar.f221g;
                m mVar2 = new m(th);
                s0Var2.getClass();
                s0Var2.g(null, mVar2);
            }
        }
        return cc.r.f5602a;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v11, types: [a1.r] */
    /* JADX WARN: Type inference failed for: r0v14 */
    /* JADX WARN: Type inference failed for: r0v15 */
    /* JADX WARN: Type inference failed for: r0v2, types: [a1.e0, gc.d] */
    /* JADX WARN: Type inference failed for: r0v3 */
    /* JADX WARN: Type inference failed for: r0v4, types: [a1.r] */
    /* JADX WARN: Type inference failed for: r0v5 */
    /* JADX WARN: Type inference failed for: r0v6 */
    /* JADX WARN: Type inference failed for: r0v9 */
    /* JADX WARN: Type inference failed for: r5v9, types: [a1.n, a1.n<T>] */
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
    public final Object g(ic.c cVar) throws FileNotFoundException {
        ?? e0Var;
        FileInputStream fileInputStream;
        if (cVar instanceof e0) {
            e0 e0Var2 = (e0) cVar;
            int i10 = e0Var2.f166e;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                e0Var2.f166e = i10 - Integer.MIN_VALUE;
                e0Var = e0Var2;
            } else {
                e0Var = new e0(this, cVar);
            }
        } else {
            e0Var = new e0(this, cVar);
        }
        Object from = e0Var.f164c;
        int i11 = e0Var.f166e;
        try {
            if (i11 != 0) {
                if (i11 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                fileInputStream = e0Var.f163b;
                e0Var = e0Var.f162a;
                try {
                    cc.l.a(from);
                    jd.a.c(fileInputStream, null);
                    return from;
                } catch (Throwable th2) {
                    th = th2;
                    try {
                        throw th;
                    } catch (Throwable th3) {
                        jd.a.c(fileInputStream, th);
                        throw th3;
                    }
                }
            }
            cc.l.a(from);
            try {
                fileInputStream = new FileInputStream(c());
                try {
                    n<T> nVar = this.f216b;
                    e0Var.f162a = this;
                    e0Var.f163b = fileInputStream;
                    e0Var.f166e = 1;
                    from = nVar.readFrom(fileInputStream, e0Var);
                    hc.a aVar = hc.a.f23978a;
                    if (from == aVar) {
                        return aVar;
                    }
                    jd.a.c(fileInputStream, null);
                    return from;
                } catch (Throwable th4) {
                    th = th4;
                    e0Var = this;
                    throw th;
                }
            } catch (FileNotFoundException e10) {
                e = e10;
                e0Var = this;
                if (e0Var.c().exists()) {
                    throw e;
                }
                return e0Var.f216b.getDefaultValue();
            }
        } catch (FileNotFoundException e11) {
            e = e11;
        }
    }

    @Override // a1.i
    public final cd.i0 getData() {
        return this.f218d;
    }

    /* JADX WARN: Code duplicated, block: B:36:0x0073  */
    /* JADX WARN: Code duplicated, block: B:39:0x0083 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:40:0x0084 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object h(ic.c cVar) throws FileNotFoundException, a1.a {
        f0 f0Var;
        r<T> rVar;
        Object objA;
        a1.a aVar;
        r<T> rVar2;
        a1.a aVar2;
        if (cVar instanceof f0) {
            f0Var = (f0) cVar;
            int i10 = f0Var.f175e;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                f0Var.f175e = i10 - Integer.MIN_VALUE;
            } else {
                f0Var = new f0(this, cVar);
            }
        } else {
            f0Var = new f0(this, cVar);
        }
        Object obj = f0Var.f173c;
        int i11 = f0Var.f175e;
        hc.a aVar3 = hc.a.f23978a;
        if (i11 == 0) {
            cc.l.a(obj);
            try {
                f0Var.f171a = this;
                f0Var.f175e = 1;
                Object objG = g(f0Var);
                if (objG == aVar3) {
                    return aVar3;
                }
                return objG;
            } catch (a1.a e10) {
                e = e10;
                rVar = this;
                a1.b<T> bVar = rVar.f217c;
                f0Var.f171a = rVar;
                f0Var.f172b = e;
                f0Var.f175e = 2;
                objA = bVar.a(e);
                if (objA != aVar3) {
                    r<T> rVar3 = rVar;
                    aVar = e;
                    obj = objA;
                    rVar2 = rVar3;
                    f0Var.f171a = aVar;
                    f0Var.f172b = obj;
                    f0Var.f175e = 3;
                    if (rVar2.j(obj, f0Var) == aVar3) {
                        return obj;
                    }
                }
            }
        } else {
            if (i11 != 1) {
                if (i11 == 2) {
                    aVar = (a1.a) f0Var.f172b;
                    rVar2 = (r) f0Var.f171a;
                    cc.l.a(obj);
                    try {
                        f0Var.f171a = aVar;
                        f0Var.f172b = obj;
                        f0Var.f175e = 3;
                        if (rVar2.j(obj, f0Var) == aVar3) {
                            return aVar3;
                        }
                        return obj;
                    } catch (IOException e11) {
                        e = e11;
                        aVar2 = aVar;
                    }
                } else {
                    if (i11 != 3) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    Object obj2 = f0Var.f172b;
                    aVar2 = (a1.a) f0Var.f171a;
                    try {
                        cc.l.a(obj);
                        return obj2;
                    } catch (IOException e12) {
                        e = e12;
                    }
                }
                h.b(aVar2, e);
                throw aVar2;
            }
            rVar = (r) f0Var.f171a;
            try {
                cc.l.a(obj);
                return obj;
            } catch (a1.a e13) {
                e = e13;
            }
        }
        a1.b<T> bVar2 = rVar.f217c;
        f0Var.f171a = rVar;
        f0Var.f172b = e;
        f0Var.f175e = 2;
        objA = bVar2.a(e);
        if (objA != aVar3) {
            r<T> rVar4 = rVar;
            aVar = e;
            obj = objA;
            rVar2 = rVar4;
            f0Var.f171a = aVar;
            f0Var.f172b = obj;
            f0Var.f175e = 3;
            if (rVar2.j(obj, f0Var) == aVar3) {
                return obj;
            }
        }
        return aVar3;
    }

    /* JADX WARN: Code duplicated, block: B:41:0x00a6  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object i(pc.p pVar, gc.f fVar, ic.c cVar) {
        g0 g0Var;
        c cVar2;
        Object obj;
        r<T> rVar;
        Object obj2;
        r<T> rVar2;
        if (cVar instanceof g0) {
            g0Var = (g0) cVar;
            int i10 = g0Var.f190f;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                g0Var.f190f = i10 - Integer.MIN_VALUE;
            } else {
                g0Var = new g0(this, cVar);
            }
        } else {
            g0Var = new g0(this, cVar);
        }
        Object obj3 = g0Var.f188d;
        int i11 = g0Var.f190f;
        hc.a aVar = hc.a.f23978a;
        if (i11 != 0) {
            if (i11 == 1) {
                obj = g0Var.f187c;
                cVar2 = (c) g0Var.f186b;
                rVar = g0Var.f185a;
                cc.l.a(obj3);
            } else {
                if (i11 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                obj2 = g0Var.f186b;
                rVar2 = g0Var.f185a;
                cc.l.a(obj3);
            }
            s0 s0Var = rVar2.f221g;
            c cVar3 = new c(obj2, obj2 != null ? obj2.hashCode() : 0);
            s0Var.getClass();
            s0Var.g(null, cVar3);
            return obj2;
        }
        cc.l.a(obj3);
        c cVar4 = (c) this.f221g.getValue();
        T t10 = cVar4.f149a;
        if ((t10 != null ? t10.hashCode() : 0) != cVar4.f150b) {
            throw new IllegalStateException("Data in DataStore was mutated but DataStore is only compatible with Immutable types.");
        }
        T t11 = cVar4.f149a;
        h0 h0Var = new h0(pVar, t11, null);
        g0Var.f185a = this;
        g0Var.f186b = cVar4;
        g0Var.f187c = t11;
        g0Var.f190f = 1;
        Object objD = zc.f.d(fVar, h0Var, g0Var);
        if (objD != aVar) {
            cVar2 = cVar4;
            obj3 = objD;
            obj = t11;
            rVar = this;
        }
        return aVar;
        T t12 = cVar2.f149a;
        if ((t12 != null ? t12.hashCode() : 0) != cVar2.f150b) {
            throw new IllegalStateException("Data in DataStore was mutated but DataStore is only compatible with Immutable types.");
        }
        if (kotlin.jvm.internal.l.a(obj, obj3)) {
            return obj;
        }
        g0Var.f185a = rVar;
        g0Var.f186b = obj3;
        g0Var.f187c = null;
        g0Var.f190f = 2;
        if (rVar.j(obj3, g0Var) != aVar) {
            obj2 = obj3;
            rVar2 = rVar;
            s0 s0Var2 = rVar2.f221g;
            c cVar5 = new c(obj2, obj2 != null ? obj2.hashCode() : 0);
            s0Var2.getClass();
            s0Var2.g(null, cVar5);
            return obj2;
        }
        return aVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0015  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v1 */
    /* JADX WARN: Type inference failed for: r3v2 */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    /* JADX WARN: Type inference failed for: r3v5 */
    /* JADX WARN: Type inference failed for: r3v6, types: [java.io.File, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r3v7, types: [java.io.File] */
    /* JADX WARN: Type inference failed for: r3v8 */
    /* JADX WARN: Type inference failed for: r8v2 */
    /* JADX WARN: Type inference failed for: r8v3, types: [java.io.File] */
    /* JADX WARN: Type inference failed for: r8v5, types: [java.io.File] */
    /* JADX WARN: Type inference failed for: r8v8, types: [java.lang.StringBuilder] */
    public final Object j(Object obj, ic.c cVar) throws IOException {
        i0 i0Var;
        ?? file;
        FileOutputStream fileOutputStream;
        r<T> rVar;
        FileOutputStream fileOutputStream2;
        if (cVar instanceof i0) {
            i0Var = (i0) cVar;
            int i10 = i0Var.f200g;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                i0Var.f200g = i10 - Integer.MIN_VALUE;
            } else {
                i0Var = new i0(this, cVar);
            }
        } else {
            i0Var = new i0(this, cVar);
        }
        Object obj2 = i0Var.f198e;
        int i11 = i0Var.f200g;
        ?? r10 = 1;
        try {
            if (i11 == 0) {
                cc.l.a(obj2);
                File fileC = c();
                File parentFile = fileC.getCanonicalFile().getParentFile();
                if (parentFile != null) {
                    parentFile.mkdirs();
                    if (!parentFile.isDirectory()) {
                        throw new IOException("Unable to create parent directories of " + fileC);
                    }
                }
                file = new File(c().getAbsolutePath() + ((Object) this.f219e));
                try {
                    fileOutputStream = new FileOutputStream((File) file);
                    try {
                        n<T> nVar = this.f216b;
                        b bVar = new b(fileOutputStream);
                        i0Var.f194a = this;
                        i0Var.f195b = file;
                        i0Var.f196c = fileOutputStream;
                        i0Var.f197d = fileOutputStream;
                        i0Var.f200g = 1;
                        Object objWriteTo = nVar.writeTo(obj, bVar, i0Var);
                        hc.a aVar = hc.a.f23978a;
                        if (objWriteTo == aVar) {
                            return aVar;
                        }
                        rVar = this;
                        r10 = file;
                        fileOutputStream2 = fileOutputStream;
                    } catch (Throwable th2) {
                        th = th2;
                        r10 = file;
                        throw th;
                    }
                } catch (IOException e10) {
                    e = e10;
                    if (file.exists()) {
                        file.delete();
                    }
                    throw e;
                }
            } else {
                if (i11 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                fileOutputStream2 = i0Var.f197d;
                fileOutputStream = i0Var.f196c;
                r10 = i0Var.f195b;
                rVar = i0Var.f194a;
                try {
                    cc.l.a(obj2);
                    r10 = r10;
                } catch (Throwable th3) {
                    th = th3;
                    try {
                        throw th;
                    } catch (Throwable th4) {
                        jd.a.c(fileOutputStream, th);
                        throw th4;
                    }
                }
            }
            fileOutputStream2.getFD().sync();
            cc.r rVar2 = cc.r.f5602a;
            jd.a.c(fileOutputStream, null);
            if (r10.renameTo(rVar.c())) {
                return cc.r.f5602a;
            }
            throw new IOException("Unable to rename " + r10 + ".This likely means that there are multiple instances of DataStore for this file. Ensure that you are only creating a single instance of datastore for this file.");
        } catch (IOException e11) {
            e = e11;
            file = r10;
        }
    }
}
