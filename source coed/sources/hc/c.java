package hc;

import cc.l;
import gc.f;
import kotlin.jvm.internal.d0;
import pc.p;

/* JADX INFO: loaded from: classes3.dex */
public final class c extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f23985a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ p f23986b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ gc.d f23987c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(gc.d dVar, f fVar, p pVar, gc.d dVar2) {
        super(dVar, fVar);
        this.f23986b = pVar;
        this.f23987c = dVar2;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        int i10 = this.f23985a;
        if (i10 != 0) {
            if (i10 != 1) {
                throw new IllegalStateException("This coroutine had already completed");
            }
            this.f23985a = 2;
            l.a(obj);
            return obj;
        }
        this.f23985a = 1;
        l.a(obj);
        p pVar = this.f23986b;
        d0.b(2, pVar);
        return pVar.invoke(this.f23987c, this);
    }
}
