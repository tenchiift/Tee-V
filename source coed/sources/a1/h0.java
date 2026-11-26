package a1;

import com.huawei.openalliance.ad.constant.ag;

/* JADX INFO: loaded from: classes.dex */
@ic.e(c = "androidx.datastore.core.SingleProcessDataStore$transformAndWrite$newData$1", f = "SingleProcessDataStore.kt", l = {ag.f13166k}, m = "invokeSuspend")
public final class h0 extends ic.i implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f191a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ pc.p<Object, gc.d<Object>, Object> f192b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f193c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public h0(pc.p<Object, ? super gc.d<Object>, ? extends Object> pVar, Object obj, gc.d<? super h0> dVar) {
        super(2, dVar);
        this.f192b = pVar;
        this.f193c = obj;
    }

    @Override // ic.a
    public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
        return new h0(this.f192b, this.f193c, dVar);
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((h0) create((zc.c0) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        int i10 = this.f191a;
        if (i10 != 0) {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            cc.l.a(obj);
            return obj;
        }
        cc.l.a(obj);
        this.f191a = 1;
        Object objInvoke = this.f192b.invoke(this.f193c, this);
        hc.a aVar = hc.a.f23978a;
        return objInvoke == aVar ? aVar : objInvoke;
    }
}
