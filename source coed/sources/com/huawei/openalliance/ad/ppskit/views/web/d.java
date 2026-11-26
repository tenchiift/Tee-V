package com.huawei.openalliance.ad.ppskit.views.web;

import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.dn;

/* JADX INFO: loaded from: classes3.dex */
public class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19884a = "PreloadWebViewMonitor";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f19885b = 60000;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f19886c = "PRELOAD_";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final String f19887d = f19886c + hashCode();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f19888e = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private a f19889f;

    public interface a {
        void a();
    }

    public d(a aVar) {
        this.f19889f = aVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c() {
        lw.a(f19884a, "unbindService");
        this.f19889f.a();
    }

    public synchronized void a() {
        this.f19888e++;
        dn.a(this.f19887d);
        lw.a(f19884a, "inc count: %s", Integer.valueOf(this.f19888e));
    }

    public synchronized void b() {
        try {
            int i10 = this.f19888e - 1;
            this.f19888e = i10;
            if (i10 < 0) {
                this.f19888e = 0;
            }
            lw.a(f19884a, "dec count: %s", Integer.valueOf(this.f19888e));
            if (this.f19888e <= 0) {
                dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.web.d.1
                    @Override // java.lang.Runnable
                    public void run() {
                        d.this.c();
                    }
                }, this.f19887d, 60000L);
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }
}
