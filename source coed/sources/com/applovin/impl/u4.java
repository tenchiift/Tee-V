package com.applovin.impl;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public final class u4 {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Executor f8700i = new fb();
    public static final Executor j = new t1.e();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f8702b;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private volatile Object f8707g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private volatile Object f8708h;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Object f8701a = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final List f8703c = new ArrayList();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private volatile boolean f8704d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private volatile boolean f8705e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private volatile boolean f8706f = false;

    public interface a {
        void a(Object obj);
    }

    public interface b {
        void a(boolean z10, Object obj, Object obj2);
    }

    public u4(String str) {
        this.f8702b = str;
    }

    public static u4 a(String str, Object obj) {
        return new u4(str).b(obj);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(a aVar, boolean z10, Object obj, Object obj2) {
        if (z10) {
            return;
        }
        aVar.a(obj2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(b bVar) {
        try {
            bVar.a(this.f8705e, this.f8707g, this.f8708h);
        } catch (Throwable th2) {
            a(th2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(Runnable runnable, boolean z10, Object obj, Object obj2) {
        if (z10) {
            runnable.run();
        }
    }

    private void a(Throwable th2) {
        m1.a(th2);
        com.applovin.impl.sdk.l lVar = com.applovin.impl.sdk.l.E0;
        if (lVar != null) {
            lVar.E().a("Promise", "PromiseCallback: " + c(), th2);
        }
    }

    private void a(boolean z10, Object obj, Object obj2, boolean z11) {
        synchronized (this.f8701a) {
            try {
                if (this.f8704d) {
                    return;
                }
                this.f8707g = obj;
                this.f8708h = obj2;
                this.f8705e = z10;
                this.f8706f = z11;
                this.f8704d = true;
                Iterator it = this.f8703c.iterator();
                while (it.hasNext()) {
                    ((Runnable) it.next()).run();
                }
                this.f8703c.clear();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(Executor executor, b bVar) {
        try {
            executor.execute(new u9(2, this, bVar));
        } catch (Throwable th2) {
            a(th2);
        }
    }

    private Runnable c(Executor executor, b bVar) {
        return new com.applovin.impl.adview.u(this, executor, bVar, 2);
    }

    public u4 a(Object obj) {
        a(false, (Object) null, obj, false);
        return this;
    }

    public void a(Executor executor, a aVar) {
        a(executor, new c5.d0(aVar, 3));
    }

    public void a(Executor executor, b bVar) {
        Runnable runnableC = c(executor, bVar);
        synchronized (this.f8701a) {
            try {
                if (this.f8704d) {
                    runnableC.run();
                } else {
                    this.f8703c.add(runnableC);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a(Executor executor, final Runnable runnable) {
        a(executor, new b() { // from class: com.applovin.impl.eb
            @Override // com.applovin.impl.u4.b
            public final void a(boolean z10, Object obj, Object obj2) {
                u4.a(runnable, z10, obj, obj2);
            }
        });
    }

    public boolean a() {
        return this.f8704d && this.f8706f;
    }

    public u4 b(Object obj) {
        a(true, obj, (Object) null, false);
        return this;
    }

    public Object b() {
        m1.a(e());
        return this.f8708h;
    }

    public u4 c(Object obj) {
        a(false, (Object) null, obj, true);
        return this;
    }

    public String c() {
        String str = this.f8702b;
        return str != null ? str : super.toString();
    }

    public boolean d() {
        return this.f8704d;
    }

    public boolean e() {
        return this.f8704d && !this.f8705e;
    }

    public String toString() {
        String str;
        if (!this.f8704d) {
            str = "Waiting";
        } else if (this.f8705e) {
            str = "Success -> " + this.f8707g;
        } else {
            str = "Failed -> " + this.f8708h;
        }
        return "Promise(" + c() + ": " + str + ")";
    }
}
