package zc;

/* JADX INFO: loaded from: classes3.dex */
public final class w {

    public static final class a extends kotlin.jvm.internal.m implements pc.p<gc.f, gc.f.b, gc.f> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f37564a = new a(2);

        @Override // pc.p
        public final Object invoke(Object obj, Object obj2) {
            gc.f fVar = (gc.f) obj;
            gc.f.b bVar = (gc.f.b) obj2;
            return bVar instanceof v ? fVar.plus(((v) bVar).u()) : fVar.plus(bVar);
        }
    }

    public static final class b extends kotlin.jvm.internal.m implements pc.p<gc.f, gc.f.b, gc.f> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ kotlin.jvm.internal.a0<gc.f> f37565a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ boolean f37566b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public b(kotlin.jvm.internal.a0<gc.f> a0Var, boolean z10) {
            super(2);
            this.f37565a = a0Var;
            this.f37566b = z10;
        }

        /* JADX WARN: Type inference failed for: r1v5, types: [T, gc.f] */
        @Override // pc.p
        public final Object invoke(Object obj, Object obj2) {
            gc.f fVar = (gc.f) obj;
            gc.f.b bVar = (gc.f.b) obj2;
            if (!(bVar instanceof v)) {
                return fVar.plus(bVar);
            }
            kotlin.jvm.internal.a0<gc.f> a0Var = this.f37565a;
            if (((gc.f) a0Var.f27018a).get(bVar.getKey()) != null) {
                a0Var.f27018a = ((gc.f) a0Var.f27018a).minusKey(bVar.getKey());
                return fVar.plus(((v) bVar).A());
            }
            v vVarU = (v) bVar;
            if (this.f37566b) {
                vVarU = vVarU.u();
            }
            return fVar.plus(vVarU);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v6, types: [T, java.lang.Object] */
    public static final gc.f a(gc.f fVar, gc.f fVar2, boolean z10) {
        Boolean bool = Boolean.FALSE;
        x xVar = x.f37570a;
        boolean zBooleanValue = ((Boolean) fVar.fold(bool, xVar)).booleanValue();
        boolean zBooleanValue2 = ((Boolean) fVar2.fold(bool, xVar)).booleanValue();
        if (!zBooleanValue && !zBooleanValue2) {
            return fVar.plus(fVar2);
        }
        kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
        a0Var.f27018a = fVar2;
        b bVar = new b(a0Var, z10);
        gc.g gVar = gc.g.f23466a;
        gc.f fVar3 = (gc.f) fVar.fold(gVar, bVar);
        if (zBooleanValue2) {
            a0Var.f27018a = ((gc.f) a0Var.f27018a).fold(gVar, a.f37564a);
        }
        return fVar3.plus((gc.f) a0Var.f27018a);
    }

    public static final gc.f b(c0 c0Var, gc.f fVar) {
        gc.f fVarA = a(c0Var.getCoroutineContext(), fVar, true);
        gd.c cVar = r0.f37554a;
        return (fVarA == cVar || fVarA.get(gc.e.a.f23465a) != null) ? fVarA : fVarA.plus(cVar);
    }

    public static final i2<?> c(gc.d<?> dVar, gc.f fVar, Object obj) {
        i2<?> i2Var = null;
        if ((dVar instanceof ic.d) && fVar.get(j2.f37524a) != null) {
            ic.d callerFrame = (ic.d) dVar;
            while (!(callerFrame instanceof o0) && (callerFrame = callerFrame.getCallerFrame()) != null) {
                if (callerFrame instanceof i2) {
                    i2Var = (i2) callerFrame;
                    break;
                }
            }
            if (i2Var != null) {
                i2Var.n0(fVar, obj);
            }
        }
        return i2Var;
    }
}
