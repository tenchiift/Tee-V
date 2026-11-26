package a1;

import java.util.LinkedHashSet;

/* JADX INFO: loaded from: classes.dex */
public final class d0 extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public r f155a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public /* synthetic */ Object f156b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ r<Object> f157c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f158d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d0(r rVar, ic.c cVar) {
        super(cVar);
        this.f157c = rVar;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.f156b = obj;
        this.f158d |= Integer.MIN_VALUE;
        LinkedHashSet linkedHashSet = r.j;
        return this.f157c.f(this);
    }
}
