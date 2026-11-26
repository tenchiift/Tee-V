package com.huawei.openalliance.ad.ppskit;

import android.os.Build;
import android.util.Log;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public abstract class lw {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final ly f16773a = new ly();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f16774b = "TAG";

    public static void a(int i10, String str, String str2) {
        ly lyVar = f16773a;
        lyVar.a(i10, str, str2);
        lyVar.a(str2, "\n============================================================================\n====== " + e() + "\n====== Brand: " + Build.BRAND + " Model: " + com.huawei.openalliance.ad.ppskit.utils.ah.g() + " Release: " + Build.VERSION.RELEASE + " API: " + Build.VERSION.SDK_INT + "\n============================================================================");
    }

    public static void a(int i10, String str, String str2, Throwable th2) {
        f16773a.a(i10, str, str2, th2);
    }

    public static void a(int i10, String str, Throwable th2) {
        f16773a.a(i10, str, th2);
    }

    public static void a(int i10, Throwable th2) {
        f16773a.a(i10, "", th2);
    }

    public static void a(String str, String str2) {
        f16773a.b(3, str, str2);
    }

    public static void a(String str, String str2, Object... objArr) {
        if (!a() || str2 == null) {
            return;
        }
        a(str, String.format(Locale.ENGLISH, str2, objArr));
    }

    public static boolean a() {
        return f16773a.a(3);
    }

    public static void b(String str, String str2) {
        f16773a.b(4, str, str2);
    }

    public static void b(String str, String str2, Object... objArr) {
        if (!b() || str2 == null) {
            return;
        }
        b(str, String.format(Locale.ENGLISH, str2, objArr));
    }

    public static boolean b() {
        return f16773a.a(4);
    }

    public static void c(String str, String str2) {
        String simpleName;
        String str3;
        try {
            f16773a.b(5, str, str2);
        } catch (RuntimeException e10) {
            simpleName = e10.getClass().getSimpleName();
            str3 = "log w ";
            Log.w(f16774b, str3.concat(simpleName));
        } catch (Throwable th2) {
            simpleName = th2.getClass().getSimpleName();
            str3 = "log w ex: ";
            Log.w(f16774b, str3.concat(simpleName));
        }
    }

    public static void c(String str, String str2, Object... objArr) {
        if (!c() || str2 == null) {
            return;
        }
        c(str, String.format(Locale.ENGLISH, str2, objArr));
    }

    public static boolean c() {
        return f16773a.a(5);
    }

    public static void d(String str, String str2) {
        f16773a.b(6, str, str2);
    }

    public static void d(String str, String str2, Object... objArr) {
        if (!d() || str2 == null) {
            return;
        }
        d(str, String.format(Locale.ENGLISH, str2, objArr));
    }

    public static boolean d() {
        return f16773a.a(6);
    }

    private static String e() {
        return "HiAd-3.4.66.300";
    }
}
