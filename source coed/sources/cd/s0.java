package cd;

import java.util.concurrent.atomic.AtomicReference;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;
import zc.j1;

/* JADX INFO: loaded from: classes3.dex */
public final class s0 extends dd.b implements g0, d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ AtomicReferenceFieldUpdater f5744e = AtomicReferenceFieldUpdater.newUpdater(s0.class, Object.class, "_state$volatile");
    private volatile /* synthetic */ Object _state$volatile;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f5745d;

    @ic.e(c = "kotlinx.coroutines.flow.StateFlowImpl", f = "StateFlow.kt", l = {384, 396, 401}, m = "collect")
    public static final class a extends ic.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public s0 f5746a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public e f5747b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public u0 f5748c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public j1 f5749d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public Object f5750e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public /* synthetic */ Object f5751f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final /* synthetic */ s0<T> f5752g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f5753h;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(s0<T> s0Var, gc.d<? super a> dVar) {
            super(dVar);
            this.f5752g = s0Var;
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) throws Throwable {
            this.f5751f = obj;
            this.f5753h |= Integer.MIN_VALUE;
            this.f5752g.collect(null, this);
            return hc.a.f23978a;
        }
    }

    public s0(Object obj) {
        this._state$volatile = obj;
    }

    @Override // dd.b
    public final dd.d b() {
        return new u0();
    }

    @Override // cd.f0
    public final boolean c(T t10) {
        setValue(t10);
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:61:0x00f6 A[Catch: all -> 0x0038, TryCatch #0 {all -> 0x0038, blocks: (B:14:0x0034, B:36:0x0091, B:38:0x0099, B:41:0x00a0, B:42:0x00a4, B:44:0x00a7, B:54:0x00c8, B:57:0x00d5, B:58:0x00ef, B:64:0x0101, B:67:0x0108, B:61:0x00f6, B:63:0x00fc, B:46:0x00ad, B:50:0x00b4, B:21:0x004d, B:24:0x0058, B:35:0x0082), top: B:72:0x0022 }] */
    /* JADX WARN: Code duplicated, block: B:78:0x00fc A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:79:? A[LOOP:0: B:58:0x00ef->B:79:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r14v0, types: [cd.e, cd.e<? super T>] */
    /* JADX WARN: Type inference failed for: r14v19 */
    /* JADX WARN: Type inference failed for: r14v20 */
    /* JADX WARN: Type inference failed for: r14v4 */
    /* JADX WARN: Type inference failed for: r8v0 */
    /* JADX WARN: Type inference failed for: r8v1, types: [cd.e] */
    /* JADX WARN: Type inference failed for: r8v2, types: [cd.e] */
    /* JADX WARN: Type inference failed for: r8v4, types: [cd.e] */
    /* JADX WARN: Type inference failed for: r8v5 */
    /* JADX WARN: Type inference failed for: r8v6 */
    /* JADX WARN: Type inference failed for: r8v7 */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:56:0x00d4 -> B:36:0x0091). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // cd.d
    public final java.lang.Object collect(cd.e<? super T> r14, gc.d<?> r15) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 273
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: cd.s0.collect(cd.e, gc.d):java.lang.Object");
    }

    @Override // dd.b
    public final dd.d[] d() {
        return new u0[2];
    }

    @Override // cd.f0, cd.e
    public final Object emit(T t10, gc.d<? super cc.r> dVar) {
        setValue(t10);
        return cc.r.f5602a;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0, types: [cd.s0] */
    /* JADX WARN: Type inference failed for: r2v0, types: [T] */
    /* JADX WARN: Type inference failed for: r2v1, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r2v3 */
    /* JADX WARN: Type inference failed for: r2v4 */
    /* JADX WARN: Type inference failed for: r3v0, types: [T] */
    /* JADX WARN: Type inference failed for: r3v1, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r3v2 */
    @Override // cd.g0
    public final boolean f(T t10, T t11) {
        ed.z zVar = dd.m.f21797a;
        ?? r10 = t10;
        if (t10 == 0) {
            r10 = zVar;
        }
        if (t11 == 0) {
            t11 = zVar;
        }
        return g(r10, t11);
    }

    public final boolean g(Object obj, Object obj2) {
        int i10;
        dd.d[] dVarArr;
        ed.z zVar;
        synchronized (this) {
            AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = f5744e;
            Object obj3 = atomicReferenceFieldUpdater.get(this);
            if (obj != null && !kotlin.jvm.internal.l.a(obj3, obj)) {
                return false;
            }
            if (kotlin.jvm.internal.l.a(obj3, obj2)) {
                return true;
            }
            atomicReferenceFieldUpdater.set(this, obj2);
            int i11 = this.f5745d;
            if ((i11 & 1) != 0) {
                this.f5745d = i11 + 2;
                return true;
            }
            int i12 = i11 + 1;
            this.f5745d = i12;
            dd.d[] dVarArr2 = this.f21763a;
            cc.r rVar = cc.r.f5602a;
            while (true) {
                u0[] u0VarArr = (u0[]) dVarArr2;
                if (u0VarArr != null) {
                    for (u0 u0Var : u0VarArr) {
                        if (u0Var != null) {
                            AtomicReference<Object> atomicReference = u0Var.f5764a;
                            while (true) {
                                Object obj4 = atomicReference.get();
                                if (obj4 == null || obj4 == (zVar = t0.f5756b)) {
                                    break;
                                }
                                ed.z zVar2 = t0.f5755a;
                                if (obj4 != zVar2) {
                                    do {
                                        if (atomicReference.compareAndSet(obj4, zVar2)) {
                                            ((zc.i) obj4).resumeWith(cc.r.f5602a);
                                            break;
                                        }
                                    } while (atomicReference.get() == obj4);
                                } else {
                                    do {
                                        if (atomicReference.compareAndSet(obj4, zVar)) {
                                            break;
                                        }
                                    } while (atomicReference.get() == obj4);
                                }
                            }
                        }
                    }
                }
                synchronized (this) {
                    i10 = this.f5745d;
                    if (i10 == i12) {
                        this.f5745d = i12 + 1;
                        return true;
                    }
                    dVarArr = this.f21763a;
                    cc.r rVar2 = cc.r.f5602a;
                }
                dVarArr2 = dVarArr;
                i12 = i10;
            }
        }
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [T, java.lang.Object] */
    @Override // cd.g0, cd.r0
    public final T getValue() {
        ?? r10 = f5744e.get(this);
        if (r10 == dd.m.f21797a) {
            return null;
        }
        return r10;
    }

    @Override // cd.g0
    public final void setValue(T t10) {
        Object obj = t10;
        if (t10 == 0) {
            obj = dd.m.f21797a;
        }
        g(null, obj);
    }
}
