package k7;

import android.util.LruCache;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class z0 extends LruCache {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ b f26413a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z0(b bVar) {
        super(20);
        this.f26413a = bVar;
    }

    @Override // android.util.LruCache
    public final /* bridge */ /* synthetic */ void entryRemoved(boolean z10, Object obj, Object obj2, Object obj3) {
        ArrayList arrayList = this.f26413a.f26323g;
        Integer num = (Integer) obj;
        if (z10) {
            t7.g.f(arrayList);
            arrayList.add(num);
        }
    }
}
