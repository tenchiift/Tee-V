package a1;

import java.util.LinkedHashSet;

/* JADX INFO: loaded from: classes.dex */
public final class c0 extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public r f151a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public /* synthetic */ Object f152b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ r<Object> f153c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f154d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c0(r rVar, ic.c cVar) {
        super(cVar);
        this.f153c = rVar;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.f152b = obj;
        this.f154d |= Integer.MIN_VALUE;
        LinkedHashSet linkedHashSet = r.j;
        return this.f153c.e(this);
    }
}
