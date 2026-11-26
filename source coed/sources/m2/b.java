package m2;

import android.content.Context;
import android.os.Build;
import android.os.Handler;
import android.text.TextUtils;
import e8.m;
import ha.c0;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import k2.k;
import l2.d;
import l2.j;
import p2.c;
import t2.p;
import u2.h;

/* JADX INFO: loaded from: classes.dex */
public final class b implements d, c, l2.a {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final String f28020i = k.e("GreedyScheduler");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f28021a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j f28022b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final p2.d f28023c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a f28025e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f28026f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Boolean f28028h;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final HashSet f28024d = new HashSet();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Object f28027g = new Object();

    public b(Context context, androidx.work.a aVar, w2.b bVar, j jVar) {
        this.f28021a = context;
        this.f28022b = jVar;
        this.f28023c = new p2.d(context, bVar, this);
        this.f28025e = new a(this, aVar.f4268e);
    }

    @Override // l2.d
    public final void a(String str) {
        Runnable runnable;
        Boolean bool = this.f28028h;
        j jVar = this.f28022b;
        if (bool == null) {
            this.f28028h = Boolean.valueOf(h.a(this.f28021a, jVar.f27097b));
        }
        if (!this.f28028h.booleanValue()) {
            k.c().d(f28020i, "Ignoring schedule request in non-main process", new Throwable[0]);
            return;
        }
        if (!this.f28026f) {
            jVar.f27101f.a(this);
            this.f28026f = true;
        }
        k.c().a(new Throwable[0]);
        a aVar = this.f28025e;
        if (aVar != null && (runnable = (Runnable) aVar.f28019c.remove(str)) != null) {
            ((Handler) aVar.f28018b.f22451a).removeCallbacks(runnable);
        }
        jVar.h(str);
    }

    @Override // p2.c
    public final void b(List<String> list) {
        for (String str : list) {
            k.c().a(new Throwable[0]);
            this.f28022b.h(str);
        }
    }

    @Override // l2.d
    public final boolean c() {
        return false;
    }

    @Override // l2.a
    public final void d(String str, boolean z10) {
        synchronized (this.f28027g) {
            try {
                for (p pVar : this.f28024d) {
                    if (pVar.f34066a.equals(str)) {
                        k.c().a(new Throwable[0]);
                        this.f28024d.remove(pVar);
                        this.f28023c.c(this.f28024d);
                        break;
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // p2.c
    public final void e(List<String> list) {
        ArrayList arrayList = (ArrayList) list;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            k.c().a(new Throwable[0]);
            this.f28022b.g((String) obj, null);
        }
    }

    @Override // l2.d
    public final void f(p... pVarArr) {
        if (this.f28028h == null) {
            this.f28028h = Boolean.valueOf(h.a(this.f28021a, this.f28022b.f27097b));
        }
        if (!this.f28028h.booleanValue()) {
            k.c().d(f28020i, "Ignoring schedule request in a secondary process", new Throwable[0]);
            return;
        }
        if (!this.f28026f) {
            this.f28022b.f27101f.a(this);
            this.f28026f = true;
        }
        HashSet hashSet = new HashSet();
        HashSet hashSet2 = new HashSet();
        for (p pVar : pVarArr) {
            long jA = pVar.a();
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (pVar.f34067b == k2.p.f26188a) {
                if (jCurrentTimeMillis < jA) {
                    a aVar = this.f28025e;
                    if (aVar != null) {
                        m mVar = aVar.f28018b;
                        HashMap map = aVar.f28019c;
                        Runnable runnable = (Runnable) map.remove(pVar.f34066a);
                        if (runnable != null) {
                            ((Handler) mVar.f22451a).removeCallbacks(runnable);
                        }
                        c0 c0Var = new c0(aVar, pVar);
                        map.put(pVar.f34066a, c0Var);
                        ((Handler) mVar.f22451a).postDelayed(c0Var, pVar.a() - System.currentTimeMillis());
                    }
                } else if (pVar.b()) {
                    int i10 = Build.VERSION.SDK_INT;
                    if (i10 >= 23 && pVar.j.f26152c) {
                        k kVarC = k.c();
                        pVar.toString();
                        kVarC.a(new Throwable[0]);
                    } else if (i10 < 24 || pVar.j.f26157h.f26158a.size() <= 0) {
                        hashSet.add(pVar);
                        hashSet2.add(pVar.f34066a);
                    } else {
                        k kVarC2 = k.c();
                        pVar.toString();
                        kVarC2.a(new Throwable[0]);
                    }
                } else {
                    k.c().a(new Throwable[0]);
                    this.f28022b.g(pVar.f34066a, null);
                }
            }
        }
        synchronized (this.f28027g) {
            try {
                if (!hashSet.isEmpty()) {
                    k kVarC3 = k.c();
                    TextUtils.join(",", hashSet2);
                    kVarC3.a(new Throwable[0]);
                    this.f28024d.addAll(hashSet);
                    this.f28023c.c(this.f28024d);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
