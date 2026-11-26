package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final String f18716a = "event_detail";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static final String f18717b = "event_type";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    static final String f18718c = "sub_type";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    static final String f18719d = "package_name";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    static final String f18720e = "slot_id";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    static final String f18721f = "activity_name";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    static final String f18722g = "com.huawei.hms.analytics.pps.event";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f18723h = "AnalyticsKitUtils";

    public static void a(Context context, String str, String str2, String str3, String str4) {
        lw.a(f18723h, "ana_tag_kit broadcastEvent sourcePkg = %s", str);
        Intent intent = new Intent(f18722g);
        intent.setPackage(context.getPackageName());
        Bundle bundle = new Bundle();
        bundle.putString("package_name", str);
        bundle.putString(f18717b, str2);
        bundle.putString(f18720e, str3);
        if (str4 == null) {
            bundle.putString(f18721f, "");
        } else {
            bundle.putString(f18721f, str4);
        }
        intent.putExtra(f18716a, bundle);
        context.sendBroadcast(intent);
        lw.a(f18723h, "sendBroadcast intent extra: %s", bundle.toString());
        lw.a(f18723h, "ana_tag sendBroadcast successfully!");
    }

    public static void a(Context context, String str, String str2, String str3, String str4, String str5) {
        lw.a(f18723h, "ana_tag_kit broadcastEvent sourcePkg = %s", str);
        Intent intent = new Intent(f18722g);
        intent.setPackage(context.getPackageName());
        Bundle bundle = new Bundle();
        bundle.putString("package_name", str);
        bundle.putString(f18717b, str2);
        bundle.putString(f18718c, str3);
        bundle.putString(f18720e, str4);
        if (str5 == null) {
            bundle.putString(f18721f, "");
        } else {
            bundle.putString(f18721f, str5);
        }
        intent.putExtra(f18716a, bundle);
        context.sendBroadcast(intent);
        lw.a(f18723h, "sendBroadcast intent extra: %s", bundle.toString());
        lw.a(f18723h, "ana_tag sendBroadcast successfully!");
    }
}
