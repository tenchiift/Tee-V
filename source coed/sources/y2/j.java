package y2;

import android.graphics.Bitmap;
import cc.l;
import cc.r;
import java.util.ArrayList;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes.dex */
@ic.e(c = "coil.RealImageLoader$executeMain$result$1", f = "RealImageLoader.kt", l = {196}, m = "invokeSuspend")
public final class j extends ic.i implements p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f37043a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ h3.g f37044b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ f f37045c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ i3.g f37046d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ c f37047e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ Bitmap f37048f;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(h3.g gVar, f fVar, i3.g gVar2, c cVar, Bitmap bitmap, gc.d<? super j> dVar) {
        super(2, dVar);
        this.f37044b = gVar;
        this.f37045c = fVar;
        this.f37046d = gVar2;
        this.f37047e = cVar;
        this.f37048f = bitmap;
    }

    @Override // ic.a
    public final gc.d<r> create(Object obj, gc.d<?> dVar) {
        return new j(this.f37044b, this.f37045c, this.f37046d, this.f37047e, this.f37048f, dVar);
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((j) create((c0) obj, (gc.d) obj2)).invokeSuspend(r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        int i10 = this.f37043a;
        if (i10 != 0) {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            return obj;
        }
        l.a(obj);
        ArrayList arrayList = this.f37045c.j;
        boolean z10 = this.f37048f != null;
        h3.g gVar = this.f37044b;
        d3.k kVar = new d3.k(gVar, arrayList, 0, gVar, this.f37046d, this.f37047e, z10);
        this.f37043a = 1;
        Object objC = kVar.c(gVar, this);
        hc.a aVar = hc.a.f23978a;
        return objC == aVar ? aVar : objC;
    }
}
