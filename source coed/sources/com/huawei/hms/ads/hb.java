package com.huawei.hms.ads;

import android.content.Context;
import android.content.pm.PackageManager;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class hb {
    public static final String B = "com.iab.omid.library.huawei.adsession.media.InteractionType";
    public static final String C = "com.iab.omid.library.huawei.adsession.media.MediaEvents";
    public static final String Code = "1";
    public static final String D = "com.iab.omid.library.huawei.adsession.media.VastProperties";
    public static final String F = "com.iab.omid.library.huawei.adsession.media.Position";
    public static final String I = "com.iab.omid.library.huawei.adsession.media";
    public static final String L = "com.iab.omid.library.huawei.adsession.media.InteractionType";
    public static final String S = "com.iab.omid.library.huawei.adsession.media.PlayerState";
    public static final String V = "com.iab.omid.library.huawei.adsession";
    public static final String Z = "com.iab.omid.library.huawei.adsession.video";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f12827a = "com.iab.omid.library.huawei.adsession.media.MediaEvents";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f12828b = "com.iab.omid.library.huawei.adsession.media.PlayerState";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f12829c = "com.iab.omid.library.huawei.adsession.media.Position";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String f12830d = "com.iab.omid.library.huawei.adsession.media.VastProperties";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final String f12831e = "com.iab.omid.library.huawei.adsession.AdEvents";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final String f12832f = "com.iab.omid.library.huawei.adsession.AdSession";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final String f12833g = "com.iab.omid.library.huawei.adsession.AdSessionConfiguration";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final String f12834h = "com.iab.omid.library.huawei.publisher.AdSessionStatePublisher";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final String f12835i = "com.iab.omid.library.huawei.adsession.AdSessionContext";
    public static final String j = "com.iab.omid.library.huawei.adsession.AdSessionContextType";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final String f12836k = "com.iab.omid.library.huawei.adsession.CreativeType";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final String f12837l = "com.iab.omid.library.huawei.adsession.ErrorType";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final String f12838m = "com.iab.omid.library.huawei.adsession.FriendlyObstructionPurpose";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final String f12839n = "com.iab.omid.library.huawei.adsession.ImpressionType";

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final String f12840o = "com.iab.omid.library.huawei.adsession.Owner";

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final String f12841p = "com.iab.omid.library.huawei.adsession.Partner";

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final String f12842q = "com.iab.omid.library.huawei.adsession.VerificationScriptResource";

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private static final String f12843r = "OMSDKCheckUtil";

    public static boolean Code(Context context, String str) {
        try {
            context.getPackageManager().getPackageInfo(str, 1);
            return true;
        } catch (Throwable unused) {
            return false;
        }
    }

    public static boolean Code(Context context, List<String> list) {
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

    public static boolean Code(String str) {
        try {
            Class.forName(str);
            ex.V(f12843r, str);
            return true;
        } catch (ClassNotFoundException unused) {
            ex.V(f12843r, str + " is not avaliable");
            return false;
        }
    }

    public static boolean Code(List<String> list) {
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
