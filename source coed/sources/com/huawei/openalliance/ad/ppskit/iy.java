package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.download.d;
import j$.util.concurrent.ConcurrentHashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class iy implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Map<String, Set<d<ja>>> f16323a = new ConcurrentHashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private bc f16324b;

    public iy(Context context) {
        this.f16324b = new av(context);
    }

    private synchronized Set<d<ja>> a(String str) {
        return this.f16323a.get(str);
    }

    private void a(final String str, final ja jaVar) {
        if (this.f16324b != null) {
            final long jCurrentTimeMillis = System.currentTimeMillis();
            com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.iy.1
                @Override // java.lang.Runnable
                public void run() {
                    iy.this.f16324b.a(jaVar, str, jCurrentTimeMillis);
                }
            });
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    public void a(ja jaVar) {
        Set<d<ja>> setA = a(jaVar.o());
        if (setA != null) {
            Iterator<d<ja>> it = setA.iterator();
            while (it.hasNext()) {
                it.next().a(jaVar);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    public void a(ja jaVar, boolean z10) {
        Set<d<ja>> setA = a(jaVar.o());
        if (setA != null) {
            Iterator<d<ja>> it = setA.iterator();
            while (it.hasNext()) {
                it.next().a(jaVar, z10);
            }
        }
    }

    public synchronized void a(String str, d<ja> dVar) {
        if (dVar != null) {
            try {
                if (!TextUtils.isEmpty(str)) {
                    Set<d<ja>> hashSet = this.f16323a.get(str);
                    if (hashSet == null) {
                        hashSet = new HashSet<>();
                        this.f16323a.put(str, hashSet);
                    }
                    hashSet.add(dVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    public void b(ja jaVar) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    public void b(ja jaVar, boolean z10) {
        Set<d<ja>> setA = a(jaVar.o());
        if (setA != null) {
            Iterator<d<ja>> it = setA.iterator();
            while (it.hasNext()) {
                it.next().b(jaVar, z10);
            }
        }
    }

    public synchronized void b(String str, d<ja> dVar) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        Set<d<ja>> set = this.f16323a.get(str);
        if (set != null && set.size() > 0) {
            set.remove(dVar);
            if (set.size() <= 0) {
                this.f16323a.remove(str);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    public void c(ja jaVar) {
        jaVar.a(Long.valueOf(com.huawei.openalliance.ad.ppskit.utils.ay.d()));
        a(am.ai, jaVar);
        Set<d<ja>> setA = a(jaVar.o());
        if (setA != null) {
            Iterator<d<ja>> it = setA.iterator();
            while (it.hasNext()) {
                it.next().c(jaVar);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    public void c(ja jaVar, boolean z10) {
        Set<d<ja>> setA = a(jaVar.o());
        if (setA != null) {
            Iterator<d<ja>> it = setA.iterator();
            while (it.hasNext()) {
                it.next().c(jaVar, z10);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    public void d(ja jaVar) {
        Set<d<ja>> setA = a(jaVar.o());
        if (setA != null) {
            Iterator<d<ja>> it = setA.iterator();
            while (it.hasNext()) {
                it.next().d(jaVar);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    public void e(ja jaVar) {
        a("5", jaVar);
        Set<d<ja>> setA = a(jaVar.o());
        if (setA != null) {
            Iterator<d<ja>> it = setA.iterator();
            while (it.hasNext()) {
                it.next().e(jaVar);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    public void f(ja jaVar) {
        Set<d<ja>> setA = a(jaVar.o());
        if (setA != null) {
            Iterator<d<ja>> it = setA.iterator();
            while (it.hasNext()) {
                it.next().f(jaVar);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.d
    public void g(ja jaVar) {
        a("2", jaVar);
        Set<d<ja>> setA = a(jaVar.o());
        if (setA != null) {
            Iterator<d<ja>> it = setA.iterator();
            while (it.hasNext()) {
                it.next().g(jaVar);
            }
        }
    }
}
