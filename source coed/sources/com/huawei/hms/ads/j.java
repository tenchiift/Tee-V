package com.huawei.hms.ads;

import android.content.Context;
import android.location.Location;
import android.text.TextUtils;
import com.huawei.hms.ads.data.SearchInfo;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class j implements q {
    private static final String Code = "AdRequestMediator";
    private String B;
    private String C;
    private String D;
    private String F;
    private int I;
    private App L;
    private boolean S;
    private final HashSet<String> V = new HashSet<>();
    private Location Z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private RequestOptions.Builder f12854a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private List<Integer> f12855b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f12856c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private SearchInfo f12857d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f12858e;

    @Override // com.huawei.hms.ads.q
    public Location B() {
        return this.Z;
    }

    @Override // com.huawei.hms.ads.q
    public void B(Integer num) {
        if (num == null || num.intValue() == -1 || num.intValue() == 0 || num.intValue() == 1) {
            if (this.f12854a == null) {
                this.f12854a = new RequestOptions.Builder();
            }
            this.f12854a.setTagForUnderAgeOfPromise(num);
        } else {
            ex.V(Code, "Invalid value setTagForUnderAgeOfPromise: " + num);
        }
    }

    @Override // com.huawei.hms.ads.q
    public void B(String str) {
        if (TextUtils.isEmpty(str)) {
            ex.V(Code, "Invalid value passed to setAppLang");
            return;
        }
        if (this.f12854a == null) {
            this.f12854a = new RequestOptions.Builder();
        }
        this.f12854a.setAppLang(str);
    }

    @Override // com.huawei.hms.ads.q
    public RequestOptions C() {
        RequestOptions.Builder builder = this.f12854a;
        if (builder != null) {
            return builder.build();
        }
        return null;
    }

    @Override // com.huawei.hms.ads.q
    public void C(Integer num) {
        if (num != null && num.intValue() != 0 && 1 != num.intValue()) {
            ex.Z(Code, "Invalid value passed to setSupportFa: " + num);
        } else {
            if (this.f12854a == null) {
                this.f12854a = new RequestOptions.Builder();
            }
            if (num == null) {
                this.f12854a.setSupportFa(null);
            } else {
                this.f12854a.setSupportFa(Boolean.valueOf(num.intValue() == 1));
            }
        }
    }

    @Override // com.huawei.hms.ads.q
    public void C(String str) {
        if (TextUtils.isEmpty(str)) {
            ex.V(Code, "Invalid value passed to setAppCountry");
            return;
        }
        if (this.f12854a == null) {
            this.f12854a = new RequestOptions.Builder();
        }
        this.f12854a.setAppCountry(str);
    }

    @Override // com.huawei.hms.ads.q
    public String Code() {
        return this.B;
    }

    @Override // com.huawei.hms.ads.q
    public void Code(int i10) {
        this.I = i10;
    }

    @Override // com.huawei.hms.ads.q
    public void Code(Location location) {
        this.Z = location;
    }

    @Override // com.huawei.hms.ads.q
    public void Code(App app) {
        if (app == null) {
            ex.V(Code, "Invalid appInfo");
            return;
        }
        if (this.f12854a == null) {
            this.f12854a = new RequestOptions.Builder();
        }
        this.f12854a.setApp(app);
    }

    @Override // com.huawei.hms.ads.q
    public void Code(SearchInfo searchInfo) {
        if (this.f12854a == null) {
            this.f12854a = new RequestOptions.Builder();
        }
        this.f12854a.setSearchInfo(searchInfo);
    }

    @Override // com.huawei.hms.ads.q
    public void Code(Integer num) {
        if (num == null || num.intValue() == -1 || num.intValue() == 0 || num.intValue() == 1) {
            if (this.f12854a == null) {
                this.f12854a = new RequestOptions.Builder();
            }
            this.f12854a.setTagForChildProtection(num);
        } else {
            ex.V(Code, "Invalid value setTagForChildProtection: " + num);
        }
    }

    @Override // com.huawei.hms.ads.q
    public void Code(String str) {
        this.V.add(str);
    }

    @Override // com.huawei.hms.ads.q
    public void Code(List<Integer> list) {
        this.f12855b = list;
    }

    @Override // com.huawei.hms.ads.q
    public void Code(boolean z10) {
        this.S = z10;
    }

    @Override // com.huawei.hms.ads.q
    public boolean Code(Context context) {
        return false;
    }

    @Override // com.huawei.hms.ads.q
    public String D() {
        return this.D;
    }

    @Override // com.huawei.hms.ads.q
    public void D(String str) {
        if (this.f12854a == null) {
            this.f12854a = new RequestOptions.Builder();
        }
        this.f12854a.setSearchTerm(str);
    }

    @Override // com.huawei.hms.ads.q
    public String F() {
        return this.F;
    }

    @Override // com.huawei.hms.ads.q
    public void F(String str) {
        this.F = str;
    }

    @Override // com.huawei.hms.ads.q
    public int I() {
        return this.I;
    }

    @Override // com.huawei.hms.ads.q
    public void I(Integer num) {
        if (num == null || 1 == num.intValue() || num.intValue() == 0) {
            if (this.f12854a == null) {
                this.f12854a = new RequestOptions.Builder();
            }
            this.f12854a.setHwNonPersonalizedAd(num);
        } else {
            ex.Z(Code, "Invalid value passed to setHwNonPersonalizedAd: " + num);
        }
    }

    @Override // com.huawei.hms.ads.q
    public void I(String str) {
        this.B = str;
    }

    @Override // com.huawei.hms.ads.q
    public void I(boolean z10) {
        this.f12858e = z10;
    }

    @Override // com.huawei.hms.ads.q
    public List<Integer> L() {
        return this.f12855b;
    }

    @Override // com.huawei.hms.ads.q
    public void L(String str) {
        if (this.f12854a == null) {
            this.f12854a = new RequestOptions.Builder();
        }
        this.f12854a.setConsent(str);
    }

    @Override // com.huawei.hms.ads.q
    public void S(String str) {
        if (str == null || "".equals(str)) {
            return;
        }
        if (!"W".equals(str) && !"PI".equals(str) && !"J".equals(str) && !"A".equals(str)) {
            ex.V(Code, "Invalid value  setAdContentClassification: ".concat(str));
            return;
        }
        if (this.f12854a == null) {
            this.f12854a = new RequestOptions.Builder();
        }
        this.f12854a.setAdContentClassification(str);
    }

    @Override // com.huawei.hms.ads.q
    public boolean S() {
        return this.S;
    }

    @Override // com.huawei.hms.ads.q
    public String V() {
        return this.C;
    }

    @Override // com.huawei.hms.ads.q
    public void V(Integer num) {
        if (num == null || 1 == num.intValue() || num.intValue() == 0) {
            if (this.f12854a == null) {
                this.f12854a = new RequestOptions.Builder();
            }
            this.f12854a.setNonPersonalizedAd(num);
        } else {
            ex.Z(Code, "Invalid value passed to setNonPersonalizedAd: " + num);
        }
    }

    @Override // com.huawei.hms.ads.q
    public void V(String str) {
        this.D = str;
    }

    @Override // com.huawei.hms.ads.q
    public void V(boolean z10) {
        if (this.f12854a == null) {
            this.f12854a = new RequestOptions.Builder();
        }
        this.f12854a.setRequestLocation(Boolean.valueOf(z10));
    }

    @Override // com.huawei.hms.ads.q
    public Set<String> Z() {
        return this.V;
    }

    @Override // com.huawei.hms.ads.q
    public void Z(Integer num) {
        if (num == null || 1 == num.intValue() || num.intValue() == 0) {
            if (this.f12854a == null) {
                this.f12854a = new RequestOptions.Builder();
            }
            this.f12854a.setThirdNonPersonalizedAd(num);
        } else {
            ex.Z(Code, "Invalid value passed to setThirdNonPersonalizedAd: " + num);
        }
    }

    @Override // com.huawei.hms.ads.q
    public void Z(String str) {
        this.C = str;
    }

    @Override // com.huawei.hms.ads.q
    public String a() {
        return this.f12856c;
    }

    @Override // com.huawei.hms.ads.q
    public void a(String str) {
        this.f12856c = str;
    }

    @Override // com.huawei.hms.ads.q
    public boolean b() {
        return this.f12858e;
    }
}
