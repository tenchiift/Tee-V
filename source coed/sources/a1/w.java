package a1;

/* JADX INFO: loaded from: classes.dex */
public final class w implements cd.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ cd.e f241a;

    @ic.e(c = "androidx.datastore.core.SingleProcessDataStore$data$1$invokeSuspend$$inlined$map$1$2", f = "SingleProcessDataStore.kt", l = {137}, m = "emit")
    public static final class a extends ic.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public /* synthetic */ Object f242a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f243b;

        public a(gc.d dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.f242a = obj;
            this.f243b |= Integer.MIN_VALUE;
            return w.this.emit(null, this);
        }
    }

    public w(cd.e eVar) {
        this.f241a = eVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // cd.e
    public final Object emit(Object obj, gc.d dVar) throws Throwable {
        a aVar;
        if (dVar instanceof a) {
            aVar = (a) dVar;
            int i10 = aVar.f243b;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                aVar.f243b = i10 - Integer.MIN_VALUE;
            } else {
                aVar = new a(dVar);
            }
        } else {
            aVar = new a(dVar);
        }
        Object obj2 = aVar.f242a;
        int i11 = aVar.f243b;
        if (i11 == 0) {
            cc.l.a(obj2);
            j0 j0Var = (j0) obj;
            if (j0Var instanceof m) {
                throw ((m) j0Var).f203a;
            }
            if (j0Var instanceof k) {
                throw ((k) j0Var).f201a;
            }
            if (!(j0Var instanceof c)) {
                if (j0Var instanceof k0) {
                    throw new IllegalStateException("This is a bug in DataStore. Please file a bug at: https://issuetracker.google.com/issues/new?component=907884&template=1466542");
                }
                throw new cc.h();
            }
            T t10 = ((c) j0Var).f149a;
            aVar.f243b = 1;
            Object objEmit = this.f241a.emit(t10, aVar);
            hc.a aVar2 = hc.a.f23978a;
            if (objEmit == aVar2) {
                return aVar2;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            cc.l.a(obj2);
        }
        return cc.r.f5602a;
    }
}
