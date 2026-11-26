package cd;

/* JADX INFO: loaded from: classes3.dex */
public final class r implements e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.y f5728a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ e<T> f5729b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f5730c;

    @ic.e(c = "kotlinx.coroutines.flow.FlowKt__LimitKt$take$2$1", f = "Limit.kt", l = {58, 60}, m = "emit")
    public static final class a extends ic.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public /* synthetic */ Object f5731a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ r<T> f5732b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f5733c;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public a(r<? super T> rVar, gc.d<? super a> dVar) {
            super(dVar);
            this.f5732b = rVar;
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.f5731a = obj;
            this.f5733c |= Integer.MIN_VALUE;
            return this.f5732b.emit(null, this);
        }
    }

    public r(kotlin.jvm.internal.y yVar, e eVar, Object obj) {
        this.f5728a = yVar;
        this.f5729b = eVar;
        this.f5730c = obj;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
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
        if (dVar instanceof a) {
            aVar = (a) dVar;
            int i10 = aVar.f5733c;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                aVar.f5733c = i10 - Integer.MIN_VALUE;
            } else {
                aVar = new a(this, dVar);
            }
        } else {
            aVar = new a(this, dVar);
        }
        Object obj = aVar.f5731a;
        int i11 = aVar.f5733c;
        if (i11 == 0) {
            cc.l.a(obj);
            kotlin.jvm.internal.y yVar = this.f5728a;
            int i12 = yVar.f27029a + 1;
            yVar.f27029a = i12;
            e<T> eVar = this.f5729b;
            Object obj2 = hc.a.f23978a;
            if (i12 >= 1) {
                aVar.f5733c = 2;
                a4.b.d(eVar, t10, this.f5730c, aVar);
                return obj2;
            }
            aVar.f5733c = 1;
            if (eVar.emit(t10, aVar) == obj2) {
                return obj2;
            }
        } else {
            if (i11 != 1) {
                if (i11 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                cc.l.a(obj);
                return cc.r.f5602a;
            }
            cc.l.a(obj);
        }
        return cc.r.f5602a;
    }
}
