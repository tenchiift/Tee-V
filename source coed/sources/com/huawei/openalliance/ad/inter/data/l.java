package com.huawei.openalliance.ad.inter.data;

import com.huawei.hms.ads.AdvertiserInfo;
import com.huawei.openalliance.ad.beans.metadata.MetaData;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class l extends c implements f {
    private int B;
    private int C;
    private String D;
    private int E;
    private MetaData F;
    private List<Integer> G;
    private boolean H;
    private String J;
    private String K;
    private String L;
    private String Q;
    private boolean R;
    private String S;
    private String T;
    private boolean W;

    /* JADX INFO: renamed from: aa, reason: collision with root package name */
    private boolean f13426aa;

    /* JADX INFO: renamed from: ab, reason: collision with root package name */
    private String f13427ab;

    /* JADX INFO: renamed from: ad, reason: collision with root package name */
    private String f13428ad;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f13429b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f13430c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String f13431d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private String f13432e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f13433f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f13434g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private String f13435h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f13436i;
    private boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private int f13437k;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private String f13438m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private String f13439n;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private String f13440r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private long f13441s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private int f13442t;
    private String u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private String f13443v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private u f13444w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private List<String> f13445x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private List<String> f13446y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private AppInfo f13447z;

    public l(AdContentData adContentData) {
        super(adContentData);
        this.f13436i = false;
        this.j = false;
        this.H = false;
        this.R = false;
        this.W = false;
        this.f13426aa = false;
    }

    @Override // com.huawei.openalliance.ad.inter.data.c
    public String A() {
        return this.K;
    }

    public void B(int i10) {
        this.f13442t = i10;
    }

    public void B(String str) {
        this.f13435h = str;
    }

    public void B(boolean z10) {
        this.H = z10;
    }

    public u C() {
        return this.f13444w;
    }

    public void C(int i10) {
        this.E = i10;
    }

    public void C(String str) {
        this.f13431d = str;
    }

    public void C(boolean z10) {
        this.R = z10;
    }

    public void Code(int i10) {
        this.f13429b = i10;
    }

    public void Code(MetaData metaData) {
        this.F = metaData;
    }

    public void Code(AdContentData adContentData) {
        this.Code = adContentData;
    }

    public void Code(AppInfo appInfo) {
        this.f13447z = appInfo;
    }

    public void Code(u uVar) {
        this.f13444w = uVar;
    }

    public void Code(boolean z10) {
        this.f13436i = z10;
    }

    @Override // com.huawei.openalliance.ad.inter.data.c, com.huawei.openalliance.ad.inter.data.d
    public String D() {
        return this.D;
    }

    public void D(String str) {
        this.f13438m = str;
    }

    public void F(int i10) {
        this.C = i10;
    }

    public void F(boolean z10) {
        this.f13426aa = z10;
    }

    public void I(int i10) {
        this.f13434g = i10;
    }

    @Override // com.huawei.openalliance.ad.inter.data.c
    public void I(String str) {
        this.V = str;
    }

    public void I(List<String> list) {
        this.f13446y = list;
    }

    public boolean I() {
        return this.f13436i;
    }

    @Override // com.huawei.openalliance.ad.inter.data.c, com.huawei.openalliance.ad.inter.data.d
    public String L() {
        return this.S;
    }

    public void L(String str) {
        this.f13439n = str;
    }

    @Override // com.huawei.openalliance.ad.inter.data.c
    public String O() {
        return this.V;
    }

    public void S(int i10) {
        this.B = i10;
    }

    public void S(String str) {
        this.f13432e = str;
    }

    public void V(int i10) {
        this.f13433f = i10;
    }

    public void V(long j) {
        this.f13441s = j;
    }

    public void V(List<String> list) {
        this.f13445x = list;
    }

    public void V(boolean z10) {
        this.j = z10;
    }

    public void Z(int i10) {
        this.f13437k = i10;
    }

    public void Z(String str) {
        this.f13430c = str;
    }

    public void Z(List<Integer> list) {
        this.G = list;
    }

    public void a(String str) {
        this.f13440r = str;
    }

    public boolean aB() {
        return this.f13426aa;
    }

    public AdContentData aD() {
        return this.Code;
    }

    public List<AdvertiserInfo> aG() {
        AdContentData adContentData = this.Code;
        if (adContentData == null) {
            return null;
        }
        return adContentData.aK();
    }

    public String ab() {
        return this.f13435h;
    }

    public String al() {
        return this.u;
    }

    public String am() {
        return this.f13443v;
    }

    public boolean aq() {
        return this.H;
    }

    public boolean av() {
        return this.R;
    }

    @Override // com.huawei.openalliance.ad.inter.data.c, com.huawei.openalliance.ad.inter.data.d
    public int b() {
        return this.C;
    }

    public void b(String str) {
        this.u = str;
    }

    public void c(String str) {
        this.f13443v = str;
    }

    @Override // com.huawei.openalliance.ad.inter.data.c, com.huawei.openalliance.ad.inter.data.d
    public String d() {
        return this.L;
    }

    public void e(String str) {
        this.J = str;
    }

    public void f(String str) {
        this.K = str;
    }

    @Override // com.huawei.openalliance.ad.inter.data.c
    public MetaData h_() {
        return this.F;
    }

    public void i(String str) {
        this.Q = str;
    }

    public void j(String str) {
        this.T = str;
    }

    public void m(String str) {
        this.f13427ab = str;
    }

    @Override // com.huawei.openalliance.ad.inter.data.c, com.huawei.openalliance.ad.inter.data.d
    public String n() {
        return this.Q;
    }

    public void n(String str) {
        this.S = str;
    }

    public void o(String str) {
        this.D = str;
    }

    @Override // com.huawei.openalliance.ad.inter.data.c
    public String p() {
        return this.f13427ab;
    }

    public void p(String str) {
        this.L = str;
    }

    public void q(String str) {
        this.f13428ad = str;
    }

    @Override // com.huawei.openalliance.ad.inter.data.c, com.huawei.openalliance.ad.inter.data.d
    public long s() {
        return this.f13441s;
    }

    @Override // com.huawei.openalliance.ad.inter.data.c, com.huawei.openalliance.ad.inter.data.d
    public int t() {
        return this.f13442t;
    }

    @Override // com.huawei.openalliance.ad.inter.data.c, com.huawei.openalliance.ad.inter.data.d
    public AppInfo w() {
        return this.f13447z;
    }
}
