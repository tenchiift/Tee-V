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
public class b {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f16219c = -1;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected final String f16220a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected AdContentData f16221b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String f16222d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private String f16223e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private AppInfo f16224f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f16225g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f16226h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f16227i;
    private VideoInfo j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private String f16228k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private String f16229l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private List<ImageInfo> f16230m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private long f16231n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private boolean f16232o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private boolean f16233p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private String f16234q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private String f16235r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private String f16236s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private List<AdSource> f16237t;
    private String u;

    public b(AdContentData adContentData, String str) {
        String string = UUID.randomUUID().toString();
        this.f16220a = string;
        this.f16225g = false;
        this.f16226h = false;
        this.f16227i = false;
        this.f16231n = -1L;
        this.f16232o = false;
        this.f16233p = false;
        this.f16221b = adContentData;
        this.f16236s = str;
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

    public AppInfo A() {
        MetaData metaDataR;
        ApkInfo apkInfoP;
        if (this.f16224f == null && (metaDataR = r()) != null && (apkInfoP = metaDataR.p()) != null) {
            AppInfo appInfo = new AppInfo(apkInfoP);
            appInfo.k(q());
            appInfo.s(z());
            appInfo.j(metaDataR.B());
            this.f16224f = appInfo;
        }
        return this.f16224f;
    }

    public List<Integer> B() {
        AdContentData adContentData = this.f16221b;
        if (adContentData != null) {
            return adContentData.D();
        }
        return null;
    }

    public boolean C() {
        return this.f16225g;
    }

    public boolean D() {
        return this.f16226h;
    }

    public boolean E() {
        return this.f16227i;
    }

    public VideoInfo F() {
        MetaData metaDataR;
        if (this.j == null && (metaDataR = r()) != null) {
            this.j = new VideoInfo(metaDataR.b());
        }
        return this.j;
    }

    public int G() {
        AdContentData adContentData = this.f16221b;
        if (adContentData != null) {
            return adContentData.w();
        }
        return 2;
    }

    public String H() {
        AdContentData adContentData = this.f16221b;
        if (adContentData != null) {
            return de.e(adContentData.d());
        }
        return null;
    }

    public String I() {
        AdContentData adContentData = this.f16221b;
        if (adContentData != null) {
            return adContentData.J();
        }
        return null;
    }

    public String J() {
        AdContentData adContentData = this.f16221b;
        return adContentData != null ? adContentData.Q() : "3";
    }

    public String K() {
        MetaData metaDataR;
        if (this.f16228k == null && (metaDataR = r()) != null) {
            this.f16228k = de.e(metaDataR.c());
        }
        return this.f16228k;
    }

    public String L() {
        MetaData metaDataR;
        if (this.f16229l == null && (metaDataR = r()) != null) {
            this.f16229l = de.e(metaDataR.d());
        }
        return this.f16229l;
    }

    public List<ImageInfo> M() {
        MetaData metaDataR;
        if (this.f16230m == null && (metaDataR = r()) != null) {
            this.f16230m = a(metaDataR.m());
        }
        return this.f16230m;
    }

    public long N() {
        MetaData metaDataR;
        if (this.f16231n < 0 && (metaDataR = r()) != null) {
            this.f16231n = metaDataR.w();
        }
        return this.f16231n;
    }

    public boolean O() {
        return this.f16232o;
    }

    public String P() {
        MetaData metaDataR;
        if (this.f16234q == null && (metaDataR = r()) != null) {
            this.f16234q = metaDataR.x();
        }
        return this.f16234q;
    }

    public String Q() {
        MetaData metaDataR;
        if (this.f16235r == null && (metaDataR = r()) != null) {
            this.f16235r = metaDataR.y();
        }
        return this.f16235r;
    }

    public int R() {
        AdContentData adContentData = this.f16221b;
        if (adContentData == null || adContentData.ap() == null) {
            return 0;
        }
        return this.f16221b.ap().intValue();
    }

    public void a(boolean z10) {
        this.f16233p = z10;
    }

    public boolean a() {
        return this.f16233p;
    }

    public void b(boolean z10) {
        AdContentData adContentData = this.f16221b;
        if (adContentData != null) {
            adContentData.a(z10);
        }
    }

    public boolean b() {
        AdContentData adContentData = this.f16221b;
        if (adContentData != null) {
            return adContentData.P();
        }
        return false;
    }

    public String c() {
        MetaData metaDataR;
        if (this.f16222d == null && (metaDataR = r()) != null) {
            this.f16222d = de.e(metaDataR.a());
        }
        return this.f16222d;
    }

    public void c(boolean z10) {
        this.f16225g = z10;
    }

    public String d() {
        AdContentData adContentData = this.f16221b;
        if (adContentData != null) {
            return adContentData.i();
        }
        return null;
    }

    public void d(boolean z10) {
        this.f16226h = z10;
    }

    public CtrlExt e() {
        AdContentData adContentData = this.f16221b;
        if (adContentData != null) {
            return adContentData.b();
        }
        return null;
    }

    public void e(boolean z10) {
        this.f16227i = z10;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof b)) {
            return false;
        }
        if (obj.hashCode() == hashCode()) {
            return true;
        }
        String strD = d();
        if (strD != null) {
            return TextUtils.equals(strD, ((b) obj).d());
        }
        return false;
    }

    public String f() {
        return this.f16236s;
    }

    public void f(boolean z10) {
        this.f16232o = z10;
    }

    public String g() {
        MetaData metaDataR = r();
        return metaDataR != null ? metaDataR.r() : "2";
    }

    public int h() {
        MetaData metaDataR = r();
        if (metaDataR != null) {
            return metaDataR.E();
        }
        return 2;
    }

    public int hashCode() {
        String strD = d();
        return (strD != null ? strD.hashCode() : -1) & super.hashCode();
    }

    public int i() {
        AdContentData adContentData = this.f16221b;
        if (adContentData != null) {
            return adContentData.y();
        }
        return 0;
    }

    public String j() {
        AdContentData adContentData = this.f16221b;
        return adContentData != null ? adContentData.j() : "";
    }

    public String k() {
        MetaData metaDataR;
        if (this.f16223e == null && (metaDataR = r()) != null) {
            this.f16223e = de.e(metaDataR.i());
        }
        return this.f16223e;
    }

    public List<AdSource> l() {
        MetaData metaDataR;
        if (this.f16237t == null && (metaDataR = r()) != null) {
            this.f16237t = metaDataR.I();
        }
        return this.f16237t;
    }

    public String m() {
        AdContentData adContentData;
        if (this.u == null && (adContentData = this.f16221b) != null) {
            this.u = adContentData.E();
        }
        return this.u;
    }

    public long n() {
        AdContentData adContentData = this.f16221b;
        if (adContentData != null) {
            return adContentData.n();
        }
        return 0L;
    }

    public long o() {
        AdContentData adContentData = this.f16221b;
        if (adContentData != null) {
            return adContentData.m();
        }
        return 0L;
    }

    public boolean p() {
        return o() < System.currentTimeMillis();
    }

    public String q() {
        MetaData metaDataR = r();
        return metaDataR != null ? metaDataR.l() : "";
    }

    public MetaData r() {
        AdContentData adContentData = this.f16221b;
        if (adContentData != null) {
            return adContentData.e();
        }
        return null;
    }

    public AdContentData s() {
        return this.f16221b;
    }

    public String t() {
        AdContentData adContentData = this.f16221b;
        if (adContentData != null) {
            return adContentData.h();
        }
        return null;
    }

    public int u() {
        AdContentData adContentData = this.f16221b;
        if (adContentData != null) {
            return adContentData.w();
        }
        return 0;
    }

    public long v() {
        MetaData metaDataR = r();
        if (metaDataR != null) {
            return metaDataR.g();
        }
        return 500L;
    }

    public int w() {
        MetaData metaDataR = r();
        if (metaDataR != null) {
            return metaDataR.h();
        }
        return 50;
    }

    public String x() {
        MetaData metaDataR = r();
        return metaDataR != null ? metaDataR.k() : "";
    }

    public String y() {
        MetaData metaDataR = r();
        return metaDataR != null ? metaDataR.j() : "";
    }

    public String z() {
        return this.f16220a;
    }
}
