package androidx.lifecycle;

import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class c0 implements p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f2926a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b.a f2927b;

    public c0(q qVar) {
        this.f2926a = qVar;
        b bVar = b.f2918c;
        Class<?> cls = qVar.getClass();
        b.a aVar = (b.a) bVar.f2919a.get(cls);
        this.f2927b = aVar == null ? bVar.a(cls, null) : aVar;
    }

    @Override // androidx.lifecycle.p
    public final void onStateChanged(r rVar, k.a aVar) {
        HashMap map = this.f2927b.f2921a;
        List list = (List) map.get(aVar);
        Object obj = this.f2926a;
        b.a.a(list, rVar, aVar, obj);
        b.a.a((List) map.get(k.a.ON_ANY), rVar, aVar, obj);
    }
}
