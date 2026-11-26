package d3;

import c3.m;
import cc.r;
import h3.l;
import kotlin.jvm.internal.a0;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes.dex */
@ic.e(c = "coil.intercept.EngineInterceptor$execute$executeResult$1", f = "EngineInterceptor.kt", l = {131}, m = "invokeSuspend")
public final class d extends ic.i implements p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f21330a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ a f21331b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ a0<c3.g> f21332c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ a0<y2.b> f21333d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ h3.g f21334e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ Object f21335f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ a0<l> f21336g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y2.c f21337h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(a aVar, a0<c3.g> a0Var, a0<y2.b> a0Var2, h3.g gVar, Object obj, a0<l> a0Var3, y2.c cVar, gc.d<? super d> dVar) {
        super(2, dVar);
        this.f21331b = aVar;
        this.f21332c = a0Var;
        this.f21333d = a0Var2;
        this.f21334e = gVar;
        this.f21335f = obj;
        this.f21336g = a0Var3;
        this.f21337h = cVar;
    }

    @Override // ic.a
    public final gc.d<r> create(Object obj, gc.d<?> dVar) {
        return new d(this.f21331b, this.f21332c, this.f21333d, this.f21334e, this.f21335f, this.f21336g, this.f21337h, dVar);
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((d) create((c0) obj, (gc.d) obj2)).invokeSuspend(r.f5602a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        int i10 = this.f21330a;
        if (i10 != 0) {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            cc.l.a(obj);
            return obj;
        }
        cc.l.a(obj);
        m mVar = (m) this.f21332c.f27018a;
        y2.b bVar = (y2.b) this.f21333d.f27018a;
        l lVar = (l) this.f21336g.f27018a;
        this.f21330a = 1;
        Object objB = a.b(this.f21331b, mVar, bVar, this.f21334e, this.f21335f, lVar, this.f21337h, this);
        hc.a aVar = hc.a.f23978a;
        return objB == aVar ? aVar : objB;
    }
}
