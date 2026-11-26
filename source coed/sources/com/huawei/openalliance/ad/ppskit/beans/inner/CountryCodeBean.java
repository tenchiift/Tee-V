package com.huawei.openalliance.ad.ppskit.beans.inner;

import android.content.Context;
import android.os.Build;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.em;
import com.huawei.openalliance.ad.ppskit.jo;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.ad;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ar;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class CountryCodeBean {
    public static final String COUNTRYCODE_CN = "CN";
    public static final String COUNTRYCODE_OVERSEAS = "OVERSEAS";
    private static final int COUNTRYCODE_SIZE = 2;
    public static final String LOCALE_COUNTRYSYSTEMPROP = "ro.product.locale";
    private static final String LOCALE_INFO = "LOCALE_INFO";
    public static final String LOCALE_REGION_COUNTRYSYSTEMPROP = "ro.product.locale.region";
    public static final String OVERSEA = "OVERSEA";
    private static final String SIM_COUNTRY = "SIM_COUNTRY";
    private static final String SPECIAL_COUNTRYCODE_CN = "cn";
    private static final String SPECIAL_COUNTRYCODE_EU = "eu";
    private static final String SPECIAL_COUNTRYCODE_LA = "la";
    private static final String TAG = "CountryCodeBean";
    public static final String UNKNOWN = "UNKNOWN";
    public static final String VENDORCOUNTRY_SYSTEMPROP = "ro.hw.country";
    public static final String VENDORCOUNTRY_SYSTEMPROP_HN = "msc.sys.country";
    private static final String VENDOR_COUNTRY = "VENDOR_COUNTRY";
    public static final String VENDOR_SYSTEMPROP = "ro.hw.vendor";
    public static final String VENDOR_SYSTEMPROP_HN = "msc.sys.vendor";
    private static boolean isGrsAvailable = ar.b();
    protected volatile String countryCode;

    public CountryCodeBean(Context context) {
        this(context, false);
    }

    public CountryCodeBean(Context context, boolean z10) {
        this.countryCode = "UNKNOWN";
        if (context == null) {
            return;
        }
        a(context.getApplicationContext(), z10);
    }

    private void a(Context context) {
        try {
            this.countryCode = dh.a(s.e(context) ? "msc.sys.country" : "ro.hw.country");
            if (this.countryCode == null) {
                this.countryCode = "UNKNOWN";
            }
            if (!SPECIAL_COUNTRYCODE_EU.equalsIgnoreCase(this.countryCode) && !SPECIAL_COUNTRYCODE_LA.equalsIgnoreCase(this.countryCode) && ad.a(this.countryCode)) {
                c();
                return;
            }
            this.countryCode = "UNKNOWN";
        } catch (Throwable unused) {
            lw.c(TAG, "get getVendorCountryCode error");
        }
    }

    private void b(Context context) {
        c(context, false);
    }

    private boolean b() {
        return !"UNKNOWN".equals(this.countryCode);
    }

    private void c() {
        if (this.countryCode == null || this.countryCode.length() != 2) {
            this.countryCode = "UNKNOWN";
        }
    }

    private void c(Context context) {
        try {
            if (Build.VERSION.SDK_INT >= 28) {
                d();
            } else {
                d(context);
            }
        } catch (Throwable unused) {
            lw.c(TAG, "get getLocaleCountryCode error");
        }
    }

    private void c(Context context, boolean z10) {
        StringBuilder sb2;
        try {
            TelephonyManager telephonyManager = (TelephonyManager) context.getApplicationContext().getSystemService(em.f14837a);
            if (telephonyManager != null) {
                if (!z10 || telephonyManager.getPhoneType() == 2) {
                    this.countryCode = telephonyManager.getSimCountryIso();
                    sb2 = new StringBuilder("countryCode by SimCountryIso is: ");
                    sb2.append(this.countryCode);
                } else {
                    this.countryCode = telephonyManager.getNetworkCountryIso();
                    sb2 = new StringBuilder("countryCode by NetworkCountryIso is: ");
                    sb2.append(this.countryCode);
                }
                lw.b(TAG, sb2.toString());
            }
            c();
        } catch (Throwable unused) {
            lw.c(TAG, "get getSimCountryCode error");
        }
    }

    private void d() {
        this.countryCode = dh.b();
        if (TextUtils.isEmpty(this.countryCode)) {
            this.countryCode = "UNKNOWN";
        }
    }

    private void d(Context context) {
        int iLastIndexOf;
        try {
            this.countryCode = dh.a(LOCALE_REGION_COUNTRYSYSTEMPROP);
            lw.b(TAG, "countryCode by ro.product.locale.region is:" + this.countryCode);
            if (TextUtils.isEmpty(this.countryCode) || "UNKNOWN".equals(this.countryCode)) {
                String strA = dh.a(LOCALE_COUNTRYSYSTEMPROP);
                if (!TextUtils.isEmpty(strA) && (iLastIndexOf = strA.lastIndexOf(aw.ky)) != -1) {
                    this.countryCode = strA.substring(iLastIndexOf + 1);
                    lw.b(TAG, "countryCode by ro.product.locale is:" + this.countryCode);
                }
            }
            if (SPECIAL_COUNTRYCODE_CN.equalsIgnoreCase(this.countryCode)) {
                return;
            }
            this.countryCode = "UNKNOWN";
        } catch (Throwable unused) {
            lw.c(TAG, "get getProductCountryCode error");
        }
    }

    public String a() {
        return this.countryCode;
    }

    public void a(Context context, boolean z10) {
        if (isGrsAvailable && s.b(context) && !ah.l(context)) {
            try {
                this.countryCode = new GrsCountryCodeBean().a(context);
            } catch (Throwable th2) {
                lw.c(TAG, "getIssueCountryCode via grs sdk: %s", th2.getClass().getSimpleName());
                b(context, z10);
            }
        } else {
            b(context, z10);
        }
        this.countryCode = this.countryCode.toUpperCase(Locale.ENGLISH);
        String strB = new jo(context).b();
        if (TextUtils.isEmpty(strB)) {
            return;
        }
        lw.b(TAG, "use pile countryCode: %s", strB);
        this.countryCode = strB;
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0030 A[Catch: all -> 0x0057, TryCatch #0 {all -> 0x0057, blocks: (B:4:0x0004, B:6:0x000a, B:8:0x0014, B:9:0x001a, B:11:0x001e, B:13:0x0024, B:16:0x0030, B:19:0x003c, B:22:0x0045, B:25:0x0051), top: B:31:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:18:0x0039  */
    /* JADX WARN: Code duplicated, block: B:19:0x003c A[Catch: all -> 0x0057, TryCatch #0 {all -> 0x0057, blocks: (B:4:0x0004, B:6:0x000a, B:8:0x0014, B:9:0x001a, B:11:0x001e, B:13:0x0024, B:16:0x0030, B:19:0x003c, B:22:0x0045, B:25:0x0051), top: B:31:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:21:0x0042  */
    /* JADX WARN: Code duplicated, block: B:22:0x0045 A[Catch: all -> 0x0057, TryCatch #0 {all -> 0x0057, blocks: (B:4:0x0004, B:6:0x000a, B:8:0x0014, B:9:0x001a, B:11:0x001e, B:13:0x0024, B:16:0x0030, B:19:0x003c, B:22:0x0045, B:25:0x0051), top: B:31:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:24:0x004e  */
    /* JADX WARN: Code duplicated, block: B:25:0x0051 A[Catch: all -> 0x0057, TRY_LEAVE, TryCatch #0 {all -> 0x0057, blocks: (B:4:0x0004, B:6:0x000a, B:8:0x0014, B:9:0x001a, B:11:0x001e, B:13:0x0024, B:16:0x0030, B:19:0x003c, B:22:0x0045, B:25:0x0051), top: B:31:0x0004 }] */
    public void b(Context context, boolean z10) {
        String str;
        if (context == null) {
            throw new NullPointerException("context must be not null.Please provide app's Context");
        }
        try {
            if (s.c(context) && s.a(context).c()) {
                this.countryCode = "CN";
                str = "getCountryCode get country code from chinaROM";
            } else if (s.b(context)) {
                a(context);
                if (b()) {
                    str = "get issue_country code from VENDOR_COUNTRY";
                } else {
                    b(context);
                    if (b()) {
                        str = "get issue_country code from SIM_COUNTRY";
                    } else if (ah.l(context)) {
                        str = "pad skip locale get issue_country code from grs ip";
                    } else {
                        c(context);
                        if (b()) {
                            lw.c(TAG, "fail to get grs countryCode");
                            return;
                        }
                        str = "get issue_country code from LOCALE_INFO";
                    }
                }
            } else {
                b(context);
                if (b()) {
                    str = "get issue_country code from SIM_COUNTRY";
                } else if (ah.l(context)) {
                    str = "pad skip locale get issue_country code from grs ip";
                } else {
                    c(context);
                    if (b()) {
                        lw.c(TAG, "fail to get grs countryCode");
                        return;
                    }
                    str = "get issue_country code from LOCALE_INFO";
                }
            }
            lw.b(TAG, str);
        } catch (Throwable unused) {
            lw.c(TAG, "get CountryCode error");
        }
    }
}
