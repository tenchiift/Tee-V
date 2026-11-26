package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.os.IBinder;
import com.huawei.hms.ads.dynamic.DynamicModule;

/* JADX INFO: loaded from: classes3.dex */
public class wg {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20049a = "RemoteInitializer";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f20050b = "adsuiengine";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static volatile Context f20051c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static e f20052d;

    public static synchronized e a(Context context) {
        lw.b(f20049a, "newCreator");
        if (context == null) {
            lw.c(f20049a, "context is null return");
            return null;
        }
        if (f20052d != null) {
            lw.b(f20049a, "webViewClientCreator not null return");
            return f20052d;
        }
        try {
            Context contextB = b(context);
            if (contextB == null) {
                lw.b(f20049a, "remoteContext is null return");
                return null;
            }
            f20052d = e.b.a((IBinder) contextB.getClassLoader().loadClass("com.huawei.hms.ads.uiengine.vmall.VmallWebViewClientCreator").newInstance());
            StringBuilder sb2 = new StringBuilder("webViewClientCreator is null ? ");
            sb2.append(f20052d == null);
            lw.b(f20049a, sb2.toString());
            return f20052d;
        } catch (Throwable th2) {
            lw.d(f20049a, "failed " + th2.getLocalizedMessage());
        }
    }

    private static Context b(Context context) {
        lw.b(f20049a, "newRemoteContext");
        if (f20051c != null) {
            return f20051c;
        }
        try {
            f20051c = DynamicModule.load(context, 1, f20050b).getModuleContext();
        } catch (Throwable th2) {
            lw.d(f20049a, "newRemoteContext failed " + th2.getLocalizedMessage());
        }
        return f20051c;
    }
}
