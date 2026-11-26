package dd;

import bd.u;
import cc.r;

/* JADX INFO: loaded from: classes3.dex */
@ic.e(c = "kotlinx.coroutines.flow.internal.ChannelFlow$collectToFun$1", f = "ChannelFlow.kt", l = {56}, m = "invokeSuspend")
public final class f extends ic.i implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f21771a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public /* synthetic */ Object f21772b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ cd.c f21773c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(cd.c cVar, gc.d<? super f> dVar) {
        super(2, dVar);
        this.f21773c = cVar;
    }

    @Override // ic.a
    public final gc.d<r> create(Object obj, gc.d<?> dVar) {
        f fVar = new f(this.f21773c, dVar);
        fVar.f21772b = obj;
        return fVar;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((u) obj, (gc.d) obj2)).invokeSuspend(r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        int i10 = this.f21771a;
        if (i10 == 0) {
            cc.l.a(obj);
            u uVar = (u) this.f21772b;
            this.f21771a = 1;
            Object objA = this.f21773c.a(uVar, this);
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
        return r.f5602a;
    }
}
