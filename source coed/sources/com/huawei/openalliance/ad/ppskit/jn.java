package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class jn {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static jn f16428a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final byte[] f16429b = new byte[0];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Map<String, String> f16430c = new HashMap();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Map<String, String> f16431d = new HashMap();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Context f16432e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private jo f16433f;

    private jn(Context context) {
        this.f16432e = context.getApplicationContext();
        this.f16433f = new jo(context.getApplicationContext());
        a();
        b();
    }

    public static jn a(Context context) {
        jn jnVar;
        synchronized (f16429b) {
            try {
                if (f16428a == null) {
                    f16428a = new jn(context);
                }
                jnVar = f16428a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return jnVar;
    }

    private void a() {
        this.f16430c.put("adxServer", jp.f16435a);
        this.f16430c.put("installAuthServer", jp.f16435a);
        this.f16430c.put("analyticsServer", jp.f16436b);
        this.f16430c.put("appDataServer", jp.f16436b);
        this.f16430c.put("eventServer", jp.f16436b);
        this.f16430c.put("oaidPortrait", jp.f16436b);
        this.f16430c.put("configServer", jp.f16437c);
        this.f16430c.put("consentConfigServer", jp.f16437c);
        this.f16430c.put("kitConfigServer", jp.f16437c);
        this.f16430c.put("exSplashConfig", jp.f16437c);
        this.f16430c.put("permissionServer", jp.f16435a);
        this.f16430c.put("appInsListConfigServer", jp.f16437c);
        this.f16430c.put("consentSync", jp.f16436b);
        this.f16430c.put("amsServer", "amsServer");
        this.f16430c.put("h5Server", "h5Server");
        this.f16430c.put("adxServerTv", "adxBaseUrlTv");
        this.f16430c.put("analyticsServerTv", "esBaseUrlTv");
        this.f16430c.put("eventServerTv", "esBaseUrlTv");
        this.f16430c.put("configServerTv", "sdkServerBaseUrlTv");
        this.f16430c.put("kitConfigServerTv", "sdkServerBaseUrlTv");
        this.f16430c.put("amsServerTv", "amsServerTv");
        this.f16430c.put("h5ServerTv", "h5ServerTv");
        this.f16430c.put(com.huawei.openalliance.ad.ppskit.constant.ft.f15028x, jp.f16440f);
        this.f16430c.put("privacyCenterServer", "privacyCenterServer");
    }

    private void b() {
        this.f16431d.put("adxServer", "/result.ad");
        this.f16431d.put("installAuthServer", "/installAuth");
        this.f16431d.put("analyticsServer", "/contserver/reportException/action");
        this.f16431d.put("appDataServer", "/contserver/reportAppData");
        this.f16431d.put("eventServer", "/contserver/newcontent/action");
        this.f16431d.put("oaidPortrait", "/contserver/queryUserProfileInfo");
        this.f16431d.put("configServer", "/sdkserver/query");
        this.f16431d.put("consentConfigServer", "/sdkserver/consentlookup");
        this.f16431d.put("kitConfigServer", "/sdkserver/ppsKitConfig");
        this.f16431d.put("appInsListConfigServer", "/sdkserver/appInsListConfig");
        this.f16431d.put("exSplashConfig", "/sdkserver/exSplashConfig");
        this.f16431d.put("permissionServer", "/queryPermission");
        this.f16431d.put("consentSync", "/contserver/syncConsent");
        this.f16431d.put(com.huawei.openalliance.ad.ppskit.constant.ft.f15028x, jq.f16454n);
        this.f16431d.put("adxServerTv", "/result.ad");
        this.f16431d.put("analyticsServerTv", "/contserver/reportException/action");
        this.f16431d.put("eventServerTv", "/contserver/newcontent/action");
        this.f16431d.put("configServerTv", "/sdkserver/query");
        this.f16431d.put("kitConfigServerTv", "/sdkserver/ppsKitConfig");
    }

    public String a(String str, boolean z10) {
        if (this.f16433f.a() && !z10) {
            return str;
        }
        return this.f16430c.get(str) + de.a(this.f16432e);
    }

    public String b(String str, boolean z10) {
        return ((!this.f16433f.a() || z10) && !TextUtils.isEmpty(this.f16431d.get(str))) ? this.f16431d.get(str) : "";
    }
}
