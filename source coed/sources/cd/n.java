package cd;

/* JADX INFO: loaded from: classes3.dex */
public final class n implements e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ e<T> f5697a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.a0<Throwable> f5698b;

    @ic.e(c = "kotlinx.coroutines.flow.FlowKt__ErrorsKt$catchImpl$2", f = "Errors.kt", l = {154}, m = "emit")
    public static final class a extends ic.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public n f5699a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public /* synthetic */ Object f5700b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ n<T> f5701c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f5702d;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public a(n<? super T> nVar, gc.d<? super a> dVar) {
            super(dVar);
            this.f5701c = nVar;
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.f5700b = obj;
            this.f5702d |= Integer.MIN_VALUE;
            return this.f5701c.emit(null, this);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public n(e<? super T> eVar, kotlin.jvm.internal.a0<Throwable> a0Var) {
        this.f5697a = eVar;
        this.f5698b = a0Var;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Type inference failed for: r6v2, types: [java.lang.Throwable] */
    /* JADX WARN: Type inference failed for: r6v5, types: [T, java.lang.Throwable] */
    /* JADX WARN: Type inference failed for: r6v7, types: [java.lang.Throwable] */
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
    public final Object emit(T t10, gc.d<? super cc.r> dVar) {
        a aVar;
        n nVar;
        if (dVar instanceof a) {
            aVar = (a) dVar;
            int i10 = aVar.f5702d;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                aVar.f5702d = i10 - Integer.MIN_VALUE;
            } else {
                aVar = new a(this, dVar);
            }
        } else {
            aVar = new a(this, dVar);
        }
        Object obj = aVar.f5700b;
        int i11 = aVar.f5702d;
        if (i11 != 0) {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            nVar = aVar.f5699a;
            try {
                cc.l.a(obj);
                return cc.r.f5602a;
            } catch (Throwable th2) {
                th = th2;
                nVar.f5698b.f27018a = th;
                throw th;
            }
        }
        cc.l.a(obj);
        try {
            e<T> eVar = this.f5697a;
            aVar.f5699a = this;
            aVar.f5702d = 1;
            Object objEmit = eVar.emit(t10, aVar);
            Object obj2 = hc.a.f23978a;
            if (objEmit == obj2) {
                return obj2;
            }
            return cc.r.f5602a;
        } catch (Throwable th3) {
            th = th3;
            nVar = this;
            nVar.f5698b.f27018a = th;
            throw th;
        }
    }
}
