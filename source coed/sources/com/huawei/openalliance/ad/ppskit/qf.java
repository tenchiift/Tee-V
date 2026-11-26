package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.content.pm.PackageManager;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class qf {
    public static final String A = "com.iab.omid.library.huawei.adsession.VerificationScriptResource";
    private static final String B = "OMSDKCheckUtil";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f17343a = "1";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f17344b = "com.iab.omid.library.huawei.adsession";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f17345c = "com.iab.omid.library.huawei.adsession.media";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String f17346d = "com.iab.omid.library.huawei.adsession.video";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final String f17347e = "com.iab.omid.library.huawei.adsession.media.InteractionType";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final String f17348f = "com.iab.omid.library.huawei.adsession.media.MediaEvents";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final String f17349g = "com.iab.omid.library.huawei.adsession.media.PlayerState";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final String f17350h = "com.iab.omid.library.huawei.adsession.media.Position";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final String f17351i = "com.iab.omid.library.huawei.adsession.media.VastProperties";
    public static final String j = "com.iab.omid.library.huawei.adsession.media.InteractionType";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final String f17352k = "com.iab.omid.library.huawei.adsession.media.MediaEvents";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final String f17353l = "com.iab.omid.library.huawei.adsession.media.PlayerState";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final String f17354m = "com.iab.omid.library.huawei.adsession.media.Position";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final String f17355n = "com.iab.omid.library.huawei.adsession.media.VastProperties";

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final String f17356o = "com.iab.omid.library.huawei.adsession.AdEvents";

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final String f17357p = "com.iab.omid.library.huawei.adsession.AdSession";

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final String f17358q = "com.iab.omid.library.huawei.adsession.AdSessionConfiguration";

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final String f17359r = "com.iab.omid.library.huawei.publisher.AdSessionStatePublisher";

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final String f17360s = "com.iab.omid.library.huawei.adsession.AdSessionContext";

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final String f17361t = "com.iab.omid.library.huawei.adsession.AdSessionContextType";
    public static final String u = "com.iab.omid.library.huawei.adsession.CreativeType";

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final String f17362v = "com.iab.omid.library.huawei.adsession.ErrorType";

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public static final String f17363w = "com.iab.omid.library.huawei.adsession.FriendlyObstructionPurpose";

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final String f17364x = "com.iab.omid.library.huawei.adsession.ImpressionType";

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final String f17365y = "com.iab.omid.library.huawei.adsession.Owner";

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final String f17366z = "com.iab.omid.library.huawei.adsession.Partner";

    public static boolean a(Context context, String str) {
        try {
            context.getPackageManager().getPackageInfo(str, 1);
            return true;
        } catch (Throwable unused) {
            return false;
        }
    }

    public static boolean a(Context context, List<String> list) {
        PackageManager packageManager = context.getPackageManager();
        try {
            Iterator<String> it = list.iterator();
            while (it.hasNext()) {
                packageManager.getPackageInfo(it.next(), 1);
            }
            return true;
        } catch (Throwable unused) {
            return false;
        }
    }

    public static boolean a(String str) {
        try {
            Class.forName(str);
            lw.b(B, str);
            return true;
        } catch (ClassNotFoundException unused) {
            lw.b(B, str + " is not avaliable");
            return false;
        }
    }

    public static boolean a(List<String> list) {
        try {
            Iterator<String> it = list.iterator();
            while (it.hasNext()) {
                Class.forName(it.next());
            }
            return true;
        } catch (ClassNotFoundException unused) {
            return false;
        }
    }
}
