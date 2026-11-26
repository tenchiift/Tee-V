package com.huawei.hms.ads;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import com.huawei.hms.ads.base.R;
import java.util.ArrayList;
import s.d;

/* JADX INFO: loaded from: classes3.dex */
public class jo {
    private static final int B = 1;
    private static final int C = 110002100;
    private static final String Code = "HwCustomTabsHelper";
    private static final String D = "com.huawei.browser.cct_page_can_go_back";
    private static final String F = "com.huawei.browser.cct_only_show_title";
    private static final String I = "com.android.browser";
    private static final String L = "com.huawei.browser.cct_horizontal_menu_items";
    private static final int S = 110008300;
    private static final String V = "com.huawei.browser";
    private static final String Z = "cct_extension_version";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f12864a = "com.huawei.browser.cct_vertical_menu_items";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f12865b = "com.huawei.browser.cct_auto_refresh";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f12866c = "com.huawei.browser.cct_emui_style";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f12867d = "com.huawei.browser.cct_enable_pps";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f12868e = "com.huawei.browser.cct_show_open_in_browser_menu";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f12869f = "com.huawei.browser.cct_copy_link";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f12870g = "com.huawei.browser.cct_tranlate_disable";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final jo f12871h = new jo();

    private jo() {
    }

    private static boolean B(Context context) {
        PackageManager packageManager = context.getPackageManager();
        if (packageManager == null) {
            return false;
        }
        if (!Code(context, I, S)) {
            ex.V(Code, "isSupportAndroidCustomizedCustom current browser no support");
            return false;
        }
        try {
            ApplicationInfo applicationInfo = packageManager.getApplicationInfo(I, 128);
            if (applicationInfo != null) {
                Bundle bundle = applicationInfo.metaData;
                int i10 = bundle != null ? bundle.getInt(Z, 0) : 0;
                ex.V(Code, "isSupportAndroidCustomizedCustom: " + i10);
                return i10 >= 1;
            }
        } catch (PackageManager.NameNotFoundException unused) {
            ex.Z(Code, "getApplicationInfo failed due to name not found");
        }
        return false;
    }

    public static synchronized jo Code() {
        return f12871h;
    }

    private s.e Code(Activity activity, boolean z10) {
        s.e.C0334e c0334e = new s.e.C0334e(V());
        s.e eVarA = c0334e.a();
        c0334e.f32312a.putExtra("android.support.customtabs.extra.CLOSE_BUTTON_ICON", BitmapFactory.decodeResource(activity.getResources(), R.drawable.hiad_hm_close_btn));
        c0334e.b(1);
        Intent intent = eVarA.f32310a;
        intent.putExtra(F, true);
        intent.putExtra(D, true);
        intent.putExtra(f12865b, true);
        intent.putExtra(f12866c, true);
        intent.putExtra(f12868e, false);
        intent.putExtra(f12867d, z10);
        intent.putExtra(f12869f, true);
        intent.putExtra(f12870g, true);
        ArrayList<String> arrayList = new ArrayList<>(10);
        arrayList.add(jp.REFRESH.Code());
        intent.putStringArrayListExtra(f12864a, arrayList);
        intent.putStringArrayListExtra(L, new ArrayList<>(10));
        return eVarA;
    }

    public static boolean Code(Context context) {
        try {
            return I(context) || Z(context);
        } catch (Throwable unused) {
            ex.I(Code, "not support customTab");
            return false;
        }
    }

    private static boolean Code(Context context, String str, int i10) {
        PackageManager packageManager;
        if (TextUtils.isEmpty(str) || (packageManager = context.getPackageManager()) == null) {
            return false;
        }
        try {
            PackageInfo packageInfo = packageManager.getPackageInfo(str, 16384);
            return (packageInfo != null ? packageInfo.versionCode : 0) >= i10;
        } catch (PackageManager.NameNotFoundException unused) {
            ex.Z(Code, "getTargetApkInfo failed due to name not found");
            return false;
        } catch (Throwable th2) {
            ex.I(Code, "getTargetApkInfo ex: %s", th2.getClass().getSimpleName());
            return false;
        }
    }

    private static boolean I(Context context) {
        ArrayList arrayList = new ArrayList(10);
        arrayList.add("com.huawei.browser");
        return "com.huawei.browser".equals(d.a(context, arrayList, true)) && Code(context, "com.huawei.browser", C);
    }

    private static Activity V(Context context) {
        if (context instanceof Activity) {
            return (Activity) context;
        }
        if (context instanceof ContextWrapper) {
            return V(((ContextWrapper) context).getBaseContext());
        }
        return null;
    }

    private static boolean Z(Context context) {
        ArrayList arrayList = new ArrayList(10);
        arrayList.add(I);
        return I.equals(d.a(context, arrayList, true)) && B(context);
    }

    public void Code(Context context, Uri uri, boolean z10) {
        ex.Code(Code, "openCustomTab begin");
        Activity activityV = V(context);
        boolean zI = I(activityV);
        s.e eVarCode = Code(activityV, z10);
        Intent intent = eVarCode.f32310a;
        Intent intent2 = eVarCode.f32310a;
        intent.setPackage(zI ? "com.huawei.browser" : I);
        intent2.setData(uri);
        if (intent2 != null) {
            try {
                intent2.setClipData(com.huawei.openalliance.ad.constant.w.cH);
            } catch (ActivityNotFoundException unused) {
                ex.Z(Code, "openCustomTab ActivityNotFoundException");
                return;
            }
        }
        activityV.startActivityForResult(intent2, 0);
    }

    public s.i V() {
        return null;
    }
}
