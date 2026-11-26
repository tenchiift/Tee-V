package bd;

import java.util.concurrent.atomic.AtomicLongFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public final class d extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public /* synthetic */ Object f4620a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ b<Object> f4621b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f4622c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(b bVar, ic.c cVar) {
        super(cVar);
        this.f4621b = bVar;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.f4620a = obj;
        this.f4622c |= Integer.MIN_VALUE;
        AtomicLongFieldUpdater atomicLongFieldUpdater = b.f4605b;
        Object objD = this.f4621b.D(null, 0, 0L, this);
        return objD == hc.a.f23978a ? objD : new k(objD);
    }
}
