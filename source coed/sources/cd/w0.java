package cd;

/* JADX INFO: loaded from: classes3.dex */
public final class w0 implements e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e<T> f5779a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ic.i f5780b;

    /* JADX WARN: Multi-variable type inference failed */
    public w0(e<? super T> eVar, pc.p<? super e<? super T>, ? super gc.d<? super cc.r>, ? extends Object> pVar) {
        this.f5779a = eVar;
        this.f5780b = (ic.i) pVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x0070, code lost:
    
        if (((cd.w0) r7).a(r0) == r4) goto L29;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0, types: [int] */
    /* JADX WARN: Type inference failed for: r1v1, types: [ic.c] */
    /* JADX WARN: Type inference failed for: r1v4, types: [boolean] */
    /* JADX WARN: Type inference failed for: r7v4, types: [ic.i, pc.p] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final java.lang.Object a(ic.c r7) {
        /*
            r6 = this;
            boolean r0 = r7 instanceof cd.v0
            if (r0 == 0) goto L13
            r0 = r7
            cd.v0 r0 = (cd.v0) r0
            int r1 = r0.f5773e
            r2 = -2147483648(0xffffffff80000000, float:-0.0)
            r3 = r1 & r2
            if (r3 == 0) goto L13
            int r1 = r1 - r2
            r0.f5773e = r1
            goto L18
        L13:
            cd.v0 r0 = new cd.v0
            r0.<init>(r6, r7)
        L18:
            java.lang.Object r7 = r0.f5771c
            int r1 = r0.f5773e
            r2 = 2
            r3 = 1
            hc.a r4 = hc.a.f23978a
            if (r1 == 0) goto L3c
            if (r1 == r3) goto L32
            if (r1 != r2) goto L2a
            cc.l.a(r7)
            goto L73
        L2a:
            java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r7.<init>(r0)
            throw r7
        L32:
            dd.n r1 = r0.f5770b
            cd.w0 r3 = r0.f5769a
            cc.l.a(r7)     // Catch: java.lang.Throwable -> L3a
            goto L5a
        L3a:
            r7 = move-exception
            goto L79
        L3c:
            cc.l.a(r7)
            dd.n r1 = new dd.n
            cd.e<T> r7 = r6.f5779a
            gc.f r5 = r0.getContext()
            r1.<init>(r7, r5)
            ic.i r7 = r6.f5780b     // Catch: java.lang.Throwable -> L3a
            r0.f5769a = r6     // Catch: java.lang.Throwable -> L3a
            r0.f5770b = r1     // Catch: java.lang.Throwable -> L3a
            r0.f5773e = r3     // Catch: java.lang.Throwable -> L3a
            java.lang.Object r7 = r7.invoke(r1, r0)     // Catch: java.lang.Throwable -> L3a
            if (r7 != r4) goto L59
            goto L72
        L59:
            r3 = r6
        L5a:
            r1.releaseIntercepted()
            cd.e<T> r7 = r3.f5779a
            boolean r1 = r7 instanceof cd.w0
            if (r1 == 0) goto L76
            cd.w0 r7 = (cd.w0) r7
            r1 = 0
            r0.f5769a = r1
            r0.f5770b = r1
            r0.f5773e = r2
            java.lang.Object r7 = r7.a(r0)
            if (r7 != r4) goto L73
        L72:
            return r4
        L73:
            cc.r r7 = cc.r.f5602a
            return r7
        L76:
            cc.r r7 = cc.r.f5602a
            return r7
        L79:
            r1.releaseIntercepted()
            throw r7
        */
        throw new UnsupportedOperationException("Method not decompiled: cd.w0.a(ic.c):java.lang.Object");
    }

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
        return this.f5779a.emit(t10, dVar);
    }
}
