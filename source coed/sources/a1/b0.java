package a1;

/* JADX INFO: loaded from: classes.dex */
public final class b0 implements l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ id.a f145a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.w f146b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.a0<Object> f147c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ r<Object> f148d;

    public b0(id.a aVar, kotlin.jvm.internal.w wVar, kotlin.jvm.internal.a0<Object> a0Var, r<Object> rVar) {
        this.f145a = aVar;
        this.f146b = wVar;
        this.f147c = a0Var;
        this.f148d = rVar;
    }

    /* JADX WARN: Code duplicated, block: B:38:0x00b4 A[Catch: all -> 0x0054, TRY_LEAVE, TryCatch #0 {all -> 0x0054, blocks: (B:21:0x0050, B:36:0x00ac, B:38:0x00b4), top: B:53:0x0050 }] */
    /* JADX WARN: Code duplicated, block: B:41:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:43:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // a1.l
    public final Object a(g gVar, ic.c cVar) throws Throwable {
        a0 a0Var;
        id.a aVar;
        r<Object> rVar;
        kotlin.jvm.internal.w wVar;
        kotlin.jvm.internal.a0<Object> a0Var2;
        pc.p pVar;
        id.a aVar2;
        id.a aVar3;
        r<Object> rVar2;
        T t10;
        if (cVar instanceof a0) {
            a0Var = (a0) cVar;
            int i10 = a0Var.f144h;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                a0Var.f144h = i10 - Integer.MIN_VALUE;
            } else {
                a0Var = new a0(this, cVar);
            }
        } else {
            a0Var = new a0(this, cVar);
        }
        Object obj = a0Var.f142f;
        int i11 = a0Var.f144h;
        hc.a aVar4 = hc.a.f23978a;
        try {
            if (i11 == 0) {
                cc.l.a(obj);
                a0Var.f137a = gVar;
                aVar = this.f145a;
                a0Var.f138b = aVar;
                kotlin.jvm.internal.w wVar2 = this.f146b;
                a0Var.f139c = wVar2;
                kotlin.jvm.internal.a0<Object> a0Var3 = this.f147c;
                a0Var.f140d = a0Var3;
                rVar = this.f148d;
                a0Var.f141e = rVar;
                a0Var.f144h = 1;
                if (aVar.c(a0Var) != aVar4) {
                    wVar = wVar2;
                    a0Var2 = a0Var3;
                    pVar = gVar;
                }
                return aVar4;
            }
            if (i11 != 1) {
                if (i11 != 2) {
                    if (i11 != 3) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    Object obj2 = a0Var.f139c;
                    a0Var2 = (kotlin.jvm.internal.a0) a0Var.f138b;
                    aVar2 = (id.a) a0Var.f137a;
                    try {
                        cc.l.a(obj);
                        t10 = obj2;
                        a0Var2.f27018a = t10;
                        T t11 = a0Var2.f27018a;
                        aVar2.b(null);
                        return t11;
                    } catch (Throwable th2) {
                        th = th2;
                        aVar2.b(null);
                        throw th;
                    }
                }
                rVar2 = (r) a0Var.f139c;
                a0Var2 = (kotlin.jvm.internal.a0) a0Var.f138b;
                aVar3 = (id.a) a0Var.f137a;
                try {
                    cc.l.a(obj);
                    if (!kotlin.jvm.internal.l.a(obj, a0Var2.f27018a)) {
                        a0Var.f137a = aVar3;
                        a0Var.f138b = a0Var2;
                        a0Var.f139c = obj;
                        a0Var.f144h = 3;
                        if (rVar2.j(obj, a0Var) != aVar4) {
                            t10 = obj;
                            aVar2 = aVar3;
                            a0Var2.f27018a = t10;
                        }
                        return aVar4;
                    }
                    aVar2 = aVar3;
                    T t12 = a0Var2.f27018a;
                    aVar2.b(null);
                    return t12;
                } catch (Throwable th3) {
                    th = th3;
                    aVar2 = aVar3;
                    aVar2.b(null);
                    throw th;
                }
            }
            r<Object> rVar3 = a0Var.f141e;
            a0Var2 = a0Var.f140d;
            wVar = (kotlin.jvm.internal.w) a0Var.f139c;
            id.a aVar5 = (id.a) a0Var.f138b;
            pc.p pVar2 = (pc.p) a0Var.f137a;
            cc.l.a(obj);
            rVar = rVar3;
            pVar = pVar2;
            aVar = aVar5;
            if (wVar.f27027a) {
                throw new IllegalStateException("InitializerApi.updateData should not be called after initialization is complete.");
            }
            T t13 = a0Var2.f27018a;
            a0Var.f137a = aVar;
            a0Var.f138b = a0Var2;
            a0Var.f139c = rVar;
            a0Var.f140d = null;
            a0Var.f141e = null;
            a0Var.f144h = 2;
            Object objInvoke = pVar.invoke(t13, a0Var);
            if (objInvoke != aVar4) {
                aVar3 = aVar;
                obj = objInvoke;
                rVar2 = rVar;
                if (!kotlin.jvm.internal.l.a(obj, a0Var2.f27018a)) {
                    a0Var.f137a = aVar3;
                    a0Var.f138b = a0Var2;
                    a0Var.f139c = obj;
                    a0Var.f144h = 3;
                    if (rVar2.j(obj, a0Var) != aVar4) {
                        t10 = obj;
                        aVar2 = aVar3;
                        a0Var2.f27018a = t10;
                    }
                } else {
                    aVar2 = aVar3;
                }
                T t14 = a0Var2.f27018a;
                aVar2.b(null);
                return t14;
            }
            return aVar4;
        } catch (Throwable th4) {
            th = th4;
            aVar2 = aVar;
            aVar2.b(null);
            throw th;
        }
    }
}
