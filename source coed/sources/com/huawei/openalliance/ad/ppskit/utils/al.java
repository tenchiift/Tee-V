package com.huawei.openalliance.ad.ppskit.utils;

import android.annotation.SuppressLint;
import android.content.Context;
import android.provider.Settings;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class al {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18259a = "ExSplashSettingsUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18260b = "ex_splash_func_status";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18261c = "ex_splash_list";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f18262d = "ex_splash_block_list";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f18263e = "ex_splash_hms_active";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f18264f = "ex_splash_persistent_name";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f18265g = ";";

    public static void a(final Context context) {
        lw.b(f18259a, "enableGlobal");
        if (context == null) {
            return;
        }
        r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.al.1
            @Override // java.lang.Runnable
            public void run() {
                Settings.Global.putInt(context.getContentResolver(), al.f18260b, 1);
            }
        });
    }

    @SuppressLint({"NewApi"})
    public static void a(final Context context, Integer num) {
        if (context == null) {
            return;
        }
        final int iIntValue = num == null ? 1 : num.intValue();
        r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.al.5
            @Override // java.lang.Runnable
            public void run() {
                Settings.Global.putInt(context.getContentResolver(), al.f18263e, iIntValue);
            }
        });
    }

    @SuppressLint({"NewApi"})
    public static void a(Context context, String str) {
        lw.b(f18259a, "enbale:" + str);
        a(context, str, f18261c);
    }

    private static void a(final Context context, final String str, final String str2) {
        if (context == null || TextUtils.isEmpty(str)) {
            return;
        }
        r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.al.2
            @Override // java.lang.Runnable
            public void run() {
                String string = Settings.Global.getString(context.getContentResolver(), str2);
                lw.a(al.f18259a, "appListStr:%s", string);
                if (!TextUtils.isEmpty(string)) {
                    ArrayList arrayList = new ArrayList();
                    arrayList.addAll(Arrays.asList(string.split(";")));
                    if (!arrayList.contains(str)) {
                        arrayList.add(str);
                        string = de.a(arrayList, ";");
                    }
                }
                if (TextUtils.isEmpty(string)) {
                    string = str;
                }
                lw.a(al.f18259a, "appListStr:%s", string);
                Settings.Global.putString(context.getContentResolver(), str2, string);
            }
        });
    }

    @SuppressLint({"NewApi"})
    public static void b(final Context context) {
        if (context == null) {
            return;
        }
        r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.al.4
            @Override // java.lang.Runnable
            public void run() {
                Settings.Global.putInt(context.getContentResolver(), al.f18260b, 0);
                Settings.Global.putString(context.getContentResolver(), al.f18261c, "");
            }
        });
    }

    @SuppressLint({"NewApi"})
    public static void b(Context context, String str) {
        b(context, str, f18261c);
    }

    private static void b(final Context context, final String str, final String str2) {
        if (context == null || TextUtils.isEmpty(str)) {
            return;
        }
        r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.al.3
            @Override // java.lang.Runnable
            public void run() {
                String string = Settings.Global.getString(context.getContentResolver(), str2);
                if (TextUtils.isEmpty(string)) {
                    return;
                }
                ArrayList arrayList = new ArrayList();
                arrayList.addAll(Arrays.asList(string.split(";")));
                arrayList.remove(str);
                Settings.Global.putString(context.getContentResolver(), str2, de.a(arrayList, ";"));
            }
        });
    }

    public static List<String> c(Context context) {
        if (Settings.Global.getInt(context.getContentResolver(), f18260b, 0) == 0) {
            return null;
        }
        String string = Settings.Global.getString(context.getContentResolver(), f18261c);
        if (TextUtils.isEmpty(string)) {
            return null;
        }
        return Arrays.asList(string.split(";"));
    }

    @SuppressLint({"NewApi"})
    public static void c(final Context context, final String str) {
        if (context == null || TextUtils.isEmpty(str)) {
            return;
        }
        r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.al.6
            @Override // java.lang.Runnable
            public void run() {
                Settings.Global.putString(context.getContentResolver(), al.f18264f, str);
            }
        });
    }

    public static boolean d(Context context) {
        return !br.a(c(context));
    }

    public static boolean d(Context context, String str) {
        List<String> listC;
        return (TextUtils.isEmpty(str) || context == null || (listC = c(context)) == null || !listC.contains(str)) ? false : true;
    }

    public static void e(Context context, String str) {
        a(context, str, f18262d);
    }

    public static void f(Context context, String str) {
        b(context, str, f18262d);
    }
}
