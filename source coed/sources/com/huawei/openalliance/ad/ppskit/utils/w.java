package com.huawei.openalliance.ad.ppskit.utils;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.text.TextUtils;
import android.widget.Toast;
import com.huawei.openalliance.ad.ppskit.lw;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18825a = "BrowserUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18826b = "com.android.browser";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18827c = "com.android.chrome";

    private static String a(Context context) {
        return com.huawei.openalliance.ad.ppskit.s.a(context).c() ? f18826b : f18827c;
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0033 A[PHI: r7
      0x0033: PHI (r7v8 java.lang.String) = (r7v2 java.lang.String), (r7v3 java.lang.String) binds: [B:8:0x0031, B:11:0x003f] A[DONT_GENERATE, DONT_INLINE]] */
    public static void a(Context context, String str) {
        String str2;
        if (context == null || TextUtils.isEmpty(str)) {
            lw.b(f18825a, "context or url is null return.");
            return;
        }
        cj cjVar = new cj(context);
        Intent intent = new Intent("android.intent.action.VIEW");
        intent.setData(Uri.parse(str));
        String strA = cjVar.a(intent);
        lw.a(f18825a, "preferred browser:%s", strA);
        if (TextUtils.isEmpty(strA)) {
            strA = a(context);
            if (cjVar.a(strA)) {
                intent.setPackage(strA);
            }
        } else {
            intent.setPackage(strA);
        }
        if (!(context instanceof Activity)) {
            intent.setFlags(268435456);
        }
        try {
            intent.setClipData(com.huawei.openalliance.ad.ppskit.constant.aw.ko);
            context.startActivity(intent);
        } catch (ActivityNotFoundException unused) {
            Toast.makeText(context, R.string.no_browser_tips, 1).show();
            str2 = "openUrlByBrowser ActivityNotFoundException";
            lw.d(f18825a, str2);
        } catch (Exception unused2) {
            str2 = "openUrlByBrowser Exception";
            lw.d(f18825a, str2);
        }
    }
}
