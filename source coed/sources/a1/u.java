package a1;

/* JADX INFO: loaded from: classes.dex */
@ic.e(c = "androidx.datastore.core.SingleProcessDataStore$actor$3", f = "SingleProcessDataStore.kt", l = {239, 242}, m = "invokeSuspend")
public final class u extends ic.i implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f233a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public /* synthetic */ Object f234b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ r<Object> f235c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(r<Object> rVar, gc.d<? super u> dVar) {
        super(2, dVar);
        this.f235c = rVar;
    }

    @Override // ic.a
    public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
        u uVar = new u(this.f235c, dVar);
        uVar.f234b = obj;
        return uVar;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((u) create((r.a) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
    }

    /* JADX WARN: Code restructure failed: missing block: B:32:0x0061, code lost:
    
        if (r6 == r4) goto L40;
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x0078, code lost:
    
        if (a1.r.b(r3, (a1.r.a.b) r6, r5) == r4) goto L40;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x007a, code lost:
    
        return r4;
     */
    @Override // ic.a
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r6) {
        /*
            r5 = this;
            int r0 = r5.f233a
            r1 = 2
            r2 = 1
            if (r0 == 0) goto L17
            if (r0 == r2) goto L13
            if (r0 != r1) goto Lb
            goto L13
        Lb:
            java.lang.IllegalStateException r6 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r6.<init>(r0)
            throw r6
        L13:
            cc.l.a(r6)
            goto L7b
        L17:
            cc.l.a(r6)
            java.lang.Object r6 = r5.f234b
            a1.r$a r6 = (a1.r.a) r6
            boolean r0 = r6 instanceof a1.r.a.C0000a
            a1.r<java.lang.Object> r3 = r5.f235c
            hc.a r4 = hc.a.f23978a
            if (r0 == 0) goto L6c
            a1.r$a$a r6 = (a1.r.a.C0000a) r6
            r5.f233a = r2
            cd.s0 r0 = r3.f221g
            java.lang.Object r0 = r0.getValue()
            a1.j0 r0 = (a1.j0) r0
            boolean r1 = r0 instanceof a1.c
            if (r1 == 0) goto L37
            goto L5f
        L37:
            boolean r1 = r0 instanceof a1.m
            if (r1 == 0) goto L49
            a1.j0<T> r6 = r6.f224a
            if (r0 != r6) goto L5f
            java.lang.Object r6 = r3.f(r5)
            if (r6 != r4) goto L46
            goto L61
        L46:
            cc.r r6 = cc.r.f5602a
            goto L61
        L49:
            a1.k0 r6 = a1.k0.f202a
            boolean r6 = kotlin.jvm.internal.l.a(r0, r6)
            if (r6 == 0) goto L5b
            java.lang.Object r6 = r3.f(r5)
            if (r6 != r4) goto L58
            goto L61
        L58:
            cc.r r6 = cc.r.f5602a
            goto L61
        L5b:
            boolean r6 = r0 instanceof a1.k
            if (r6 != 0) goto L64
        L5f:
            cc.r r6 = cc.r.f5602a
        L61:
            if (r6 != r4) goto L7b
            goto L7a
        L64:
            java.lang.IllegalStateException r6 = new java.lang.IllegalStateException
            java.lang.String r0 = "Can't read in final state."
            r6.<init>(r0)
            throw r6
        L6c:
            boolean r0 = r6 instanceof a1.r.a.b
            if (r0 == 0) goto L7b
            a1.r$a$b r6 = (a1.r.a.b) r6
            r5.f233a = r1
            java.lang.Object r6 = a1.r.b(r3, r6, r5)
            if (r6 != r4) goto L7b
        L7a:
            return r4
        L7b:
            cc.r r6 = cc.r.f5602a
            return r6
        */
        throw new UnsupportedOperationException("Method not decompiled: a1.u.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
