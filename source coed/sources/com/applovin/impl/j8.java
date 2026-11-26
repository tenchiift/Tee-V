package com.applovin.impl;

import android.content.Intent;
import android.content.IntentFilter;
import com.applovin.impl.sdk.AppLovinBroadcastManager;
import com.applovin.impl.sdk.SessionTracker;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: loaded from: classes.dex */
public class j8 {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final Set f6960f = new HashSet();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final boolean f6961a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f6962b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Runnable f6963c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Object f6964d = new Object();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Timer f6965e;

    public class a extends TimerTask {

        /* JADX INFO: renamed from: com.applovin.impl.j8$a$a, reason: collision with other inner class name */
        public class C0068a implements AppLovinBroadcastManager.Receiver {
            public C0068a() {
            }

            @Override // com.applovin.impl.sdk.AppLovinBroadcastManager.Receiver
            public void onReceive(Intent intent, Map map) {
                AppLovinBroadcastManager.unregisterReceiver(this);
                j8.this.c();
            }
        }

        public a() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            if (!j8.this.f6962b.o0().isApplicationPaused() || j8.this.f6961a) {
                j8.this.c();
            } else {
                AppLovinBroadcastManager.registerReceiver(new C0068a(), new IntentFilter(SessionTracker.ACTION_APPLICATION_RESUMED));
            }
        }
    }

    private j8(long j, boolean z10, com.applovin.impl.sdk.l lVar, Runnable runnable) {
        Timer timer = new Timer();
        this.f6965e = timer;
        if (j < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.g(j, "Cannot create wall clock timer. Invalid timer length: "));
        }
        if (lVar == null) {
            throw new IllegalArgumentException("Cannot create wall clock timer. Sdk is null");
        }
        if (runnable == null) {
            throw new IllegalArgumentException("Cannot create wall clock timer. Runnable is null.");
        }
        this.f6961a = z10;
        this.f6962b = lVar;
        this.f6963c = runnable;
        f6960f.add(this);
        timer.schedule(b(), j);
    }

    public static j8 a(long j, boolean z10, com.applovin.impl.sdk.l lVar, Runnable runnable) {
        return new j8(j, z10, lVar, runnable);
    }

    private TimerTask b() {
        return new a();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c() {
        Runnable runnable = this.f6963c;
        if (runnable != null) {
            runnable.run();
            a();
        }
    }

    public void a() {
        synchronized (this.f6964d) {
            this.f6965e.cancel();
            this.f6963c = null;
            f6960f.remove(this);
        }
    }
}
