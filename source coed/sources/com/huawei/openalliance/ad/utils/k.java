package com.huawei.openalliance.ad.utils;

import android.content.Context;
import android.os.Build;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import com.huawei.hms.ads.cl;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.ppskit.constant.em;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class k {
    private static final String B = "ro.product.locale.region";
    private static final String C = "ro.product.locale";
    public static final String Code = "ro.hw.country";
    private static final String D = "la";
    private static final String F = "eu";
    public static final String I = "CN";
    private static final String L = "uk";
    private static final String S = "UNKNOWN";
    public static final String V = "msc.sys.country";
    private static final String Z = "CountryCodeBean";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20362a = "gb";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f20363b = "cn";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f20364c = 2;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String f20365d;

    public k(Context context) {
        this.f20365d = "UNKNOWN";
        Code(context);
        this.f20365d = this.f20365d.toUpperCase(Locale.ENGLISH);
    }

    private void B(Context context) {
        int iLastIndexOf;
        String strCode = bb.Code("ro.product.locale.region");
        this.f20365d = strCode;
        if (TextUtils.isEmpty(strCode)) {
            String strCode2 = bb.Code("ro.product.locale");
            if (!TextUtils.isEmpty(strCode2) && (iLastIndexOf = strCode2.lastIndexOf(com.huawei.openalliance.ad.ppskit.constant.aw.ky)) != -1) {
                this.f20365d = strCode2.substring(iLastIndexOf + 1);
            }
        }
        if (f20363b.equalsIgnoreCase(this.f20365d)) {
            return;
        }
        this.f20365d = "UNKNOWN";
    }

    private void Code(Context context) {
        String str;
        if (context == null) {
            return;
        }
        try {
            V(context);
            if (V()) {
                str = "get issue_country code from VENDOR_COUNTRY";
            } else {
                I(context);
                if (V()) {
                    str = "get issue_country code from SIM_COUNTRY";
                } else if (m.B(context)) {
                    str = "pad skip locale get issue_country code from grs ip";
                } else {
                    Z(context);
                    if (!V()) {
                        return;
                    } else {
                        str = "get issue_country code from LOCALE_INFO";
                    }
                }
            }
            ex.V(Z, str);
        } catch (Throwable unused) {
            ex.I(Z, "get CountryCode error");
        }
    }

    private void Code(Context context, boolean z10) {
        TelephonyManager telephonyManager = (TelephonyManager) context.getApplicationContext().getSystemService(em.f14837a);
        if (telephonyManager != null) {
            this.f20365d = (!z10 || telephonyManager.getPhoneType() == 2) ? telephonyManager.getSimCountryIso() : telephonyManager.getNetworkCountryIso();
        }
        I();
    }

    private void I() {
        String str = this.f20365d;
        if (str == null || str.length() != 2) {
            this.f20365d = "UNKNOWN";
        }
    }

    private void I(Context context) {
        Code(context, false);
    }

    private void V(Context context) {
        String str;
        this.f20365d = bb.Code(cl.Z(context) ? "msc.sys.country" : "ro.hw.country");
        if (F.equalsIgnoreCase(this.f20365d) || D.equalsIgnoreCase(this.f20365d)) {
            str = "UNKNOWN";
        } else {
            if (!L.equalsIgnoreCase(this.f20365d)) {
                I();
                return;
            }
            str = f20362a;
        }
        this.f20365d = str;
    }

    private boolean V() {
        return !"UNKNOWN".equals(this.f20365d);
    }

    private void Z() {
        String country = Locale.getDefault().getCountry();
        this.f20365d = country;
        if (TextUtils.isEmpty(country)) {
            this.f20365d = "UNKNOWN";
        }
    }

    private void Z(Context context) {
        if (Build.VERSION.SDK_INT >= 28) {
            Z();
        } else {
            B(context);
        }
    }

    public String Code() {
        if (ex.Code()) {
            ex.Code(Z, "countryCode: %s", this.f20365d);
        }
        return this.f20365d;
    }
}
