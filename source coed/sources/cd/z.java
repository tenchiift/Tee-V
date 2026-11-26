package cd;

/* JADX INFO: loaded from: classes3.dex */
@ic.e(c = "kotlinx.coroutines.flow.FlowKt__ShareKt$launchSharing$1", f = "Share.kt", l = {210, 214, 215, 221}, m = "invokeSuspend")
public final class z extends ic.i implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f5791a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ d<Object> f5792b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ k0 f5793c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(d dVar, k0 k0Var, gc.d dVar2) {
        super(2, dVar2);
        this.f5792b = dVar;
        this.f5793c = k0Var;
    }

    @Override // ic.a
    public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
        return new z(this.f5792b, this.f5793c, dVar);
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((z) create((zc.c0) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
    }

    /* JADX WARN: Code restructure failed: missing block: B:14:0x002b, code lost:
    
        if (r2.collect(r3, r6) == r4) goto L18;
     */
    /* JADX WARN: Code restructure failed: missing block: B:17:0x0037, code lost:
    
        if (r2.collect(r3, r6) == r4) goto L18;
     */
    /* JADX WARN: Code restructure failed: missing block: B:18:0x0039, code lost:
    
        return r4;
     */
    @Override // ic.a
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r7) {
        /*
            r6 = this;
            int r0 = r6.f5791a
            r1 = 1
            cd.d<java.lang.Object> r2 = r6.f5792b
            cd.k0 r3 = r6.f5793c
            hc.a r4 = hc.a.f23978a
            if (r0 == 0) goto L2e
            if (r0 == r1) goto L16
            r1 = 3
            r5 = 2
            if (r0 == r5) goto L22
            if (r0 == r1) goto L16
            r1 = 4
            if (r0 != r1) goto L1a
        L16:
            cc.l.a(r7)
            goto L3a
        L1a:
            java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r7.<init>(r0)
            throw r7
        L22:
            cc.l.a(r7)
            r6.f5791a = r1
            java.lang.Object r7 = r2.collect(r3, r6)
            if (r7 != r4) goto L3a
            goto L39
        L2e:
            cc.l.a(r7)
            r6.f5791a = r1
            java.lang.Object r7 = r2.collect(r3, r6)
            if (r7 != r4) goto L3a
        L39:
            return r4
        L3a:
            cc.r r7 = cc.r.f5602a
            return r7
        */
        throw new UnsupportedOperationException("Method not decompiled: cd.z.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
