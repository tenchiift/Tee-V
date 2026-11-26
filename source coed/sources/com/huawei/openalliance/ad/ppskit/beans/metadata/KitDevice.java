package com.huawei.openalliance.ad.ppskit.beans.metadata;

import android.content.Context;
import android.os.Build;
import com.huawei.openalliance.ad.ppskit.aj;
import com.huawei.openalliance.ad.ppskit.beans.inner.CountryCodeBean;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.f;

/* JADX INFO: loaded from: classes3.dex */
public class KitDevice {
    private String agCountryCode;
    private String brand;
    private Integer emuiSdkInt;
    private String hmVer;
    private String language;
    private String os = "android";
    private String roLocale;
    private String roLocaleCountry;
    private String script;
    private Integer type;
    private String vendor;
    private String vendorCountry;
    private String verCodeOfAG;
    private String verCodeOfHms;
    private String verCodeOfHsf;
    private String version;

    public KitDevice(Context context) {
        aj ajVarA = s.a(context);
        this.version = Build.VERSION.RELEASE;
        this.language = f.a();
        this.script = f.b();
        this.emuiSdkInt = ajVarA.g();
        this.verCodeOfHsf = f.d(context);
        this.verCodeOfHms = f.e(context);
        this.verCodeOfAG = f.f(context);
        this.agCountryCode = f.g(context);
        this.roLocaleCountry = de.k(dh.a(CountryCodeBean.LOCALE_REGION_COUNTRYSYSTEMPROP));
        this.roLocale = de.k(dh.a(CountryCodeBean.LOCALE_COUNTRYSYSTEMPROP));
        this.vendorCountry = de.k(ajVarA.k());
        this.vendor = de.k(ajVarA.j());
        this.brand = dh.G(context);
        this.type = Integer.valueOf(ah.A(context));
        this.hmVer = ah.c(context);
    }
}
