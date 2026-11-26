package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.CountryCodeBean;
import com.huawei.openalliance.ad.ppskit.utils.ServerConfig;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class ah implements ak {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f13863a = "NoGrsImpl";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f13864b;

    public ah(Context context) {
        this.f13864b = context.getApplicationContext();
    }

    @Override // com.huawei.openalliance.ad.ppskit.ak
    public String a() {
        String strB = ServerConfig.b();
        boolean zEqualsIgnoreCase = "CN".equalsIgnoreCase(strB);
        lw.a(f13863a, "init country code: %s ", strB);
        if ((s.b(this.f13864b) || !zEqualsIgnoreCase) && (TextUtils.isEmpty(strB) || CountryCodeBean.COUNTRYCODE_OVERSEAS.equalsIgnoreCase(strB))) {
            strB = new CountryCodeBean(this.f13864b).a();
        }
        return strB.toUpperCase(Locale.ENGLISH);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ak
    public String a(Context context, String str, String str2, String str3, String str4) {
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ak
    public String a(String str, String str2) {
        return null;
    }
}
