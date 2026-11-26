package a1;

import java.util.List;

/* JADX INFO: loaded from: classes.dex */
@ic.e(c = "androidx.datastore.core.DataMigrationInitializer$Companion$getInitializer$1", f = "DataMigrationInitializer.kt", l = {33}, m = "invokeSuspend")
public final class e extends ic.i implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f159a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public /* synthetic */ Object f160b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ List<d<Object>> f161c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public e(List<? extends d<Object>> list, gc.d<? super e> dVar) {
        super(2, dVar);
        this.f161c = list;
    }

    @Override // ic.a
    public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
        e eVar = new e(this.f161c, dVar);
        eVar.f160b = obj;
        return eVar;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create((l) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) throws Throwable {
        int i10 = this.f159a;
        if (i10 == 0) {
            cc.l.a(obj);
            l lVar = (l) this.f160b;
            this.f159a = 1;
            Object objA = h.a(this.f161c, lVar, this);
            hc.a aVar = hc.a.f23978a;
            if (objA == aVar) {
                return aVar;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            cc.l.a(obj);
        }
        return cc.r.f5602a;
    }
}
