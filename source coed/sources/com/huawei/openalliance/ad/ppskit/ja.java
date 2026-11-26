package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.download.DownloadTask;

/* JADX INFO: loaded from: classes3.dex */
public class ja extends DownloadTask {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f16352b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f16353c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String f16354d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Long f16355e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Long f16356f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private String f16358h;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private int f16351a = -1;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f16357g = false;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private boolean f16359a = false;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private String f16360b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private int f16361c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private String f16362d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private String f16363e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private String f16364f;

        public a a(int i10) {
            this.f16361c = i10;
            return this;
        }

        public a a(String str) {
            this.f16360b = str;
            return this;
        }

        public a a(boolean z10) {
            this.f16359a = z10;
            return this;
        }

        public ja a(Context context) {
            ja jaVar = new ja();
            jaVar.a(this.f16359a);
            String strA = com.huawei.openalliance.ad.ppskit.utils.da.a(this.f16360b);
            jaVar.j(strA);
            jaVar.e(iz.a(context).c(strA));
            jaVar.d(com.huawei.openalliance.ad.ppskit.constant.et.f14877g + strA);
            jaVar.a(this.f16360b);
            jaVar.c(this.f16362d);
            jaVar.a(this.f16361c);
            jaVar.e(0);
            jaVar.l(this.f16364f);
            jaVar.k(this.f16363e);
            return jaVar;
        }

        public a b(String str) {
            this.f16362d = str;
            return this;
        }

        public a c(String str) {
            this.f16363e = str;
            return this;
        }

        public a d(String str) {
            this.f16364f = str;
            return this;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.DownloadTask
    public String A() {
        return this.f16353c;
    }

    public String Q() {
        return this.f16354d;
    }

    public boolean R() {
        return this.f16357g;
    }

    public Long S() {
        return this.f16355e;
    }

    public Long T() {
        return this.f16356f;
    }

    public int U() {
        return this.f16351a;
    }

    public String V() {
        return this.f16358h;
    }

    public void a(Long l10) {
        this.f16355e = l10;
    }

    public void b(Long l10) {
        this.f16356f = l10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.DownloadTask
    public boolean equals(Object obj) {
        return super.equals(obj);
    }

    public void g(boolean z10) {
        this.f16357g = z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.DownloadTask
    public int hashCode() {
        return super.hashCode();
    }

    public void i(int i10) {
        this.f16351a = i10;
    }

    public void j(String str) {
        this.f16352b = str;
    }

    public void k(String str) {
        this.f16353c = str;
    }

    public void l(String str) {
        this.f16354d = str;
    }

    public void m(String str) {
        this.f16358h = str;
    }

    @Override // com.huawei.openalliance.ad.ppskit.download.DownloadTask
    public String o() {
        return this.f16352b;
    }
}
