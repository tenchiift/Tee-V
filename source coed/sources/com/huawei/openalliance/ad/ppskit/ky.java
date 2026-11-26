package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.utils.dn;

/* JADX INFO: loaded from: classes3.dex */
public class ky {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final int f16473a = 60000;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f16474b = "unbindTask";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f16475c = "Monitor";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private a f16476d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final String f16477e = f16474b + hashCode();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f16478f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f16479g;

    public interface a {
        void d();
    }

    public ky(String str, a aVar) {
        this.f16479g = str;
        this.f16476d = aVar;
    }

    private String c() {
        return "Monitor_" + this.f16479g;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d() {
        lw.b(c(), "unbindService");
        this.f16476d.d();
    }

    public synchronized void a() {
        this.f16478f++;
        dn.a(this.f16477e);
        lw.b(c(), "inc count: %d", Integer.valueOf(this.f16478f));
    }

    public synchronized void b() {
        try {
            int i10 = this.f16478f - 1;
            this.f16478f = i10;
            if (i10 < 0) {
                this.f16478f = 0;
            }
            lw.b(c(), "dec count: %d", Integer.valueOf(this.f16478f));
            if (this.f16478f <= 0) {
                dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ky.1
                    @Override // java.lang.Runnable
                    public void run() {
                        ky.this.d();
                    }
                }, this.f16477e, 60000L);
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }
}
