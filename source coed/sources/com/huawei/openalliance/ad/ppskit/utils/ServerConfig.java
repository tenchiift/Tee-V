package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.annotations.OuterVisible;
import com.huawei.openalliance.ad.ppskit.constant.ft;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class ServerConfig {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18125a = "ServerConfig";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static volatile String f18126b = "hms";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static volatile String f18127c;

    public static class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private Context f18128a;

        public a(Context context) {
            this.f18128a = context.getApplicationContext();
        }

        @Override // java.lang.Runnable
        public void run() {
            lw.b(ServerConfig.f18125a, "init begin");
            cp.a(this.f18128a).k(com.huawei.openalliance.ad.ppskit.t.a(this.f18128a).a());
            if (ay.b(this.f18128a)) {
                af.a(this.f18128a);
            }
        }
    }

    public static String a() {
        return TextUtils.isEmpty(f18126b) ? ft.f15023r : f18126b;
    }

    public static void a(String str) {
        af.b(str);
    }

    public static String b() {
        return f18127c;
    }

    public static String c() {
        return TextUtils.equals(a(), ft.f15023r) ? com.huawei.openalliance.ad.ppskit.constant.aw.dB : com.huawei.openalliance.ad.ppskit.constant.bw.f14456a;
    }

    @OuterVisible
    public static void init(Context context) {
        r.b(new a(context.getApplicationContext()));
    }

    @OuterVisible
    public static void setGrsAppName(String str) {
        f18126b = str;
    }

    @OuterVisible
    public static void setRouterCountryCode(String str) {
        f18127c = str;
    }
}
