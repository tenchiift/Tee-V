package com.huawei.openalliance.ad.ppskit.inter.data;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ApkInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.UUID;

/* JADX INFO: loaded from: classes3.dex */
public class a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f16204c = -1;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected final String f16205a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected AdContentData f16206b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String f16207d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private String f16208e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private AppInfo f16209f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f16210g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f16211h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private String f16212i;
    private String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private List<ImageInfo> f16213k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private long f16214l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private boolean f16215m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private String f16216n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private String f16217o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private String f16218p;

    public a(AdContentData adContentData, String str) {
        String string = UUID.randomUUID().toString();
        this.f16205a = string;
        this.f16210g = false;
        this.f16211h = false;
        this.f16214l = -1L;
        this.f16215m = false;
        this.f16206b = adContentData;
        this.f16218p = str;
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

    public String A() {
        AdContentData adContentData = this.f16206b;
        if (adContentData != null) {
            return de.e(adContentData.d());
        }
        return null;
    }

    public String B() {
        AdContentData adContentData = this.f16206b;
        if (adContentData != null) {
            return adContentData.J();
        }
        return null;
    }

    public String C() {
        AdContentData adContentData = this.f16206b;
        return adContentData != null ? adContentData.Q() : "3";
    }

    public String D() {
        MetaData metaDataM;
        if (this.f16212i == null && (metaDataM = m()) != null) {
            this.f16212i = de.e(metaDataM.c());
        }
        return this.f16212i;
    }

    public String E() {
        MetaData metaDataM;
        if (this.j == null && (metaDataM = m()) != null) {
            this.j = de.e(metaDataM.d());
        }
        return this.j;
    }

    public List<ImageInfo> F() {
        MetaData metaDataM;
        if (this.f16213k == null && (metaDataM = m()) != null) {
            this.f16213k = a(metaDataM.m());
        }
        return this.f16213k;
    }

    public long G() {
        MetaData metaDataM;
        if (this.f16214l < 0 && (metaDataM = m()) != null) {
            this.f16214l = metaDataM.w();
        }
        return this.f16214l;
    }

    public boolean H() {
        return this.f16215m;
    }

    public String I() {
        MetaData metaDataM;
        if (this.f16216n == null && (metaDataM = m()) != null) {
            this.f16216n = metaDataM.x();
        }
        return this.f16216n;
    }

    public String J() {
        MetaData metaDataM;
        if (this.f16217o == null && (metaDataM = m()) != null) {
            this.f16217o = metaDataM.y();
        }
        return this.f16217o;
    }

    public void a(boolean z10) {
        AdContentData adContentData = this.f16206b;
        if (adContentData != null) {
            adContentData.a(z10);
        }
    }

    public boolean a() {
        AdContentData adContentData = this.f16206b;
        if (adContentData != null) {
            return adContentData.P();
        }
        return false;
    }

    public String b() {
        MetaData metaDataM;
        if (this.f16207d == null && (metaDataM = m()) != null) {
            this.f16207d = de.e(metaDataM.a());
        }
        return this.f16207d;
    }

    public void b(boolean z10) {
        this.f16210g = z10;
    }

    public String c() {
        AdContentData adContentData = this.f16206b;
        if (adContentData != null) {
            return adContentData.i();
        }
        return null;
    }

    public void c(boolean z10) {
        this.f16211h = z10;
    }

    public String d() {
        return this.f16218p;
    }

    public void d(boolean z10) {
        this.f16215m = z10;
    }

    public String e() {
        MetaData metaDataM = m();
        return metaDataM != null ? metaDataM.r() : "2";
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof a)) {
            return false;
        }
        if (obj.hashCode() == hashCode()) {
            return true;
        }
        String strC = c();
        if (strC != null) {
            return TextUtils.equals(strC, ((a) obj).c());
        }
        return false;
    }

    public int f() {
        AdContentData adContentData = this.f16206b;
        if (adContentData != null) {
            return adContentData.y();
        }
        return 0;
    }

    public String g() {
        AdContentData adContentData = this.f16206b;
        return adContentData != null ? adContentData.j() : "";
    }

    public String h() {
        MetaData metaDataM;
        if (this.f16208e == null && (metaDataM = m()) != null) {
            this.f16208e = de.e(metaDataM.i());
        }
        return this.f16208e;
    }

    public int hashCode() {
        String strC = c();
        return (strC != null ? strC.hashCode() : -1) & super.hashCode();
    }

    public long i() {
        AdContentData adContentData = this.f16206b;
        if (adContentData != null) {
            return adContentData.n();
        }
        return 0L;
    }

    public long j() {
        AdContentData adContentData = this.f16206b;
        if (adContentData != null) {
            return adContentData.m();
        }
        return 0L;
    }

    public boolean k() {
        return j() < System.currentTimeMillis();
    }

    public String l() {
        MetaData metaDataM = m();
        return metaDataM != null ? metaDataM.l() : "";
    }

    public MetaData m() {
        AdContentData adContentData = this.f16206b;
        if (adContentData != null) {
            return adContentData.e();
        }
        return null;
    }

    public AdContentData n() {
        return this.f16206b;
    }

    public String o() {
        AdContentData adContentData = this.f16206b;
        if (adContentData != null) {
            return adContentData.h();
        }
        return null;
    }

    public int p() {
        AdContentData adContentData = this.f16206b;
        if (adContentData != null) {
            return adContentData.w();
        }
        return 0;
    }

    public long q() {
        MetaData metaDataM = m();
        if (metaDataM != null) {
            return metaDataM.g();
        }
        return 500L;
    }

    public int r() {
        MetaData metaDataM = m();
        if (metaDataM != null) {
            return metaDataM.h();
        }
        return 50;
    }

    public String s() {
        MetaData metaDataM = m();
        return metaDataM != null ? metaDataM.k() : "";
    }

    public String t() {
        MetaData metaDataM = m();
        return metaDataM != null ? metaDataM.j() : "";
    }

    public String u() {
        return this.f16205a;
    }

    public AppInfo v() {
        MetaData metaDataM;
        ApkInfo apkInfoP;
        if (this.f16209f == null && (metaDataM = m()) != null && (apkInfoP = metaDataM.p()) != null) {
            AppInfo appInfo = new AppInfo(apkInfoP);
            appInfo.k(l());
            appInfo.s(u());
            appInfo.j(metaDataM.B());
            this.f16209f = appInfo;
        }
        return this.f16209f;
    }

    public List<Integer> w() {
        AdContentData adContentData = this.f16206b;
        if (adContentData != null) {
            return adContentData.D();
        }
        return null;
    }

    public boolean x() {
        return this.f16210g;
    }

    public boolean y() {
        return this.f16211h;
    }

    public int z() {
        AdContentData adContentData = this.f16206b;
        if (adContentData != null) {
            return adContentData.w();
        }
        return 2;
    }
}
