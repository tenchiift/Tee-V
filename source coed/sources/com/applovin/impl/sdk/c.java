package com.applovin.impl.sdk;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class c implements h.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final l f8259a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Map f8260b = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Object f8261c = new Object();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final List f8262d = new ArrayList();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Object f8263e = new Object();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final Set f8264f = new HashSet();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Set f8265g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f8266h;

    public interface a {
        void a(List list);
    }

    public c(l lVar) {
        HashSet hashSet = new HashSet();
        this.f8265g = hashSet;
        this.f8266h = false;
        this.f8259a = lVar;
        hashSet.add(h.c.LOADING);
        hashSet.add(h.c.LOAD);
        hashSet.add(h.c.SHOW);
        hashSet.add(h.c.CLICK);
        hashSet.add(h.c.SHOW_ERROR);
        hashSet.add(h.c.DESTROY);
    }

    private List b() {
        ArrayList arrayList;
        synchronized (this.f8263e) {
            arrayList = new ArrayList(this.f8262d);
        }
        return arrayList;
    }

    private void b(h.b bVar) {
        synchronized (this.f8261c) {
            try {
                if (bVar == null) {
                    return;
                }
                String strB = bVar.b();
                if (bVar.c() == h.c.DESTROY) {
                    this.f8260b.remove(strB);
                } else {
                    if (this.f8260b.containsKey(strB)) {
                        return;
                    }
                    this.f8260b.put(strB, bVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private boolean c() {
        return this.f8264f.isEmpty() && this.f8262d.isEmpty();
    }

    private void d() {
        List listA = a();
        Iterator it = b().iterator();
        while (it.hasNext()) {
            ((a) it.next()).a(listA);
        }
    }

    public List a() {
        ArrayList arrayList;
        synchronized (this.f8261c) {
            try {
                arrayList = new ArrayList(this.f8260b.size());
                Iterator it = this.f8260b.values().iterator();
                while (it.hasNext()) {
                    arrayList.add(((h.b) it.next()).a());
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return arrayList;
    }

    public void a(a aVar) {
        synchronized (this.f8263e) {
            if (aVar != null) {
                try {
                    if (!this.f8262d.contains(aVar)) {
                        this.f8262d.add(aVar);
                        if (!this.f8266h) {
                            this.f8259a.m().a(this, this.f8265g);
                            this.f8266h = true;
                        }
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    @Override // com.applovin.impl.sdk.h.d
    public void a(h.b bVar) {
        b(bVar);
        d();
    }

    public void a(Object obj) {
        synchronized (this.f8263e) {
            try {
                this.f8264f.add(obj);
                if (!this.f8266h) {
                    this.f8259a.m().a(this, this.f8265g);
                    this.f8266h = true;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void b(a aVar) {
        synchronized (this.f8263e) {
            try {
                this.f8262d.remove(aVar);
                if (this.f8266h && c()) {
                    this.f8259a.m().a(this);
                    this.f8266h = false;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void b(Object obj) {
        synchronized (this.f8263e) {
            try {
                this.f8264f.remove(obj);
                if (this.f8266h && c()) {
                    this.f8259a.m().a(this);
                    this.f8266h = false;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
