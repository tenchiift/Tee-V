package wg;

import cc.r;
import hh.n;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import kotlin.jvm.internal.w;
import ng.e;
import pc.p;
import xa.k;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class d implements p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ LinkedHashMap f36427a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ w f36428b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ArrayList f36429c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ n f36430d;

    public /* synthetic */ d(LinkedHashMap linkedHashMap, w wVar, ArrayList arrayList, n nVar) {
        this.f36427a = linkedHashMap;
        this.f36428b = wVar;
        this.f36429c = arrayList;
        this.f36430d = nVar;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        List list = (List) obj2;
        String[] strArr = k.f36809a;
        ah.a.f(45913200394240L, strArr);
        ah.a.f(45956150067200L, strArr);
        e eVar = (e) this.f36427a.get((String) obj);
        if (eVar != null && !list.isEmpty()) {
            this.f36428b.f27027a = true;
            ArrayList arrayList = this.f36429c;
            arrayList.clear();
            cc.n nVar = a.f36405d;
            a.c.a(list, eVar, arrayList);
            this.f36430d.a(arrayList, eVar);
            return r.f5602a;
        }
        return r.f5602a;
    }
}
