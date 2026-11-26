package cd;

/* JADX INFO: loaded from: classes3.dex */
public final class k implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ic.i f5660a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ d f5661b;

    @ic.e(c = "kotlinx.coroutines.flow.FlowKt__EmittersKt$onStart$$inlined$unsafeFlow$1", f = "Emitters.kt", l = {115, 119}, m = "collect")
    public static final class a extends ic.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public /* synthetic */ Object f5662a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f5663b;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public k f5665d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public e f5666e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public dd.n f5667f;

        public a(gc.d dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.f5662a = obj;
            this.f5663b |= Integer.MIN_VALUE;
            return k.this.collect(null, this);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public k(d dVar, pc.p pVar) {
        this.f5660a = (ic.i) pVar;
        this.f5661b = dVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x0070, code lost:
    
        if (r7.collect(r1, r0) == r4) goto L27;
     */
    /* JADX WARN: Type inference failed for: r1v2, types: [ic.i, pc.p] */
    @Override // cd.d
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final java.lang.Object collect(cd.e<java.lang.Object> r7, gc.d<? super cc.r> r8) throws java.lang.Throwable {
        /*
            r6 = this;
            boolean r0 = r8 instanceof cd.k.a
            if (r0 == 0) goto L13
            r0 = r8
            cd.k$a r0 = (cd.k.a) r0
            int r1 = r0.f5663b
            r2 = -2147483648(0xffffffff80000000, float:-0.0)
            r3 = r1 & r2
            if (r3 == 0) goto L13
            int r1 = r1 - r2
            r0.f5663b = r1
            goto L18
        L13:
            cd.k$a r0 = new cd.k$a
            r0.<init>(r8)
        L18:
            java.lang.Object r8 = r0.f5662a
            int r1 = r0.f5663b
            r2 = 2
            r3 = 1
            hc.a r4 = hc.a.f23978a
            if (r1 == 0) goto L3e
            if (r1 == r3) goto L32
            if (r1 != r2) goto L2a
            cc.l.a(r8)
            goto L73
        L2a:
            java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
            java.lang.String r8 = "call to 'resume' before 'invoke' with coroutine"
            r7.<init>(r8)
            throw r7
        L32:
            dd.n r7 = r0.f5667f
            cd.e r1 = r0.f5666e
            cd.k r3 = r0.f5665d
            cc.l.a(r8)     // Catch: java.lang.Throwable -> L3c
            goto L5e
        L3c:
            r8 = move-exception
            goto L7a
        L3e:
            cc.l.a(r8)
            dd.n r8 = new dd.n
            gc.f r1 = r0.getContext()
            r8.<init>(r7, r1)
            ic.i r1 = r6.f5660a     // Catch: java.lang.Throwable -> L76
            r0.f5665d = r6     // Catch: java.lang.Throwable -> L76
            r0.f5666e = r7     // Catch: java.lang.Throwable -> L76
            r0.f5667f = r8     // Catch: java.lang.Throwable -> L76
            r0.f5663b = r3     // Catch: java.lang.Throwable -> L76
            java.lang.Object r1 = r1.invoke(r8, r0)     // Catch: java.lang.Throwable -> L76
            if (r1 != r4) goto L5b
            goto L72
        L5b:
            r3 = r6
            r1 = r7
            r7 = r8
        L5e:
            r7.releaseIntercepted()
            cd.d r7 = r3.f5661b
            r8 = 0
            r0.f5665d = r8
            r0.f5666e = r8
            r0.f5667f = r8
            r0.f5663b = r2
            java.lang.Object r7 = r7.collect(r1, r0)
            if (r7 != r4) goto L73
        L72:
            return r4
        L73:
            cc.r r7 = cc.r.f5602a
            return r7
        L76:
            r7 = move-exception
            r5 = r8
            r8 = r7
            r7 = r5
        L7a:
            r7.releaseIntercepted()
            throw r8
        */
        throw new UnsupportedOperationException("Method not decompiled: cd.k.collect(cd.e, gc.d):java.lang.Object");
    }
}
