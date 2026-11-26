package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ApkInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.ImageInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.VideoInfo;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.UUID;

/* JADX INFO: loaded from: classes3.dex */
public class ll implements lm {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f16695c = "LinkedNativeAd";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static ArrayList<Integer> f16696d = new ArrayList<Integer>() { // from class: com.huawei.openalliance.ad.ppskit.ll.1
        {
            add(3);
            add(1);
        }
    };

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static ArrayList<Integer> f16697e = new ArrayList<Integer>() { // from class: com.huawei.openalliance.ad.ppskit.ll.2
        {
            add(12);
        }
    };

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f16698f = -1;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected AdContentData f16699a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected ContentRecord f16700b;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final String f16701g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final String f16702h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private lr f16703i;
    private String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private String f16704k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private AppInfo f16705l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private boolean f16706m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private boolean f16707n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private boolean f16708o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private VideoInfo f16709p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private String f16710q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private String f16711r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private List<ImageInfo> f16712s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private long f16713t;
    private boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private String f16714v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private String f16715w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private boolean f16716x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private int f16717y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private String f16718z;

    public ll(Context context, ContentRecord contentRecord, lr lrVar) {
        String string = UUID.randomUUID().toString();
        this.f16701g = string;
        this.f16706m = false;
        this.f16707n = false;
        this.f16708o = false;
        this.f16713t = -1L;
        this.u = false;
        this.f16716x = false;
        this.f16717y = -1;
        this.f16700b = contentRecord;
        this.f16703i = lrVar;
        AdContentData adContentDataA = AdContentData.a(context, contentRecord);
        this.f16699a = adContentDataA;
        if (adContentDataA != null) {
            this.f16717y = adContentDataA.c();
            this.f16699a.t(string);
        }
        this.f16702h = null;
    }

    public ll(AdContentData adContentData) {
        String string = UUID.randomUUID().toString();
        this.f16701g = string;
        this.f16706m = false;
        this.f16707n = false;
        this.f16708o = false;
        this.f16713t = -1L;
        this.u = false;
        this.f16716x = false;
        this.f16717y = -1;
        this.f16699a = adContentData;
        if (adContentData != null) {
            adContentData.t(string);
        }
        this.f16702h = null;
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
        MetaData metaDataN;
        ApkInfo apkInfoP;
        if (this.f16705l == null && (metaDataN = n()) != null && (apkInfoP = metaDataN.p()) != null) {
            AppInfo appInfo = new AppInfo(apkInfoP);
            appInfo.k(m());
            appInfo.s(z());
            appInfo.j(metaDataN.B());
            this.f16705l = appInfo;
        }
        return this.f16705l;
    }

    public List<Integer> B() {
        AdContentData adContentData = this.f16699a;
        if (adContentData != null) {
            return adContentData.D();
        }
        return null;
    }

    public boolean C() {
        return this.f16706m;
    }

    public boolean D() {
        return this.f16707n;
    }

    public boolean E() {
        return this.f16708o;
    }

    @Override // com.huawei.openalliance.ad.ppskit.lm
    public VideoInfo F() {
        MetaData metaDataN;
        if (this.f16709p == null && (metaDataN = n()) != null && metaDataN.b() != null) {
            VideoInfo videoInfo = new VideoInfo(metaDataN.b());
            this.f16709p = videoInfo;
            videoInfo.e("y");
            lr lrVar = this.f16703i;
            if (lrVar != null) {
                int iA = lrVar.a();
                lw.b(f16695c, "obtain progress from native view " + iA);
                this.f16709p.e(this.f16703i.c());
                this.f16709p.e(iA);
            }
            this.f16709p.b("y");
        }
        ContentRecord contentRecord = this.f16700b;
        if (contentRecord != null) {
            this.f16718z = contentRecord.v();
        }
        return this.f16709p;
    }

    public String G() {
        AdContentData adContentData = this.f16699a;
        if (adContentData != null) {
            return de.e(adContentData.d());
        }
        return null;
    }

    public String H() {
        AdContentData adContentData = this.f16699a;
        if (adContentData != null) {
            return adContentData.J();
        }
        return null;
    }

    public String I() {
        AdContentData adContentData = this.f16699a;
        return adContentData != null ? adContentData.Q() : "3";
    }

    public String J() {
        MetaData metaDataN;
        if (this.f16710q == null && (metaDataN = n()) != null) {
            this.f16710q = de.e(metaDataN.c());
        }
        return this.f16710q;
    }

    public String K() {
        MetaData metaDataN;
        if (this.f16711r == null && (metaDataN = n()) != null) {
            this.f16711r = de.e(metaDataN.d());
        }
        return this.f16711r;
    }

    public List<ImageInfo> L() {
        MetaData metaDataN;
        if (this.f16712s == null && (metaDataN = n()) != null) {
            this.f16712s = a(metaDataN.m());
        }
        return this.f16712s;
    }

    public long M() {
        MetaData metaDataN;
        if (this.f16713t < 0 && (metaDataN = n()) != null) {
            this.f16713t = metaDataN.w();
        }
        return this.f16713t;
    }

    public boolean N() {
        return this.u;
    }

    public String O() {
        MetaData metaDataN;
        if (this.f16714v == null && (metaDataN = n()) != null) {
            this.f16714v = metaDataN.x();
        }
        return this.f16714v;
    }

    public String P() {
        MetaData metaDataN;
        if (this.f16715w == null && (metaDataN = n()) != null) {
            this.f16715w = metaDataN.y();
        }
        return this.f16715w;
    }

    public boolean Q() {
        return this.f16716x;
    }

    @Override // com.huawei.openalliance.ad.ppskit.lm
    public int R() {
        return this.f16717y;
    }

    @Override // com.huawei.openalliance.ad.ppskit.lm
    public String S() {
        return this.f16718z;
    }

    @Override // com.huawei.openalliance.ad.ppskit.lm
    public boolean T() {
        VideoInfo videoInfoF;
        if (s() != 10) {
            return false;
        }
        int iR = R();
        if (!f16696d.contains(Integer.valueOf(iR)) || (videoInfoF = F()) == null) {
            return false;
        }
        Float videoRatio = videoInfoF.getVideoRatio();
        if (videoRatio != null && videoRatio.floatValue() < 1.0f) {
            return false;
        }
        if (iR == 1 || iR == 18) {
            return f16697e.contains(Integer.valueOf(r()));
        }
        return true;
    }

    public ContentRecord a() {
        return this.f16700b;
    }

    public void a(boolean z10) {
        AdContentData adContentData = this.f16699a;
        if (adContentData != null) {
            adContentData.a(z10);
        }
    }

    public String b() {
        MetaData metaDataN = n();
        return metaDataN != null ? metaDataN.j() : "";
    }

    public void b(boolean z10) {
        this.f16706m = z10;
    }

    public void c(boolean z10) {
        this.f16707n = z10;
    }

    public boolean c() {
        AdContentData adContentData = this.f16699a;
        if (adContentData != null) {
            return adContentData.P();
        }
        return false;
    }

    public String d() {
        MetaData metaDataN;
        if (this.j == null && (metaDataN = n()) != null) {
            this.j = de.e(metaDataN.a());
        }
        return this.j;
    }

    public void d(boolean z10) {
        this.f16708o = z10;
    }

    public String e() {
        AdContentData adContentData = this.f16699a;
        if (adContentData != null) {
            return adContentData.i();
        }
        return null;
    }

    public void e(boolean z10) {
        this.u = z10;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof ll)) {
            return false;
        }
        if (obj.hashCode() == hashCode()) {
            return true;
        }
        String strE = e();
        if (strE != null) {
            return TextUtils.equals(strE, ((ll) obj).e());
        }
        return false;
    }

    public String f() {
        return this.f16702h;
    }

    public void f(boolean z10) {
        this.f16716x = z10;
    }

    public String g() {
        MetaData metaDataN = n();
        return metaDataN != null ? metaDataN.r() : "2";
    }

    public String h() {
        AdContentData adContentData = this.f16699a;
        return adContentData != null ? adContentData.j() : "";
    }

    public int hashCode() {
        String strE = e();
        return (strE != null ? strE.hashCode() : -1) & super.hashCode();
    }

    public String i() {
        MetaData metaDataN;
        if (this.f16704k == null && (metaDataN = n()) != null) {
            this.f16704k = de.e(metaDataN.i());
        }
        return this.f16704k;
    }

    public long j() {
        AdContentData adContentData = this.f16699a;
        if (adContentData != null) {
            return adContentData.n();
        }
        return 0L;
    }

    public long k() {
        AdContentData adContentData = this.f16699a;
        if (adContentData != null) {
            return adContentData.m();
        }
        return 0L;
    }

    public boolean l() {
        return k() < System.currentTimeMillis();
    }

    public String m() {
        MetaData metaDataN = n();
        return metaDataN != null ? metaDataN.l() : "";
    }

    public MetaData n() {
        AdContentData adContentData = this.f16699a;
        if (adContentData != null) {
            return adContentData.e();
        }
        return null;
    }

    public AdContentData o() {
        return this.f16699a;
    }

    public String p() {
        AdContentData adContentData = this.f16699a;
        if (adContentData != null) {
            return adContentData.h();
        }
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.lm
    public int q() {
        AdContentData adContentData = this.f16699a;
        if (adContentData != null) {
            return adContentData.w();
        }
        return 0;
    }

    @Override // com.huawei.openalliance.ad.ppskit.lm
    public int r() {
        AdContentData adContentData = this.f16699a;
        if (adContentData != null) {
            return adContentData.y();
        }
        return 0;
    }

    @Override // com.huawei.openalliance.ad.ppskit.lm
    public int s() {
        lr lrVar = this.f16703i;
        if (lrVar != null) {
            return lrVar.d();
        }
        return 0;
    }

    @Override // com.huawei.openalliance.ad.ppskit.lm
    public String t() {
        lr lrVar = this.f16703i;
        return lrVar != null ? lrVar.e() : String.valueOf(com.huawei.openalliance.ad.ppskit.utils.ay.d());
    }

    @Override // com.huawei.openalliance.ad.ppskit.lm
    public String u() {
        lr lrVar = this.f16703i;
        return lrVar != null ? lrVar.f() : "";
    }

    public long v() {
        MetaData metaDataN = n();
        if (metaDataN != null) {
            return metaDataN.g();
        }
        return 500L;
    }

    public int w() {
        MetaData metaDataN = n();
        if (metaDataN != null) {
            return metaDataN.h();
        }
        return 50;
    }

    public String x() {
        MetaData metaDataN = n();
        return metaDataN != null ? metaDataN.k() : "";
    }

    public String y() {
        MetaData metaDataN = n();
        return metaDataN != null ? metaDataN.j() : "";
    }

    public String z() {
        return this.f16701g;
    }
}
