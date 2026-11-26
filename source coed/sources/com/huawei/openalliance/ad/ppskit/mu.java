package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.hms.network.NetworkKit;
import com.huawei.hms.network.ShareNetworkKit;
import com.huawei.openalliance.ad.ppskit.utils.dh;

/* JADX INFO: loaded from: classes3.dex */
public class mu {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17000a = "MediaCacheFactory";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static Context f17001b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static boolean f17002c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static nd f17003d;

    private mu() {
    }

    public static nd a() {
        return f17003d;
    }

    public static void a(Context context) {
        if (f17002c) {
            lw.a(f17000a, "SdkFactory already initialized.");
            return;
        }
        lw.b(f17000a, "init");
        f17002c = true;
        f17001b = context.getApplicationContext();
        b(context);
    }

    private static void b(Context context) {
        String str;
        try {
            if (!dh.o(context) && com.huawei.openalliance.ad.ppskit.utils.ay.b(context) && ShareNetworkKit.isInit()) {
                NetworkKit.init(f17001b, (NetworkKit.Callback) null);
                f17003d = new mw(8, 5000, 30000);
                str = "initNetowrkKit end.";
            } else {
                f17002c = false;
                str = "not init Networkkit in oobe";
            }
            lw.b(f17000a, str);
        } catch (Throwable unused) {
            f17002c = false;
            lw.c(f17000a, "init networkKit failed.");
        }
    }
}
