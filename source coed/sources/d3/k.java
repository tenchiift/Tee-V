package d3;

import android.content.Context;
import cc.l;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class k implements i.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h3.g f21377a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List<i> f21378b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f21379c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final h3.g f21380d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final i3.g f21381e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final y2.c f21382f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f21383g;

    /* JADX WARN: Multi-variable type inference failed */
    public k(h3.g gVar, List<? extends i> list, int i10, h3.g gVar2, i3.g gVar3, y2.c cVar, boolean z10) {
        this.f21377a = gVar;
        this.f21378b = list;
        this.f21379c = i10;
        this.f21380d = gVar2;
        this.f21381e = gVar3;
        this.f21382f = cVar;
        this.f21383g = z10;
    }

    @Override // d3.i.a
    public final h3.g a() {
        return this.f21380d;
    }

    public final void b(h3.g gVar, i iVar) {
        Context context = gVar.f23740a;
        h3.g gVar2 = this.f21377a;
        if (context != gVar2.f23740a) {
            throw new IllegalStateException(("Interceptor '" + iVar + "' cannot modify the request's context.").toString());
        }
        if (gVar.f23741b == h3.i.f23785a) {
            throw new IllegalStateException(("Interceptor '" + iVar + "' cannot set the request's data to null.").toString());
        }
        if (gVar.f23742c != gVar2.f23742c) {
            throw new IllegalStateException(("Interceptor '" + iVar + "' cannot modify the request's target.").toString());
        }
        if (gVar.f23757s != gVar2.f23757s) {
            throw new IllegalStateException(("Interceptor '" + iVar + "' cannot modify the request's lifecycle.").toString());
        }
        if (gVar.f23758t == gVar2.f23758t) {
            return;
        }
        throw new IllegalStateException(("Interceptor '" + iVar + "' cannot modify the request's size resolver. Use `Interceptor.Chain.withSize` instead.").toString());
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object c(h3.g gVar, ic.c cVar) {
        j jVar;
        i iVar;
        k kVar;
        if (cVar instanceof j) {
            jVar = (j) cVar;
            int i10 = jVar.f21376e;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                jVar.f21376e = i10 - Integer.MIN_VALUE;
            } else {
                jVar = new j(this, cVar);
            }
        } else {
            jVar = new j(this, cVar);
        }
        Object obj = jVar.f21374c;
        int i11 = jVar.f21376e;
        if (i11 == 0) {
            l.a(obj);
            List<i> list = this.f21378b;
            int i12 = this.f21379c;
            if (i12 > 0) {
                b(gVar, list.get(i12 - 1));
            }
            i iVar2 = list.get(i12);
            k kVar2 = new k(this.f21377a, this.f21378b, i12 + 1, gVar, this.f21381e, this.f21382f, this.f21383g);
            jVar.f21372a = this;
            jVar.f21373b = iVar2;
            jVar.f21376e = 1;
            Object objA = iVar2.a(kVar2, jVar);
            hc.a aVar = hc.a.f23978a;
            if (objA == aVar) {
                return aVar;
            }
            obj = objA;
            iVar = iVar2;
            kVar = this;
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            iVar = jVar.f21373b;
            kVar = jVar.f21372a;
            l.a(obj);
        }
        h3.h hVar = (h3.h) obj;
        kVar.b(hVar.b(), iVar);
        return hVar;
    }
}
