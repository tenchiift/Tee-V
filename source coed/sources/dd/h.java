package dd;

import cc.r;
import cd.d0;
import java.util.concurrent.atomic.AtomicInteger;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
@ic.e(c = "kotlinx.coroutines.flow.internal.CombineKt$combineInternal$2", f = "Combine.kt", l = {51, 73, 76}, m = "invokeSuspend")
public final class h extends ic.i implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public bd.g f21774a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public byte[] f21775b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f21776c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f21777d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21778e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public /* synthetic */ Object f21779f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ cd.d<Object>[] f21780g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ pc.a<Object[]> f21781h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ d0 f21782i;
    public final /* synthetic */ cd.e<Object> j;

    @ic.e(c = "kotlinx.coroutines.flow.internal.CombineKt$combineInternal$2$1", f = "Combine.kt", l = {28}, m = "invokeSuspend")
    public static final class a extends ic.i implements pc.p<c0, gc.d<? super r>, Object> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f21783a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ cd.d<Object>[] f21784b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ int f21785c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ AtomicInteger f21786d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ bd.b f21787e;

        /* JADX INFO: renamed from: dd.h$a$a, reason: collision with other inner class name */
        public static final class C0214a<T> implements cd.e {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ bd.b f21788a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ int f21789b;

            /* JADX INFO: renamed from: dd.h$a$a$a, reason: collision with other inner class name */
            @ic.e(c = "kotlinx.coroutines.flow.internal.CombineKt$combineInternal$2$1$1", f = "Combine.kt", l = {29, 30}, m = "emit")
            public static final class C0215a extends ic.c {

                /* JADX INFO: renamed from: a, reason: collision with root package name */
                public /* synthetic */ Object f21790a;

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ C0214a<T> f21791b;

                /* JADX INFO: renamed from: c, reason: collision with root package name */
                public int f21792c;

                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                public C0215a(C0214a<? super T> c0214a, gc.d<? super C0215a> dVar) {
                    super(dVar);
                    this.f21791b = c0214a;
                }

                @Override // ic.a
                public final Object invokeSuspend(Object obj) {
                    this.f21790a = obj;
                    this.f21792c |= Integer.MIN_VALUE;
                    return this.f21791b.emit(null, this);
                }
            }

            public C0214a(bd.b bVar, int i10) {
                this.f21788a = bVar;
                this.f21789b = i10;
            }

            /* JADX WARN: Code duplicated, block: B:7:0x0013  */
            /* JADX WARN: Code restructure failed: missing block: B:58:0x00dd, code lost:
            
                if (r11 == r4) goto L59;
             */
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
            @Override // cd.e
            /*
                Code decompiled incorrectly, please refer to instructions dump.
                To view partially-correct code enable 'Show inconsistent code' option in preferences
            */
            public final java.lang.Object emit(T r11, gc.d<? super cc.r> r12) {
                /*
                    Method dump skipped, instruction units count: 227
                    To view this dump change 'Code comments level' option to 'DEBUG'
                */
                throw new UnsupportedOperationException("Method not decompiled: dd.h.a.C0214a.emit(java.lang.Object, gc.d):java.lang.Object");
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(cd.d[] dVarArr, int i10, AtomicInteger atomicInteger, bd.b bVar, gc.d dVar) {
            super(2, dVar);
            this.f21784b = dVarArr;
            this.f21785c = i10;
            this.f21786d = atomicInteger;
            this.f21787e = bVar;
        }

        @Override // ic.a
        public final gc.d<r> create(Object obj, gc.d<?> dVar) {
            return new a(this.f21784b, this.f21785c, this.f21786d, this.f21787e, dVar);
        }

        @Override // pc.p
        public final Object invoke(Object obj, Object obj2) {
            return ((a) create((c0) obj, (gc.d) obj2)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.f21783a;
            AtomicInteger atomicInteger = this.f21786d;
            bd.b bVar = this.f21787e;
            try {
                if (i10 == 0) {
                    cc.l.a(obj);
                    cd.d<Object>[] dVarArr = this.f21784b;
                    int i11 = this.f21785c;
                    cd.d<Object> dVar = dVarArr[i11];
                    C0214a c0214a = new C0214a(bVar, i11);
                    this.f21783a = 1;
                    Object objCollect = dVar.collect(c0214a, this);
                    hc.a aVar = hc.a.f23978a;
                    if (objCollect == aVar) {
                        return aVar;
                    }
                } else {
                    if (i10 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    cc.l.a(obj);
                }
                if (atomicInteger.decrementAndGet() == 0) {
                    bVar.g(null);
                }
                return r.f5602a;
            } catch (Throwable th2) {
                if (atomicInteger.decrementAndGet() == 0) {
                    bVar.g(null);
                }
                throw th2;
            }
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(cd.d[] dVarArr, pc.a aVar, d0 d0Var, cd.e eVar, gc.d dVar) {
        super(2, dVar);
        this.f21780g = dVarArr;
        this.f21781h = aVar;
        this.f21782i = d0Var;
        this.j = eVar;
    }

    @Override // ic.a
    public final gc.d<r> create(Object obj, gc.d<?> dVar) {
        h hVar = new h(this.f21780g, this.f21781h, this.f21782i, this.j, dVar);
        hVar.f21779f = obj;
        return hVar;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((c0) obj, (gc.d) obj2)).invokeSuspend(r.f5602a);
    }

    /* JADX WARN: Code duplicated, block: B:24:0x00b2  */
    /* JADX WARN: Code duplicated, block: B:28:0x00bc  */
    /* JADX WARN: Code duplicated, block: B:31:0x00c1  */
    /* JADX WARN: Code duplicated, block: B:33:0x00c4 A[LOOP:0: B:33:0x00c4->B:57:?, LOOP_START, PHI: r13 r15
      0x00c4: PHI (r13v5 dc.x) = (r13v4 dc.x), (r13v12 dc.x) binds: [B:30:0x00bf, B:57:?] A[DONT_GENERATE, DONT_INLINE]
      0x00c4: PHI (r15v3 int) = (r15v2 int), (r15v4 int) binds: [B:30:0x00bf, B:57:?] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:35:0x00ce  */
    /* JADX WARN: Code duplicated, block: B:38:0x00d4  */
    /* JADX WARN: Code duplicated, block: B:41:0x00e0  */
    /* JADX WARN: Code duplicated, block: B:45:0x00e8  */
    /* JADX WARN: Code duplicated, block: B:47:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:50:0x0109  */
    /* JADX WARN: Code duplicated, block: B:55:0x00e6 A[EDGE_INSN: B:55:0x00e6->B:44:0x00e6 BREAK  A[LOOP:0: B:33:0x00c4->B:57:?], SYNTHETIC] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:51:0x011e -> B:8:0x0029). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:54:0x0124 -> B:21:0x009c). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // ic.a
    public final java.lang.Object invokeSuspend(java.lang.Object r19) {
        /*
            Method dump skipped, instruction units count: 295
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: dd.h.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
