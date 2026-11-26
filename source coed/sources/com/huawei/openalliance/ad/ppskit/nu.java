package com.huawei.openalliance.ad.ppskit;

import android.view.View;

/* JADX INFO: loaded from: classes3.dex */
public class nu extends nw {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17168a = "PPSNativeViewMonitor";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private a f17169c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private long f17170d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f17171e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f17172f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private long f17173g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f17174h;

    public interface a {
        void a(long j, int i10);

        void b(long j, int i10);

        void c();

        void d();
    }

    public nu(View view, a aVar) {
        super(view);
        this.f17170d = 500L;
        this.f17171e = 50;
        this.f17172f = false;
        this.f17169c = aVar;
        this.f17173g = com.huawei.openalliance.ad.ppskit.utils.ay.d();
    }

    private void h() {
        if (this.f17172f) {
            return;
        }
        lw.b(f17168a, "viewShowStartRecord");
        this.f17172f = true;
        this.f17173g = System.currentTimeMillis();
        a aVar = this.f17169c;
        if (aVar != null) {
            aVar.c();
        }
    }

    private void i() {
        int i10;
        a aVar;
        if (this.f17172f) {
            lw.b(f17168a, "viewShowEndRecord");
            this.f17172f = false;
            long jCurrentTimeMillis = System.currentTimeMillis() - this.f17173g;
            if (lw.a()) {
                lw.a(f17168a, "max visible area percentage: %d duration: %d", Integer.valueOf(this.f17174h), Long.valueOf(jCurrentTimeMillis));
            }
            if (jCurrentTimeMillis >= this.f17170d && (i10 = this.f17174h) >= this.f17171e && (aVar = this.f17169c) != null) {
                aVar.a(jCurrentTimeMillis, i10);
            }
            this.f17174h = 0;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nw
    public void a() {
        a aVar = this.f17169c;
        if (aVar != null) {
            aVar.d();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nw
    public void a(int i10) {
        if (i10 > this.f17174h) {
            this.f17174h = i10;
        }
        if (i10 >= this.f17171e) {
            h();
        } else {
            i();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nw
    public void a(long j, int i10) {
        i();
        a aVar = this.f17169c;
        if (aVar != null) {
            aVar.b(j, i10);
        }
    }

    public void b() {
        this.f17171e = 50;
        this.f17170d = 500L;
    }

    public void b(long j, int i10) {
        this.f17171e = i10;
        this.f17170d = j;
    }

    public int c() {
        return this.f17174h;
    }

    public long d() {
        return this.f17173g;
    }
}
