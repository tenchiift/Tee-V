package bd;

/* JADX INFO: loaded from: classes3.dex */
@ic.e(c = "kotlinx.coroutines.channels.BufferedChannel", f = "BufferedChannel.kt", l = {762}, m = "receiveCatching-JP2dKIU$suspendImpl")
public final class c extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public /* synthetic */ Object f4617a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ b<E> f4618b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f4619c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(b bVar, ic.c cVar) {
        super(cVar);
        this.f4618b = bVar;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.f4617a = obj;
        this.f4619c |= Integer.MIN_VALUE;
        Object objC = b.C(this.f4618b, this);
        return objC == hc.a.f23978a ? objC : new k(objC);
    }
}
