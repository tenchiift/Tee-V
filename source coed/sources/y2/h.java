package y2;

import cc.l;
import cc.r;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes.dex */
@ic.e(c = "coil.RealImageLoader$execute$3", f = "RealImageLoader.kt", l = {143}, m = "invokeSuspend")
public final class h extends ic.i implements p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f37032a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ f f37033b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ h3.g f37034c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(gc.d dVar, h3.g gVar, f fVar) {
        super(2, dVar);
        this.f37033b = fVar;
        this.f37034c = gVar;
    }

    @Override // ic.a
    public final gc.d<r> create(Object obj, gc.d<?> dVar) {
        return new h(dVar, this.f37034c, this.f37033b);
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((c0) obj, (gc.d) obj2)).invokeSuspend(r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        int i10 = this.f37032a;
        if (i10 != 0) {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            return obj;
        }
        l.a(obj);
        this.f37032a = 1;
        Object objE = f.e(this.f37033b, this.f37034c, 1, this);
        hc.a aVar = hc.a.f23978a;
        return objE == aVar ? aVar : objE;
    }
}
