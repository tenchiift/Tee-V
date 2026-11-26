package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.os.Build;
import android.os.Looper;
import android.text.TextUtils;
import com.huawei.hms.framework.network.grs.GrsApi;
import com.huawei.hms.framework.network.grs.GrsBaseInfo;
import com.huawei.openalliance.ad.ppskit.beans.inner.CountryCodeBean;
import com.huawei.openalliance.ad.ppskit.utils.ServerConfig;
import com.huawei.openalliance.ad.ppskit.utils.ar;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class af extends x implements ak {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f13857a = "HwGrsImpl";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private GrsBaseInfo f13858b = new GrsBaseInfo();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Context f13859c;

    public af(Context context) {
        this.f13859c = context.getApplicationContext();
    }

    private static GrsBaseInfo a(GrsBaseInfo grsBaseInfo) {
        GrsBaseInfo grsBaseInfo2 = new GrsBaseInfo();
        grsBaseInfo2.setAndroidVersion(x.a(grsBaseInfo.getAndroidVersion()));
        grsBaseInfo2.setAppName(x.a(grsBaseInfo.getAppName()));
        grsBaseInfo2.setDeviceModel(x.a(grsBaseInfo.getDeviceModel()));
        grsBaseInfo2.setIssueCountry(x.a(grsBaseInfo.getIssueCountry()));
        grsBaseInfo2.setRegCountry(x.a(grsBaseInfo.getRegCountry()));
        grsBaseInfo2.setRomVersion(x.a(grsBaseInfo.getRomVersion()));
        grsBaseInfo2.setSerCountry(x.a(grsBaseInfo.getSerCountry()));
        grsBaseInfo2.setUid(x.a(grsBaseInfo.getUid()));
        grsBaseInfo2.setVersionName(x.a(grsBaseInfo.getVersionName()));
        return grsBaseInfo2;
    }

    private String a(Context context, GrsBaseInfo grsBaseInfo, String str, String str2) {
        if (Looper.myLooper() == Looper.getMainLooper()) {
            throw new IllegalThreadStateException("must not be called on the UI thread");
        }
        if (grsBaseInfo == null || str == null || str2 == null) {
            throw new IllegalArgumentException("params, service, key must not be null");
        }
        return b(context, a(grsBaseInfo), str, str2);
    }

    private static String b(Context context, GrsBaseInfo grsBaseInfo, String str, String str2) {
        lw.a(f13857a, "Query GRS service: %s, key: %s, params: %s", str, str2, b(grsBaseInfo));
        if (TextUtils.isEmpty(grsBaseInfo.getAppName()) && !s.a(context).c()) {
            lw.c(f13857a, "app name is empty and it's overseas");
            return "";
        }
        if (!TextUtils.isEmpty(grsBaseInfo.getAppName())) {
            GrsApi.grsSdkInit(context, grsBaseInfo);
        }
        String strA = new jo(context).a(str, str2);
        if (TextUtils.isEmpty(strA)) {
            lw.d(f13857a, "Query GRS returns a null or an empty.");
            return "";
        }
        lw.a(f13857a, "Query GRS success, url: %s", com.huawei.openalliance.ad.ppskit.utils.dp.a(strA));
        return strA;
    }

    private static String b(GrsBaseInfo grsBaseInfo) {
        return "AppName: " + grsBaseInfo.getAppName() + ", AndroidVersion: " + grsBaseInfo.getAndroidVersion() + ", DeviceModel   : " + grsBaseInfo.getDeviceModel() + ", IssueCountry  : " + grsBaseInfo.getIssueCountry() + ", RegCountry    : " + grsBaseInfo.getRegCountry() + ", RomVersion    : " + grsBaseInfo.getRomVersion() + ", SerCountry    : " + grsBaseInfo.getSerCountry() + ", VersionName   : " + grsBaseInfo.getVersionName();
    }

    @Override // com.huawei.openalliance.ad.ppskit.ak
    public String a() {
        String strB = ServerConfig.b();
        boolean zEqualsIgnoreCase = "CN".equalsIgnoreCase(strB);
        lw.a(f13857a, "init country code: %s ", strB);
        if ((s.b(this.f13859c) || !zEqualsIgnoreCase) && (TextUtils.isEmpty(strB) || CountryCodeBean.COUNTRYCODE_OVERSEAS.equalsIgnoreCase(strB))) {
            strB = new CountryCodeBean(this.f13859c).a();
        }
        return strB.toUpperCase(Locale.ENGLISH);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ak
    public String a(Context context, String str, String str2, String str3, String str4) {
        if (!ar.a()) {
            return "";
        }
        if (Looper.myLooper() == Looper.getMainLooper()) {
            throw new IllegalThreadStateException("must not be called on the UI thread");
        }
        if (str3 == null || str4 == null) {
            throw new IllegalArgumentException("service, key must not be null");
        }
        GrsBaseInfo grsBaseInfo = new GrsBaseInfo();
        grsBaseInfo.setAndroidVersion(Build.VERSION.RELEASE);
        grsBaseInfo.setDeviceModel(Build.MODEL);
        grsBaseInfo.setRomVersion(s.a(context).d());
        grsBaseInfo.setAppName(str);
        grsBaseInfo.setSerCountry(str2);
        grsBaseInfo.setVersionName(com.huawei.openalliance.ad.ppskit.utils.n.g(context, context.getPackageName()));
        return a(context, grsBaseInfo, str3, str4);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ak
    public String a(String str, String str2) {
        return GrsApi.synGetGrsUrl(str, str2);
    }
}
