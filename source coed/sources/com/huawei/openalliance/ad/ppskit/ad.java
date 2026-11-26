package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.os.Build;
import android.os.Looper;
import android.text.TextUtils;
import com.hihonor.common.grs.HihonorGrsApi;
import com.hihonor.common.grs.HihonorGrsBaseInfo;
import com.huawei.openalliance.ad.ppskit.beans.inner.CountryCodeBean;
import com.huawei.openalliance.ad.ppskit.utils.ServerConfig;
import com.huawei.openalliance.ad.ppskit.utils.ar;

/* JADX INFO: loaded from: classes3.dex */
public class ad extends x implements ak {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f13848a = "HonorGrsImpl";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f13849b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private HihonorGrsBaseInfo f13850c = new HihonorGrsBaseInfo();

    public ad(Context context) {
        this.f13849b = context.getApplicationContext();
    }

    private static HihonorGrsBaseInfo a(HihonorGrsBaseInfo hihonorGrsBaseInfo) {
        HihonorGrsBaseInfo hihonorGrsBaseInfo2 = new HihonorGrsBaseInfo();
        hihonorGrsBaseInfo2.setAndroidVersion(x.a(hihonorGrsBaseInfo.getAndroidVersion()));
        hihonorGrsBaseInfo2.setAppName(x.a(hihonorGrsBaseInfo.getAppName()));
        hihonorGrsBaseInfo2.setDeviceModel(x.a(hihonorGrsBaseInfo.getDeviceModel()));
        hihonorGrsBaseInfo2.setIssueCountry(x.a(hihonorGrsBaseInfo.getIssueCountry()));
        hihonorGrsBaseInfo2.setRegCountry(x.a(hihonorGrsBaseInfo.getRegCountry()));
        hihonorGrsBaseInfo2.setRomVersion(x.a(hihonorGrsBaseInfo.getRomVersion()));
        hihonorGrsBaseInfo2.setSerCountry(x.a(hihonorGrsBaseInfo.getSerCountry()));
        hihonorGrsBaseInfo2.setUid(x.a(hihonorGrsBaseInfo.getUid()));
        hihonorGrsBaseInfo2.setVersionName(x.a(hihonorGrsBaseInfo.getVersionName()));
        return hihonorGrsBaseInfo2;
    }

    private String a(Context context, HihonorGrsBaseInfo hihonorGrsBaseInfo, String str, String str2) {
        if (Looper.myLooper() == Looper.getMainLooper()) {
            throw new IllegalThreadStateException("must not be called on the UI thread");
        }
        if (hihonorGrsBaseInfo == null || str == null || str2 == null) {
            throw new IllegalArgumentException("params, service, key must not be null");
        }
        return b(context, a(hihonorGrsBaseInfo), str, str2);
    }

    private static String b(Context context, HihonorGrsBaseInfo hihonorGrsBaseInfo, String str, String str2) {
        StringBuilder sbF = a0.g.f("Query GRS service: ", str, ", key: ", str2, ", params: ");
        sbF.append(b(hihonorGrsBaseInfo));
        lw.b(f13848a, sbF.toString());
        if (TextUtils.isEmpty(hihonorGrsBaseInfo.getAppName()) && !s.a(context).c()) {
            lw.c(f13848a, "app name is empty and it's overseas");
            return "";
        }
        if (!TextUtils.isEmpty(hihonorGrsBaseInfo.getAppName())) {
            HihonorGrsApi.grsSdkInit(context, hihonorGrsBaseInfo);
        }
        String strA = new jo(context).a(str, str2);
        if (TextUtils.isEmpty(strA)) {
            lw.d(f13848a, "Query GRS returns a null or an empty.");
            return "";
        }
        lw.b(f13848a, "Query GRS success, url: " + com.huawei.openalliance.ad.ppskit.utils.dp.a(strA));
        return strA;
    }

    private static String b(HihonorGrsBaseInfo hihonorGrsBaseInfo) {
        return "AppName: " + hihonorGrsBaseInfo.getAppName() + ", AndroidVersion: " + hihonorGrsBaseInfo.getAndroidVersion() + ", DeviceModel   : " + hihonorGrsBaseInfo.getDeviceModel() + ", IssueCountry  : " + hihonorGrsBaseInfo.getIssueCountry() + ", RegCountry    : " + hihonorGrsBaseInfo.getRegCountry() + ", RomVersion    : " + hihonorGrsBaseInfo.getRomVersion() + ", SerCountry    : " + hihonorGrsBaseInfo.getSerCountry() + ", VersionName   : " + hihonorGrsBaseInfo.getVersionName();
    }

    @Override // com.huawei.openalliance.ad.ppskit.ak
    public String a() {
        String strB = ServerConfig.b();
        boolean zEqualsIgnoreCase = "CN".equalsIgnoreCase(strB);
        lw.a(f13848a, "init country code: %s ", strB);
        return ((s.b(this.f13849b) || !zEqualsIgnoreCase) && (TextUtils.isEmpty(strB) || CountryCodeBean.COUNTRYCODE_OVERSEAS.equalsIgnoreCase(strB))) ? new CountryCodeBean(this.f13849b).a() : strB;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ak
    public String a(Context context, String str, String str2, String str3, String str4) {
        String strD = s.a(context).d();
        if (!ar.c()) {
            return "";
        }
        if (Looper.myLooper() == Looper.getMainLooper()) {
            throw new IllegalThreadStateException("must not be called on the UI thread");
        }
        if (str3 == null || str4 == null) {
            throw new IllegalArgumentException("service, key must not be null");
        }
        this.f13850c.setAndroidVersion(Build.VERSION.RELEASE);
        this.f13850c.setDeviceModel(Build.MODEL);
        HihonorGrsBaseInfo hihonorGrsBaseInfo = this.f13850c;
        if (TextUtils.isEmpty(strD)) {
            strD = s.a(context).h();
        }
        hihonorGrsBaseInfo.setRomVersion(strD);
        this.f13850c.setAppName(str);
        this.f13850c.setSerCountry(str2);
        this.f13850c.setVersionName(com.huawei.openalliance.ad.ppskit.utils.n.g(context, context.getPackageName()));
        return a(context, this.f13850c, str3, str4);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ak
    public String a(String str, String str2) {
        return HihonorGrsApi.synGetGrsUrl(str, str2);
    }
}
