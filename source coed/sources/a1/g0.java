package a1;

import java.util.LinkedHashSet;

/* JADX INFO: loaded from: classes.dex */
public final class g0 extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public r f185a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f186b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f187c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public /* synthetic */ Object f188d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ r<Object> f189e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f190f;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g0(r rVar, ic.c cVar) {
        super(cVar);
        this.f189e = rVar;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.f188d = obj;
        this.f190f |= Integer.MIN_VALUE;
        LinkedHashSet linkedHashSet = r.j;
        return this.f189e.i(null, null, this);
    }
}
