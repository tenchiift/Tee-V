package cd;

/* JADX INFO: loaded from: classes3.dex */
public final class o implements e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.w f5705a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ e<T> f5706b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ a1.v.a f5707c;

    @ic.e(c = "kotlinx.coroutines.flow.FlowKt__LimitKt$dropWhile$1$1", f = "Limit.kt", l = {33, 34, 36}, m = "emit")
    public static final class a extends ic.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public o f5708a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Object f5709b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public /* synthetic */ Object f5710c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ o<T> f5711d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f5712e;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public a(o<? super T> oVar, gc.d<? super a> dVar) {
            super(dVar);
            this.f5711d = oVar;
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.f5710c = obj;
            this.f5712e |= Integer.MIN_VALUE;
            return this.f5711d.emit(null, this);
        }
    }

    public o(kotlin.jvm.internal.w wVar, e eVar, a1.v.a aVar) {
        this.f5705a = wVar;
        this.f5706b = eVar;
        this.f5707c = aVar;
    }

    /* JADX WARN: Code duplicated, block: B:31:0x0070  */
    /* JADX WARN: Code duplicated, block: B:36:0x0087  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x0052, code lost:
    
        if (r6.f5706b.emit(r7, r0) == r5) goto L33;
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x0081, code lost:
    
        if (r8.emit(r7, r0) == r5) goto L33;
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
    public final java.lang.Object emit(T r7, gc.d<? super cc.r> r8) {
        /*
            r6 = this;
            boolean r0 = r8 instanceof cd.o.a
            if (r0 == 0) goto L13
            r0 = r8
            cd.o$a r0 = (cd.o.a) r0
            int r1 = r0.f5712e
            r2 = -2147483648(0xffffffff80000000, float:-0.0)
            r3 = r1 & r2
            if (r3 == 0) goto L13
            int r1 = r1 - r2
            r0.f5712e = r1
            goto L18
        L13:
            cd.o$a r0 = new cd.o$a
            r0.<init>(r6, r8)
        L18:
            java.lang.Object r8 = r0.f5710c
            int r1 = r0.f5712e
            r2 = 3
            r3 = 2
            r4 = 1
            hc.a r5 = hc.a.f23978a
            if (r1 == 0) goto L41
            if (r1 == r4) goto L3d
            if (r1 == r3) goto L35
            if (r1 != r2) goto L2d
            cc.l.a(r8)
            goto L84
        L2d:
            java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
            java.lang.String r8 = "call to 'resume' before 'invoke' with coroutine"
            r7.<init>(r8)
            throw r7
        L35:
            java.lang.Object r7 = r0.f5709b
            cd.o r1 = r0.f5708a
            cc.l.a(r8)
            goto L68
        L3d:
            cc.l.a(r8)
            goto L55
        L41:
            cc.l.a(r8)
            kotlin.jvm.internal.w r8 = r6.f5705a
            boolean r8 = r8.f27027a
            if (r8 == 0) goto L58
            r0.f5712e = r4
            cd.e<T> r8 = r6.f5706b
            java.lang.Object r7 = r8.emit(r7, r0)
            if (r7 != r5) goto L55
            goto L83
        L55:
            cc.r r7 = cc.r.f5602a
            return r7
        L58:
            r0.f5708a = r6
            r0.f5709b = r7
            r0.f5712e = r3
            a1.v$a r8 = r6.f5707c
            java.lang.Object r8 = r8.invoke(r7, r0)
            if (r8 != r5) goto L67
            goto L83
        L67:
            r1 = r6
        L68:
            java.lang.Boolean r8 = (java.lang.Boolean) r8
            boolean r8 = r8.booleanValue()
            if (r8 != 0) goto L87
            kotlin.jvm.internal.w r8 = r1.f5705a
            r8.f27027a = r4
            cd.e<T> r8 = r1.f5706b
            r1 = 0
            r0.f5708a = r1
            r0.f5709b = r1
            r0.f5712e = r2
            java.lang.Object r7 = r8.emit(r7, r0)
            if (r7 != r5) goto L84
        L83:
            return r5
        L84:
            cc.r r7 = cc.r.f5602a
            return r7
        L87:
            cc.r r7 = cc.r.f5602a
            return r7
        */
        throw new UnsupportedOperationException("Method not decompiled: cd.o.emit(java.lang.Object, gc.d):java.lang.Object");
    }
}
