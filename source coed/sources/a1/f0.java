package a1;

import java.util.LinkedHashSet;

/* JADX INFO: loaded from: classes.dex */
public final class f0 extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Object f171a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f172b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public /* synthetic */ Object f173c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ r<Object> f174d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f175e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f0(r rVar, ic.c cVar) {
        super(cVar);
        this.f174d = rVar;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.f173c = obj;
        this.f175e |= Integer.MIN_VALUE;
        LinkedHashSet linkedHashSet = r.j;
        return this.f174d.h(this);
    }
}
