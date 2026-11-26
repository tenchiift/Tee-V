package c3;

import okhttp3.CacheControl;

/* JADX INFO: loaded from: classes.dex */
public final class k extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public /* synthetic */ Object f4737a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ j f4738b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f4739c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(j jVar, ic.c cVar) {
        super(cVar);
        this.f4738b = jVar;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.f4737a = obj;
        this.f4739c |= Integer.MIN_VALUE;
        CacheControl cacheControl = j.f4721f;
        return this.f4738b.b(null, this);
    }
}
