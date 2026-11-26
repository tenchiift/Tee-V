package hc;

import cc.l;
import ic.g;
import kotlin.jvm.internal.d0;
import pc.p;

/* JADX INFO: loaded from: classes3.dex */
public final class b extends g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f23982a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ p f23983b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ gc.d f23984c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(gc.d dVar, gc.d dVar2, p pVar) {
        super(dVar);
        this.f23983b = pVar;
        this.f23984c = dVar2;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        int i10 = this.f23982a;
        if (i10 != 0) {
            if (i10 != 1) {
                throw new IllegalStateException("This coroutine had already completed");
            }
            this.f23982a = 2;
            l.a(obj);
            return obj;
        }
        this.f23982a = 1;
        l.a(obj);
        p pVar = this.f23983b;
        d0.b(2, pVar);
        return pVar.invoke(this.f23984c, this);
    }
}
