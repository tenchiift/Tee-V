package md;

import ag.l;
import cc.r;
import dc.m;
import dc.s;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.locks.Condition;
import java.util.concurrent.locks.ReentrantLock;
import kd.f;
import ld.j;
import qd.d;
import qd.e;

/* JADX INFO: loaded from: classes3.dex */
public final class a implements Runnable {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final long f28275f = TimeUnit.SECONDS.toMillis(10);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e f28276a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ReentrantLock f28277b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Condition f28278c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final LinkedHashMap f28279d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f28280e;

    public a(d dVar, j jVar) {
        this.f28280e = jVar;
        this.f28276a = new e((l) dVar.f31639c);
        ReentrantLock reentrantLock = new ReentrantLock();
        this.f28277b = reentrantLock;
        this.f28278c = reentrantLock.newCondition();
        this.f28279d = new LinkedHashMap();
    }

    public final void a() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        LinkedHashMap linkedHashMap = this.f28279d;
        Collection collectionValues = linkedHashMap.values();
        ArrayList arrayList = new ArrayList();
        for (Object obj : collectionValues) {
            if (((f) obj).b() < jCurrentTimeMillis) {
                arrayList.add(obj);
            }
        }
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj2 = arrayList.get(i10);
            i10++;
            f fVar = (f) obj2;
            linkedHashMap.remove(fVar.i());
            this.f28280e.invoke(fVar);
        }
    }

    public final void b() throws InterruptedException {
        LinkedHashMap linkedHashMap = this.f28279d;
        if (linkedHashMap.isEmpty()) {
            return;
        }
        Collection collectionValues = linkedHashMap.values();
        ArrayList arrayList = new ArrayList(m.O(collectionValues));
        Iterator it = collectionValues.iterator();
        while (it.hasNext()) {
            arrayList.add(Long.valueOf(((f) it.next()).b()));
        }
        Long l10 = (Long) s.k0(arrayList);
        long jLongValue = (l10 != null ? l10.longValue() : 0L) - System.currentTimeMillis();
        long j = f28275f;
        this.f28278c.await(Math.max(jLongValue + j, j), TimeUnit.MILLISECONDS);
    }

    @Override // java.lang.Runnable
    public final void run() {
        Thread threadCurrentThread = Thread.currentThread();
        threadCurrentThread.setName(threadCurrentThread.getName() + "-device-holder");
        ReentrantLock reentrantLock = this.f28277b;
        reentrantLock.lock();
        while (!this.f28276a.a()) {
            try {
                try {
                    while (this.f28279d.isEmpty()) {
                        this.f28278c.await();
                    }
                    a();
                    b();
                } catch (InterruptedException unused) {
                }
            } catch (Throwable th2) {
                reentrantLock.unlock();
                throw th2;
            }
        }
        r rVar = r.f5602a;
        reentrantLock.unlock();
    }
}
