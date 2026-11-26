package com.huawei.openalliance.ad.ppskit.beans.parameter;

import android.os.Bundle;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.annotations.d;
import com.huawei.openalliance.ad.ppskit.annotations.f;
import com.huawei.openalliance.ad.ppskit.beans.metadata.App;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImpEXs;
import com.huawei.openalliance.ad.ppskit.beans.metadata.SearchInfo;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class RequestOptions {
    public static final String AD_CONTENT_CLASSIFICATION_A = "A";
    public static final String AD_CONTENT_CLASSIFICATION_J = "J";
    public static final String AD_CONTENT_CLASSIFICATION_PI = "PI";
    public static final String AD_CONTENT_CLASSIFICATION_UNSPECIFIED = "";
    public static final String AD_CONTENT_CLASSIFICATION_W = "W";
    private static final String TAG = "RequestOptions";
    public static final int TAG_FOR_CHILD_PROTECTION_FALSE = 0;
    public static final int TAG_FOR_CHILD_PROTECTION_TRUE = 1;
    public static final int TAG_FOR_CHILD_PROTECTION_UNSPECIFIED = -1;
    public static final int TAG_FOR_UNDER_AGE_OF_PROMISE_FALSE = 0;
    public static final int TAG_FOR_UNDER_AGE_OF_PROMISE_TRUE = 1;
    public static final int TAG_FOR_UNDER_AGE_OF_PROMISE_UNSPECIFIED = -1;

    @d(a = "gACString")
    private String acString;
    private String adContentClassification;
    private App app;
    private String appCountry;
    private String appLang;
    private String consent;

    @f
    private Map<String, Bundle> extras;
    private String hwACString;
    private Integer hwNonPersonalizedAd;
    private Map<String, ImpEXs> impEXs;
    private Integer nonPersonalizedAd;
    private Boolean requestLocation;
    private SearchInfo searchInfo;
    private String searchTerm;
    private Boolean supportFa;
    private Integer tagForChildProtection;
    private Integer tagForUnderAgeOfPromise;
    private Integer thirdNonPersonalizedAd;

    public static class Builder {
        private String acString;
        private String adContentClassification;
        private App app;
        private String appCountry;
        private String appLang;
        private String consent;
        private Map<String, Bundle> extras;
        private String hwACString;
        private SearchInfo searchInfo;
        private String searchTerm;
        private Boolean supportFa;
        private Integer tagForChildProtection;
        private Integer tagForUnderAgeOfPromise;
        private Integer nonPersonalizedAd = null;
        private Integer hwNonPersonalizedAd = null;
        private Integer thirdNonPersonalizedAd = null;

        public Builder a(App app) {
            if (app == null) {
                lw.b(RequestOptions.TAG, "Invalid appInfo");
                return this;
            }
            this.app = app;
            return this;
        }

        public Builder a(SearchInfo searchInfo) {
            if (searchInfo == null) {
                lw.b(RequestOptions.TAG, "Invalid searchInfo");
                return this;
            }
            this.searchInfo = searchInfo;
            return this;
        }

        public Builder a(Boolean bool) {
            this.supportFa = bool;
            return this;
        }

        public Builder a(Integer num) {
            if (num == null || num.intValue() == -1 || num.intValue() == 0 || num.intValue() == 1) {
                this.tagForChildProtection = num;
                return this;
            }
            lw.a(RequestOptions.TAG, "Invalid value for setTagForChildProtection: %s", num);
            return this;
        }

        public Builder a(String str) {
            if (str == null || "".equals(str)) {
                this.adContentClassification = null;
                return this;
            }
            if ("W".equals(str) || "PI".equals(str) || "J".equals(str) || "A".equals(str)) {
                this.adContentClassification = str;
                return this;
            }
            lw.a(RequestOptions.TAG, "Invalid value for setAdContentClassification: %s", str);
            return this;
        }

        public Builder a(Map<String, Bundle> map) {
            this.extras = map;
            return this;
        }

        public RequestOptions a() {
            return new RequestOptions(this);
        }

        public Builder b(Integer num) {
            if (num == null || num.intValue() == -1 || num.intValue() == 0 || num.intValue() == 1) {
                this.tagForUnderAgeOfPromise = num;
                return this;
            }
            lw.a(RequestOptions.TAG, "Invalid value for setTagForUnderAgeOfPromise: %s", num);
            return this;
        }

        public Builder b(String str) {
            if (TextUtils.isEmpty(str)) {
                lw.d(RequestOptions.TAG, "Invalid value passed to setAppLang");
                return this;
            }
            this.appLang = str;
            return this;
        }

        public Builder c(Integer num) {
            if (num == null || 1 == num.intValue() || num.intValue() == 0) {
                this.nonPersonalizedAd = num;
                return this;
            }
            lw.d(RequestOptions.TAG, "Invalid value passed to setNonPersonalizedAd: " + num);
            return this;
        }

        public Builder c(String str) {
            if (TextUtils.isEmpty(str)) {
                lw.d(RequestOptions.TAG, "Invalid value passed to setAppCountry");
                return this;
            }
            this.appCountry = str;
            return this;
        }

        public Builder d(Integer num) {
            if (num == null || 1 == num.intValue() || num.intValue() == 0) {
                this.hwNonPersonalizedAd = num;
                return this;
            }
            lw.d(RequestOptions.TAG, "Invalid value passed to setHwNonPersonalizedAd: " + num);
            return this;
        }

        public Builder d(String str) {
            if (TextUtils.isEmpty(str)) {
                lw.d(RequestOptions.TAG, "Invalid value passed to searchTerm");
                return this;
            }
            this.searchTerm = str;
            return this;
        }

        public Builder e(Integer num) {
            if (num == null || 1 == num.intValue() || num.intValue() == 0) {
                this.thirdNonPersonalizedAd = num;
                return this;
            }
            lw.d(RequestOptions.TAG, "Invalid value passed to setThirdNonPersonalizedAd: " + num);
            return this;
        }

        public Builder e(String str) {
            this.consent = str;
            return this;
        }

        public Builder f(String str) {
            this.acString = str;
            return this;
        }

        public Builder g(String str) {
            this.hwACString = str;
            return this;
        }
    }

    public RequestOptions() {
        this.nonPersonalizedAd = null;
        this.hwNonPersonalizedAd = null;
        this.thirdNonPersonalizedAd = null;
    }

    private RequestOptions(Builder builder) {
        this.nonPersonalizedAd = null;
        this.hwNonPersonalizedAd = null;
        this.thirdNonPersonalizedAd = null;
        this.tagForChildProtection = builder.tagForChildProtection;
        this.tagForUnderAgeOfPromise = builder.tagForUnderAgeOfPromise;
        this.adContentClassification = builder.adContentClassification;
        this.nonPersonalizedAd = builder.nonPersonalizedAd;
        this.hwNonPersonalizedAd = builder.hwNonPersonalizedAd;
        this.thirdNonPersonalizedAd = builder.thirdNonPersonalizedAd;
        this.appLang = builder.appLang;
        this.appCountry = builder.appCountry;
        this.searchTerm = builder.searchTerm;
        this.extras = builder.extras;
        this.consent = builder.consent;
        this.app = builder.app;
        this.searchInfo = builder.searchInfo;
        this.acString = builder.acString;
        this.hwACString = builder.hwACString;
        this.supportFa = builder.supportFa;
    }

    public String a() {
        return this.acString;
    }

    public void a(Boolean bool) {
        this.requestLocation = bool;
    }

    public String b() {
        return this.hwACString;
    }

    public Integer c() {
        return this.tagForChildProtection;
    }

    public Integer d() {
        return this.tagForUnderAgeOfPromise;
    }

    public Integer e() {
        return this.nonPersonalizedAd;
    }

    public Integer f() {
        return this.hwNonPersonalizedAd;
    }

    public Integer g() {
        return this.thirdNonPersonalizedAd;
    }

    public String h() {
        return this.appLang;
    }

    public String i() {
        return this.appCountry;
    }

    public String j() {
        String str = this.adContentClassification;
        return str == null ? "" : str;
    }

    public String k() {
        return this.searchTerm;
    }

    public Map<String, Bundle> l() {
        return this.extras;
    }

    public Map<String, ImpEXs> m() {
        return this.impEXs;
    }

    public String n() {
        return this.consent;
    }

    public App o() {
        return this.app;
    }

    public Boolean p() {
        return this.requestLocation;
    }

    public SearchInfo q() {
        return this.searchInfo;
    }

    public Boolean r() {
        return this.supportFa;
    }

    public Builder s() {
        return new Builder().a(this.tagForChildProtection).b(this.tagForUnderAgeOfPromise).a(this.adContentClassification).b(this.appLang).c(this.appCountry).c(this.nonPersonalizedAd).d(this.hwNonPersonalizedAd).e(this.thirdNonPersonalizedAd).d(this.searchTerm).a(this.extras).e(this.consent).f(this.acString).g(this.hwACString).a(this.app).a(this.searchInfo).a(this.supportFa);
    }

    public String t() {
        return this.adContentClassification;
    }
}
