package y2;

import cc.l;
import cc.r;
import pc.p;
import zc.c0;
import zc.k0;
import zc.r0;

/* JADX INFO: loaded from: classes.dex */
@ic.e(c = "coil.RealImageLoader$execute$2", f = "RealImageLoader.kt", l = {138}, m = "invokeSuspend")
public final class g extends ic.i implements p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f37025a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public /* synthetic */ Object f37026b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ h3.g f37027c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ f f37028d;

    @ic.e(c = "coil.RealImageLoader$execute$2$job$1", f = "RealImageLoader.kt", l = {133}, m = "invokeSuspend")
    public static final class a extends ic.i implements p<c0, gc.d<? super h3.h>, Object> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f37029a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ f f37030b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ h3.g f37031c;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(gc.d dVar, h3.g gVar, f fVar) {
            super(2, dVar);
            this.f37030b = fVar;
            this.f37031c = gVar;
        }

        @Override // ic.a
        public final gc.d<r> create(Object obj, gc.d<?> dVar) {
            return new a(dVar, this.f37031c, this.f37030b);
        }

        @Override // pc.p
        public final Object invoke(Object obj, Object obj2) {
            return ((a) create((c0) obj, (gc.d) obj2)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.f37029a;
            if (i10 != 0) {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
                return obj;
            }
            l.a(obj);
            this.f37029a = 1;
            Object objE = f.e(this.f37030b, this.f37031c, 1, this);
            hc.a aVar = hc.a.f23978a;
            return objE == aVar ? aVar : objE;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(gc.d dVar, h3.g gVar, f fVar) {
        super(2, dVar);
        this.f37027c = gVar;
        this.f37028d = fVar;
    }

    @Override // ic.a
    public final gc.d<r> create(Object obj, gc.d<?> dVar) {
        g gVar = new g(dVar, this.f37027c, this.f37028d);
        gVar.f37026b = obj;
        return gVar;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create((c0) obj, (gc.d) obj2)).invokeSuspend(r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) throws Throwable {
        int i10 = this.f37025a;
        if (i10 != 0) {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            return obj;
        }
        l.a(obj);
        c0 c0Var = (c0) this.f37026b;
        gd.c cVar = r0.f37554a;
        ad.g gVarT = ed.r.f22573a.T();
        f fVar = this.f37028d;
        h3.g gVar = this.f37027c;
        k0 k0VarA = zc.f.a(c0Var, gVarT, new a(null, gVar, fVar), 2);
        m3.j.c(((j3.c) gVar.f23742c).f()).b(k0VarA);
        this.f37025a = 1;
        Object objB = k0VarA.B(this);
        hc.a aVar = hc.a.f23978a;
        return objB == aVar ? aVar : objB;
    }
}
