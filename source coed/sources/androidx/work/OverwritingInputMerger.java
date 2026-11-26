package androidx.work;

import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.HashMap;
import k2.h;

/* JADX INFO: loaded from: classes.dex */
public final class OverwritingInputMerger extends h {
    @Override // k2.h
    public final b a(ArrayList arrayList) throws Throwable {
        b.a aVar = new b.a();
        HashMap map = new HashMap();
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            map.putAll(DesugarCollections.unmodifiableMap(((b) obj).f4274a));
        }
        aVar.a(map);
        b bVar = new b(aVar.f4275a);
        b.d(bVar);
        return bVar;
    }
}
