package androidx.emoji2.text;

import android.os.Build;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class c extends d.i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d.a f2648a;

    public c(d.a aVar) {
        this.f2648a = aVar;
    }

    @Override // androidx.emoji2.text.d.i
    public final void a(Throwable th2) {
        this.f2648a.f2661a.d(th2);
    }

    @Override // androidx.emoji2.text.d.i
    public final void b(h hVar) {
        d.a aVar = this.f2648a;
        aVar.f2660c = hVar;
        h hVar2 = aVar.f2660c;
        d dVar = aVar.f2661a;
        aVar.f2659b = new f(hVar2, dVar.f2656g, dVar.f2658i, Build.VERSION.SDK_INT >= 34 ? e1.c.a() : e1.d.a());
        d dVar2 = aVar.f2661a;
        dVar2.getClass();
        ArrayList arrayList = new ArrayList();
        dVar2.f2650a.writeLock().lock();
        try {
            dVar2.f2652c = 1;
            arrayList.addAll(dVar2.f2651b);
            dVar2.f2651b.clear();
            dVar2.f2650a.writeLock().unlock();
            dVar2.f2653d.post(new d.g(arrayList, dVar2.f2652c, null));
        } catch (Throwable th2) {
            dVar2.f2650a.writeLock().unlock();
            throw th2;
        }
    }
}
