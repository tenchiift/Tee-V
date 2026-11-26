package cd;

/* JADX INFO: loaded from: classes3.dex */
@ic.e(c = "kotlinx.coroutines.flow.FlowKt__ZipKt$combine$1$1", f = "Zip.kt", l = {29, 29}, m = "invokeSuspend")
public final class d0 extends ic.i implements pc.q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f5635a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public /* synthetic */ e f5636b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public /* synthetic */ Object[] f5637c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ ic.i f5638d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public d0(pc.q<Object, Object, ? super gc.d<Object>, ? extends Object> qVar, gc.d<? super d0> dVar) {
        super(3, dVar);
        this.f5638d = (ic.i) qVar;
    }

    /* JADX WARN: Type inference failed for: r1v0, types: [ic.i, pc.q] */
    @Override // pc.q
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        d0 d0Var = new d0(this.f5638d, (gc.d) obj3);
        d0Var.f5636b = (e) obj;
        d0Var.f5637c = (Object[]) obj2;
        return d0Var.invokeSuspend(cc.r.f5602a);
    }

    /* JADX WARN: Code restructure failed: missing block: B:14:0x0040, code lost:
    
        if (r0.emit(r6, r5) == r3) goto L15;
     */
    /* JADX WARN: Type inference failed for: r2v1, types: [ic.i, pc.q] */
    @Override // ic.a
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r6) {
        /*
            r5 = this;
            int r0 = r5.f5635a
            r1 = 2
            r2 = 1
            hc.a r3 = hc.a.f23978a
            if (r0 == 0) goto L1e
            if (r0 == r2) goto L18
            if (r0 != r1) goto L10
            cc.l.a(r6)
            goto L43
        L10:
            java.lang.IllegalStateException r6 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r6.<init>(r0)
            throw r6
        L18:
            cd.e r0 = r5.f5636b
            cc.l.a(r6)
            goto L37
        L1e:
            cc.l.a(r6)
            cd.e r0 = r5.f5636b
            java.lang.Object[] r6 = r5.f5637c
            r4 = 0
            r4 = r6[r4]
            r6 = r6[r2]
            r5.f5636b = r0
            r5.f5635a = r2
            ic.i r2 = r5.f5638d
            java.lang.Object r6 = r2.invoke(r4, r6, r5)
            if (r6 != r3) goto L37
            goto L42
        L37:
            r2 = 0
            r5.f5636b = r2
            r5.f5635a = r1
            java.lang.Object r6 = r0.emit(r6, r5)
            if (r6 != r3) goto L43
        L42:
            return r3
        L43:
            cc.r r6 = cc.r.f5602a
            return r6
        */
        throw new UnsupportedOperationException("Method not decompiled: cd.d0.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
