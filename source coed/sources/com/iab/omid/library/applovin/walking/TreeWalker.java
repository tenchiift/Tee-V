package com.iab.omid.library.applovin.walking;

import android.os.Handler;
import android.os.Looper;
import android.view.View;
import com.iab.omid.library.applovin.internal.k;
import com.iab.omid.library.applovin.utils.f;
import com.iab.omid.library.applovin.utils.h;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.TimeUnit;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class TreeWalker implements com.iab.omid.library.applovin.processor.a.InterfaceC0189a {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static TreeWalker f21034i = new TreeWalker();
    private static Handler j = new Handler(Looper.getMainLooper());

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static Handler f21035k = null;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final Runnable f21036l = new b();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static final Runnable f21037m = new c();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f21039b;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private long f21045h;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private List<TreeWalkerTimeLogger> f21038a = new ArrayList();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f21040c = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final List<com.iab.omid.library.applovin.weakreference.a> f21041d = new ArrayList();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private com.iab.omid.library.applovin.walking.a f21043f = new com.iab.omid.library.applovin.walking.a();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private com.iab.omid.library.applovin.processor.b f21042e = new com.iab.omid.library.applovin.processor.b();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private com.iab.omid.library.applovin.walking.b f21044g = new com.iab.omid.library.applovin.walking.b(new com.iab.omid.library.applovin.walking.async.c());

    public interface TreeWalkerNanoTimeLogger extends TreeWalkerTimeLogger {
        void onTreeProcessedNano(int i10, long j);
    }

    public interface TreeWalkerTimeLogger {
        void onTreeProcessed(int i10, long j);
    }

    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            TreeWalker.this.f21044g.b();
        }
    }

    public class b implements Runnable {
        @Override // java.lang.Runnable
        public void run() {
            TreeWalker.getInstance().l();
        }
    }

    public class c implements Runnable {
        @Override // java.lang.Runnable
        public void run() {
            if (TreeWalker.f21035k != null) {
                TreeWalker.f21035k.post(TreeWalker.f21036l);
                TreeWalker.f21035k.postDelayed(TreeWalker.f21037m, 200L);
            }
        }
    }

    private void a(long j10) {
        if (this.f21038a.size() > 0) {
            for (TreeWalkerTimeLogger treeWalkerTimeLogger : this.f21038a) {
                treeWalkerTimeLogger.onTreeProcessed(this.f21039b, TimeUnit.NANOSECONDS.toMillis(j10));
                if (treeWalkerTimeLogger instanceof TreeWalkerNanoTimeLogger) {
                    ((TreeWalkerNanoTimeLogger) treeWalkerTimeLogger).onTreeProcessedNano(this.f21039b, j10);
                }
            }
        }
    }

    private void a(View view, com.iab.omid.library.applovin.processor.a aVar, JSONObject jSONObject, com.iab.omid.library.applovin.walking.c cVar, boolean z10) {
        aVar.a(view, jSONObject, this, cVar == com.iab.omid.library.applovin.walking.c.PARENT_VIEW, z10);
    }

    private void a(String str, View view, JSONObject jSONObject) {
        com.iab.omid.library.applovin.processor.a aVarB = this.f21042e.b();
        String strB = this.f21043f.b(str);
        if (strB != null) {
            JSONObject jSONObjectA = aVarB.a(view);
            com.iab.omid.library.applovin.utils.c.a(jSONObjectA, str);
            com.iab.omid.library.applovin.utils.c.b(jSONObjectA, strB);
            com.iab.omid.library.applovin.utils.c.a(jSONObject, jSONObjectA);
        }
    }

    private boolean a(View view, JSONObject jSONObject) {
        com.iab.omid.library.applovin.walking.a.C0191a c0191aB = this.f21043f.b(view);
        if (c0191aB == null) {
            return false;
        }
        com.iab.omid.library.applovin.utils.c.a(jSONObject, c0191aB);
        return true;
    }

    private boolean b(View view, JSONObject jSONObject) {
        String strC = this.f21043f.c(view);
        if (strC == null) {
            return false;
        }
        com.iab.omid.library.applovin.utils.c.a(jSONObject, strC);
        com.iab.omid.library.applovin.utils.c.a(jSONObject, Boolean.valueOf(this.f21043f.e(view)));
        com.iab.omid.library.applovin.utils.c.b(jSONObject, Boolean.valueOf(this.f21043f.c(strC)));
        this.f21043f.d();
        return true;
    }

    private void d() {
        a(f.b() - this.f21045h);
    }

    private void e() {
        this.f21039b = 0;
        this.f21041d.clear();
        this.f21040c = false;
        Iterator<com.iab.omid.library.applovin.adsession.a> it = com.iab.omid.library.applovin.internal.c.c().a().iterator();
        while (it.hasNext()) {
            if (it.next().g()) {
                this.f21040c = true;
                break;
            }
        }
        this.f21045h = f.b();
    }

    public static TreeWalker getInstance() {
        return f21034i;
    }

    private void i() {
        if (f21035k == null) {
            Handler handler = new Handler(Looper.getMainLooper());
            f21035k = handler;
            handler.post(f21036l);
            f21035k.postDelayed(f21037m, 200L);
        }
    }

    private void k() {
        Handler handler = f21035k;
        if (handler != null) {
            handler.removeCallbacks(f21037m);
            f21035k = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void l() {
        e();
        f();
        d();
        k.b().a();
    }

    @Override // com.iab.omid.library.applovin.processor.a.InterfaceC0189a
    public void a(View view, com.iab.omid.library.applovin.processor.a aVar, JSONObject jSONObject, boolean z10) {
        com.iab.omid.library.applovin.walking.c cVarD;
        TreeWalker treeWalker;
        if (h.f(view) && (cVarD = this.f21043f.d(view)) != com.iab.omid.library.applovin.walking.c.UNDERLYING_VIEW) {
            JSONObject jSONObjectA = aVar.a(view);
            com.iab.omid.library.applovin.utils.c.a(jSONObject, jSONObjectA);
            if (b(view, jSONObjectA)) {
                treeWalker = this;
            } else {
                boolean z11 = z10 || a(view, jSONObjectA);
                if (this.f21040c && cVarD == com.iab.omid.library.applovin.walking.c.OBSTRUCTION_VIEW && !z11) {
                    this.f21041d.add(new com.iab.omid.library.applovin.weakreference.a(view));
                }
                treeWalker = this;
                treeWalker.a(view, aVar, jSONObjectA, cVarD, z11);
            }
            treeWalker.f21039b++;
        }
    }

    public void addTimeLogger(TreeWalkerTimeLogger treeWalkerTimeLogger) {
        if (this.f21038a.contains(treeWalkerTimeLogger)) {
            return;
        }
        this.f21038a.add(treeWalkerTimeLogger);
    }

    public void f() {
        TreeWalker treeWalker;
        this.f21043f.e();
        long jB = f.b();
        com.iab.omid.library.applovin.processor.a aVarA = this.f21042e.a();
        if (this.f21043f.b().size() > 0) {
            for (String str : this.f21043f.b()) {
                JSONObject jSONObjectA = aVarA.a(null);
                a(str, this.f21043f.a(str), jSONObjectA);
                com.iab.omid.library.applovin.utils.c.c(jSONObjectA);
                HashSet<String> hashSet = new HashSet<>();
                hashSet.add(str);
                this.f21044g.a(jSONObjectA, hashSet, jB);
            }
        }
        if (this.f21043f.c().size() > 0) {
            JSONObject jSONObjectA2 = aVarA.a(null);
            treeWalker = this;
            treeWalker.a(null, aVarA, jSONObjectA2, com.iab.omid.library.applovin.walking.c.PARENT_VIEW, false);
            com.iab.omid.library.applovin.utils.c.c(jSONObjectA2);
            treeWalker.f21044g.b(jSONObjectA2, treeWalker.f21043f.c(), jB);
            if (treeWalker.f21040c) {
                Iterator<com.iab.omid.library.applovin.adsession.a> it = com.iab.omid.library.applovin.internal.c.c().a().iterator();
                while (it.hasNext()) {
                    it.next().a(treeWalker.f21041d);
                }
            }
        } else {
            treeWalker = this;
            treeWalker.f21044g.b();
        }
        treeWalker.f21043f.a();
    }

    public void g() {
        k();
    }

    public void h() {
        i();
    }

    public void j() {
        g();
        this.f21038a.clear();
        j.post(new a());
    }

    public void removeTimeLogger(TreeWalkerTimeLogger treeWalkerTimeLogger) {
        if (this.f21038a.contains(treeWalkerTimeLogger)) {
            this.f21038a.remove(treeWalkerTimeLogger);
        }
    }
}
