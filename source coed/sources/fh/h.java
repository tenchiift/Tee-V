package fh;

import java.io.BufferedReader;
import java.io.IOException;

/* JADX INFO: loaded from: classes4.dex */
@ic.e(c = "studio.scillarium.ottnavigator.service.LineM3UParser$Companion$safeLineSequence$1", f = "LineM3UParser.kt", l = {530}, m = "invokeSuspend")
public final class h extends ic.h implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f22968a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public /* synthetic */ Object f22969b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ BufferedReader f22970c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(BufferedReader bufferedReader, gc.d<? super h> dVar) {
        super(2, dVar);
        this.f22970c = bufferedReader;
    }

    @Override // ic.a
    public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
        h hVar = new h(this.f22970c, dVar);
        hVar.f22969b = obj;
        return hVar;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((wc.j) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) throws IOException {
        wc.j jVar = (wc.j) this.f22969b;
        int i10 = this.f22968a;
        if (i10 != 0 && i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        cc.l.a(obj);
        cc.n nVar = g.f22922a;
        String strC = g.a.c(this.f22970c);
        if (strC == null) {
            return cc.r.f5602a;
        }
        this.f22969b = jVar;
        this.f22968a = 1;
        jVar.a(strC, this);
        return hc.a.f23978a;
    }
}
