package a1;

import java.io.Serializable;
import java.util.Iterator;
import java.util.LinkedHashSet;

/* JADX INFO: loaded from: classes.dex */
public final class z extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public r f252a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f253b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Serializable f254c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Object f255d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public b0 f256e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Iterator f257f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public /* synthetic */ Object f258g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r<Object> f259h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f260i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(r rVar, ic.c cVar) {
        super(cVar);
        this.f259h = rVar;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.f258g = obj;
        this.f260i |= Integer.MIN_VALUE;
        LinkedHashSet linkedHashSet = r.j;
        return this.f259h.d(this);
    }
}
