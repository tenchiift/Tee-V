package dd;

import ag.h0;
import bd.t;
import cc.r;
import zc.c0;
import zc.e0;
import zc.w;

/* JADX INFO: loaded from: classes3.dex */
@ic.e(c = "kotlinx.coroutines.flow.internal.ChannelFlow$collect$2", f = "ChannelFlow.kt", l = {119}, m = "invokeSuspend")
public final class e extends ic.i implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f21767a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public /* synthetic */ Object f21768b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ cd.e<Object> f21769c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ cd.c f21770d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(cd.e<Object> eVar, cd.c cVar, gc.d<? super e> dVar) {
        super(2, dVar);
        this.f21769c = eVar;
        this.f21770d = cVar;
    }

    @Override // ic.a
    public final gc.d<r> create(Object obj, gc.d<?> dVar) {
        e eVar = new e(this.f21769c, this.f21770d, dVar);
        eVar.f21768b = obj;
        return eVar;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create((c0) obj, (gc.d) obj2)).invokeSuspend(r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) throws Throwable {
        int i10 = this.f21767a;
        if (i10 == 0) {
            cc.l.a(obj);
            c0 c0Var = (c0) this.f21768b;
            cd.c cVar = this.f21770d;
            gc.f fVar = cVar.f5628a;
            int i11 = cVar.f5629b;
            if (i11 == -3) {
                i11 = -2;
            }
            bd.a aVar = cVar.f5630c;
            pc.p fVar2 = new f(cVar, null);
            t tVar = new t(w.b(c0Var, fVar), bd.j.a(i11, 4, aVar));
            tVar.l0(e0.f37488c, tVar, fVar2);
            this.f21767a = 1;
            Object objN = h0.n(this.f21769c, tVar, true, this);
            Object obj2 = hc.a.f23978a;
            if (objN != obj2) {
                objN = r.f5602a;
            }
            if (objN == obj2) {
                return obj2;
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
