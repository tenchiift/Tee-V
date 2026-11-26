package com.huawei.openalliance.ad.ppskit.inter.data;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdSource;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ApkInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.CtrlExt;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.UUID;

/* JADX INFO: loaded from: classes3.dex */
public class c {
    private boolean A;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected final String f16238a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected AdContentData f16239b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f16240c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String f16241d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private List<AdSource> f16242e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f16243f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private AppInfo f16244g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f16245h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f16246i;
    private boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private VideoInfo f16247k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private String f16248l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private String f16249m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private List<ImageInfo> f16250n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private List<ImageInfo> f16251o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private long f16252p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private boolean f16253q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private boolean f16254r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private String f16255s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private String f16256t;
    private String u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private int f16257v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private String f16258w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private String f16259x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private String f16260y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private boolean f16261z;

    public c(AdContentData adContentData, String str) {
        String string = UUID.randomUUID().toString();
        this.f16238a = string;
        this.f16245h = false;
        this.f16246i = false;
        this.j = false;
        this.f16252p = -1L;
        this.f16253q = false;
        this.f16254r = false;
        this.f16257v = 1;
        this.A = true;
        this.f16239b = adContentData;
        this.u = str;
        if (adContentData != null) {
            adContentData.t(string);
        }
    }

    public static List<ImageInfo> a(List<com.huawei.openalliance.ad.ppskit.beans.metadata.ImageInfo> list) {
        ArrayList arrayList = new ArrayList();
        if (list != null && !list.isEmpty()) {
            Iterator<com.huawei.openalliance.ad.ppskit.beans.metadata.ImageInfo> it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(new ImageInfo(it.next()));
            }
        }
        return arrayList;
    }

    public boolean A() {
        return this.f16245h;
    }

    public boolean B() {
        return this.f16246i;
    }

    public boolean C() {
        return this.j;
    }

    public VideoInfo D() {
        MetaData metaDataQ;
        if (this.f16247k == null && (metaDataQ = q()) != null) {
            this.f16247k = new VideoInfo(metaDataQ.b());
        }
        return this.f16247k;
    }

    public int E() {
        AdContentData adContentData = this.f16239b;
        if (adContentData != null) {
            return adContentData.w();
        }
        return 2;
    }

    public String F() {
        AdContentData adContentData = this.f16239b;
        if (adContentData != null) {
            return de.e(adContentData.d());
        }
        return null;
    }

    public String G() {
        AdContentData adContentData = this.f16239b;
        if (adContentData != null) {
            return adContentData.J();
        }
        return null;
    }

    public String H() {
        AdContentData adContentData = this.f16239b;
        return adContentData != null ? adContentData.Q() : "3";
    }

    public String I() {
        MetaData metaDataQ;
        if (this.f16248l == null && (metaDataQ = q()) != null) {
            this.f16248l = de.e(metaDataQ.c());
        }
        return this.f16248l;
    }

    public String J() {
        MetaData metaDataQ;
        if (this.f16249m == null && (metaDataQ = q()) != null) {
            this.f16249m = de.e(metaDataQ.d());
        }
        return this.f16249m;
    }

    public List<ImageInfo> K() {
        MetaData metaDataQ;
        if (this.f16250n == null && (metaDataQ = q()) != null) {
            this.f16250n = a(metaDataQ.m());
        }
        return this.f16250n;
    }

    public List<ImageInfo> L() {
        MetaData metaDataQ;
        if (this.f16251o == null && (metaDataQ = q()) != null) {
            this.f16251o = a(metaDataQ.e());
        }
        return this.f16251o;
    }

    public long M() {
        MetaData metaDataQ;
        if (this.f16252p < 0 && (metaDataQ = q()) != null) {
            this.f16252p = metaDataQ.w();
        }
        return this.f16252p;
    }

    public boolean N() {
        return this.f16253q;
    }

    public String O() {
        MetaData metaDataQ;
        if (this.f16255s == null && (metaDataQ = q()) != null) {
            this.f16255s = metaDataQ.x();
        }
        return this.f16255s;
    }

    public String P() {
        MetaData metaDataQ;
        if (this.f16256t == null && (metaDataQ = q()) != null) {
            this.f16256t = metaDataQ.y();
        }
        return this.f16256t;
    }

    public int Q() {
        return this.f16257v;
    }

    public String R() {
        AdContentData adContentData;
        if (this.f16258w == null && (adContentData = this.f16239b) != null) {
            String strAa = adContentData.aa();
            if (!de.a(strAa)) {
                this.f16258w = strAa;
            }
        }
        return this.f16258w;
    }

    public String S() {
        AdContentData adContentData;
        if (this.f16259x == null && (adContentData = this.f16239b) != null) {
            String strAb = adContentData.ab();
            if (!de.a(strAb)) {
                this.f16259x = strAb;
            }
        }
        return this.f16259x;
    }

    public String T() {
        AdContentData adContentData;
        if (this.f16260y == null && (adContentData = this.f16239b) != null) {
            String strAc = adContentData.ac();
            if (!de.a(strAc)) {
                this.f16260y = strAc;
            }
        }
        return this.f16260y;
    }

    public boolean U() {
        return this.f16261z;
    }

    public String V() {
        AdContentData adContentData = this.f16239b;
        if (adContentData != null) {
            return adContentData.v();
        }
        return null;
    }

    public boolean W() {
        return this.A;
    }

    public int X() {
        AdContentData adContentData = this.f16239b;
        if (adContentData == null || adContentData.ap() == null) {
            return 0;
        }
        return this.f16239b.ap().intValue();
    }

    public void a(int i10) {
        this.f16257v = i10;
    }

    public void a(long j) {
        AdContentData adContentData = this.f16239b;
        if (adContentData != null) {
            adContentData.e(j);
        }
    }

    public void a(String str) {
        AdContentData adContentData = this.f16239b;
        if (adContentData != null) {
            adContentData.d(str);
        }
    }

    public void a(boolean z10) {
        AdContentData adContentData = this.f16239b;
        if (adContentData != null) {
            adContentData.a(z10);
        }
    }

    public boolean a() {
        AdContentData adContentData = this.f16239b;
        if (adContentData != null) {
            return adContentData.P();
        }
        return false;
    }

    public String b() {
        MetaData metaDataQ;
        if (this.f16240c == null && (metaDataQ = q()) != null) {
            this.f16240c = de.e(metaDataQ.a());
        }
        return this.f16240c;
    }

    public void b(boolean z10) {
        this.f16254r = z10;
    }

    public String c() {
        AdContentData adContentData = this.f16239b;
        if (adContentData != null) {
            return adContentData.i();
        }
        return null;
    }

    public void c(boolean z10) {
        this.f16245h = z10;
    }

    public String d() {
        return this.u;
    }

    public void d(boolean z10) {
        this.f16246i = z10;
    }

    public String e() {
        MetaData metaDataQ = q();
        return metaDataQ != null ? metaDataQ.r() : "2";
    }

    public void e(boolean z10) {
        this.j = z10;
    }

    public boolean equals(Object obj) {
        if (obj == null) {
            return false;
        }
        if (this == obj) {
            return true;
        }
        String strC = c();
        if (!(obj instanceof c) || strC == null) {
            return false;
        }
        return TextUtils.equals(strC, ((c) obj).c());
    }

    public CtrlExt f() {
        AdContentData adContentData = this.f16239b;
        if (adContentData != null) {
            return adContentData.b();
        }
        return null;
    }

    public void f(boolean z10) {
        this.f16253q = z10;
    }

    public void g(boolean z10) {
        this.f16261z = z10;
    }

    public boolean g() {
        return this.f16254r;
    }

    public int h() {
        AdContentData adContentData = this.f16239b;
        if (adContentData != null) {
            return adContentData.y();
        }
        return 0;
    }

    public void h(boolean z10) {
        this.A = z10;
    }

    public int hashCode() {
        String strC = c();
        return (strC != null ? strC.hashCode() : -1) & super.hashCode();
    }

    public String i() {
        AdContentData adContentData = this.f16239b;
        return adContentData != null ? adContentData.j() : "";
    }

    public String j() {
        MetaData metaDataQ;
        if (this.f16241d == null && (metaDataQ = q()) != null) {
            this.f16241d = de.e(metaDataQ.i());
        }
        return this.f16241d;
    }

    public List<AdSource> k() {
        MetaData metaDataQ;
        if (this.f16242e == null && (metaDataQ = q()) != null) {
            this.f16242e = metaDataQ.I();
        }
        return this.f16242e;
    }

    public String l() {
        AdContentData adContentData;
        if (this.f16243f == null && (adContentData = this.f16239b) != null) {
            this.f16243f = adContentData.E();
        }
        return this.f16243f;
    }

    public long m() {
        AdContentData adContentData = this.f16239b;
        if (adContentData != null) {
            return adContentData.n();
        }
        return 0L;
    }

    public long n() {
        AdContentData adContentData = this.f16239b;
        if (adContentData != null) {
            return adContentData.m();
        }
        return 0L;
    }

    public boolean o() {
        return n() < System.currentTimeMillis();
    }

    public String p() {
        MetaData metaDataQ = q();
        return metaDataQ != null ? metaDataQ.l() : "";
    }

    public MetaData q() {
        AdContentData adContentData = this.f16239b;
        if (adContentData != null) {
            return adContentData.e();
        }
        return null;
    }

    public AdContentData r() {
        return this.f16239b;
    }

    public String s() {
        AdContentData adContentData = this.f16239b;
        if (adContentData != null) {
            return adContentData.h();
        }
        return null;
    }

    public long t() {
        MetaData metaDataQ = q();
        if (metaDataQ != null) {
            return metaDataQ.g();
        }
        return 500L;
    }

    public int u() {
        MetaData metaDataQ = q();
        if (metaDataQ != null) {
            return metaDataQ.h();
        }
        return 50;
    }

    public String v() {
        MetaData metaDataQ = q();
        return metaDataQ != null ? metaDataQ.k() : "";
    }

    public String w() {
        MetaData metaDataQ = q();
        return metaDataQ != null ? metaDataQ.j() : "";
    }

    public String x() {
        return this.f16238a;
    }

    public AppInfo y() {
        MetaData metaDataQ;
        ApkInfo apkInfoP;
        if (this.f16244g == null && (metaDataQ = q()) != null && (apkInfoP = metaDataQ.p()) != null) {
            AppInfo appInfo = new AppInfo(apkInfoP);
            appInfo.k(p());
            appInfo.s(x());
            appInfo.j(metaDataQ.B());
            this.f16244g = appInfo;
        }
        return this.f16244g;
    }

    public List<Integer> z() {
        AdContentData adContentData = this.f16239b;
        if (adContentData != null) {
            return adContentData.D();
        }
        return null;
    }
}
