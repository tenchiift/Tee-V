package com.applovin.impl;

import android.os.Handler;
import java.util.HashSet;
import java.util.Set;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes.dex */
public final class c1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.p f6325a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Handler f6326b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Set f6327c = new HashSet();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final AtomicInteger f6328d = new AtomicInteger();

    public interface b {
        void a();

        boolean b();
    }

    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final String f6329a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final b f6330b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final long f6331c;

        private c(String str, long j, b bVar) {
            this.f6329a = str;
            this.f6331c = j;
            this.f6330b = bVar;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public b a() {
            return this.f6330b;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public long b() {
            return this.f6331c;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public String c() {
            return this.f6329a;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof c)) {
                return false;
            }
            String str = this.f6329a;
            String str2 = ((c) obj).f6329a;
            if (str != null) {
                return str.equalsIgnoreCase(str2);
            }
            return str2 == null;
        }

        public int hashCode() {
            String str = this.f6329a;
            if (str != null) {
                return str.hashCode();
            }
            return 0;
        }

        public String toString() {
            return "CountdownProxy{identifier='" + this.f6329a + "', countdownStepMillis=" + this.f6331c + '}';
        }
    }

    public c1(Handler handler, com.applovin.impl.sdk.l lVar) {
        if (handler == null) {
            throw new IllegalArgumentException("No handler specified.");
        }
        if (lVar == null) {
            throw new IllegalArgumentException("No sdk specified.");
        }
        this.f6326b = handler;
        this.f6325a = lVar.Q();
    }

    private void a(final c cVar, final int i10) {
        this.f6326b.postDelayed(new Runnable() { // from class: com.applovin.impl.x8
            @Override // java.lang.Runnable
            public final void run() {
                this.f8885a.b(cVar, i10);
            }
        }, cVar.b());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(c cVar, int i10) {
        b bVarA = cVar.a();
        if (!bVarA.b()) {
            if (com.applovin.impl.sdk.p.a()) {
                androidx.appcompat.app.q.f(new StringBuilder("Ending countdown for "), cVar.c(), this.f6325a, "CountdownManager");
                return;
            }
            return;
        }
        if (this.f6328d.get() != i10) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6325a.k("CountdownManager", "Killing duplicate countdown from previous generation: " + cVar.c());
                return;
            }
            return;
        }
        try {
            bVarA.a();
            a(cVar, i10);
        } catch (Throwable th2) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6325a.a("CountdownManager", "Encountered error on countdown step for: " + cVar.c(), th2);
            }
            a();
        }
    }

    public void a() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f6325a.a("CountdownManager", "Removing all countdowns...");
        }
        c();
        this.f6327c.clear();
    }

    public void a(String str, long j, b bVar) {
        if (j <= 0) {
            throw new IllegalArgumentException("Invalid step specified.");
        }
        if (this.f6326b == null) {
            throw new IllegalArgumentException("No handler specified.");
        }
        if (com.applovin.impl.sdk.p.a()) {
            a0.g.g("Adding countdown: ", str, this.f6325a, "CountdownManager");
        }
        this.f6327c.add(new c(str, j, bVar));
    }

    public void b() {
        HashSet<c> hashSet = new HashSet(this.f6327c);
        if (com.applovin.impl.sdk.p.a()) {
            this.f6325a.a("CountdownManager", "Starting " + hashSet.size() + " countdowns...");
        }
        int iIncrementAndGet = this.f6328d.incrementAndGet();
        for (c cVar : hashSet) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6325a.a("CountdownManager", "Starting countdown: " + cVar.c() + " for generation " + iIncrementAndGet + "...");
            }
            a(cVar, iIncrementAndGet);
        }
    }

    public void c() {
        if (com.applovin.impl.sdk.p.a()) {
            this.f6325a.a("CountdownManager", "Stopping countdowns...");
        }
        this.f6328d.incrementAndGet();
        this.f6326b.removeCallbacksAndMessages(null);
    }
}
