package uh;

import ag.g0;
import android.util.LruCache;
import cc.j;
import cc.n;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class a implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d f34786a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f34787b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ List f34788c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f34789d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ b f34790e;

    public a(d dVar, String str, List list, int i10, b bVar) {
        this.f34786a = dVar;
        this.f34787b = str;
        this.f34788c = list;
        this.f34789d = i10;
        this.f34790e = bVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        List<? extends ng.h> list = this.f34788c;
        d dVar = this.f34786a;
        try {
            LruCache<String, j<Long, List<ng.h>>> lruCache = dVar.f34813k;
            String str = this.f34787b;
            n nVar = g0.f588c;
            lruCache.put(str, new j(Long.valueOf(System.currentTimeMillis() + g0.f586a), list));
            if (this.f34789d == dVar.f34810g.get()) {
                this.f34790e.c(dVar, list);
            }
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
