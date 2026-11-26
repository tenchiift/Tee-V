package cd;

/* JADX INFO: loaded from: classes3.dex */
public final class l implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d f5679a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ic.i f5680b;

    @ic.e(c = "kotlinx.coroutines.flow.FlowKt__ErrorsKt$catch$$inlined$unsafeFlow$1", f = "Errors.kt", l = {112, 113}, m = "collect")
    public static final class a extends ic.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public /* synthetic */ Object f5681a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f5682b;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public l f5684d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public e f5685e;

        public a(gc.d dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.f5681a = obj;
            this.f5682b |= Integer.MIN_VALUE;
            return l.this.collect(null, this);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public l(d dVar, pc.q qVar) {
        this.f5679a = dVar;
        this.f5680b = (ic.i) qVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x005e, code lost:
    
        if (r1.invoke(r6, r7, r0) == r4) goto L24;
     */
    /* JADX WARN: Type inference failed for: r1v3, types: [ic.i, pc.q] */
    @Override // cd.d
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final java.lang.Object collect(cd.e<java.lang.Object> r6, gc.d<? super cc.r> r7) throws java.lang.Throwable {
        /*
            r5 = this;
            boolean r0 = r7 instanceof cd.l.a
            if (r0 == 0) goto L13
            r0 = r7
            cd.l$a r0 = (cd.l.a) r0
            int r1 = r0.f5682b
            r2 = -2147483648(0xffffffff80000000, float:-0.0)
            r3 = r1 & r2
            if (r3 == 0) goto L13
            int r1 = r1 - r2
            r0.f5682b = r1
            goto L18
        L13:
            cd.l$a r0 = new cd.l$a
            r0.<init>(r7)
        L18:
            java.lang.Object r7 = r0.f5681a
            int r1 = r0.f5682b
            r2 = 2
            r3 = 1
            hc.a r4 = hc.a.f23978a
            if (r1 == 0) goto L3a
            if (r1 == r3) goto L32
            if (r1 != r2) goto L2a
            cc.l.a(r7)
            goto L61
        L2a:
            java.lang.IllegalStateException r6 = new java.lang.IllegalStateException
            java.lang.String r7 = "call to 'resume' before 'invoke' with coroutine"
            r6.<init>(r7)
            throw r6
        L32:
            cd.e r6 = r0.f5685e
            cd.l r1 = r0.f5684d
            cc.l.a(r7)
            goto L4d
        L3a:
            cc.l.a(r7)
            r0.f5684d = r5
            r0.f5685e = r6
            r0.f5682b = r3
            cd.d r7 = r5.f5679a
            java.io.Serializable r7 = cd.f.e(r7, r6, r0)
            if (r7 != r4) goto L4c
            goto L60
        L4c:
            r1 = r5
        L4d:
            java.lang.Throwable r7 = (java.lang.Throwable) r7
            if (r7 == 0) goto L61
            ic.i r1 = r1.f5680b
            r3 = 0
            r0.f5684d = r3
            r0.f5685e = r3
            r0.f5682b = r2
            java.lang.Object r6 = r1.invoke(r6, r7, r0)
            if (r6 != r4) goto L61
        L60:
            return r4
        L61:
            cc.r r6 = cc.r.f5602a
            return r6
        */
        throw new UnsupportedOperationException("Method not decompiled: cd.l.collect(cd.e, gc.d):java.lang.Object");
    }
}
