package x7;

import android.annotation.TargetApi;
import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Build;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static Boolean f36792a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static Boolean f36793b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static Boolean f36794c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static Boolean f36795d;

    @TargetApi(20)
    public static boolean a(Context context) {
        PackageManager packageManager = context.getPackageManager();
        if (f36792a == null) {
            f36792a = Boolean.valueOf(packageManager.hasSystemFeature("android.hardware.type.watch"));
        }
        return f36792a.booleanValue();
    }

    @TargetApi(26)
    public static boolean b(Context context) {
        if (!a(context)) {
            return false;
        }
        if (Build.VERSION.SDK_INT < 24) {
            return true;
        }
        if (f36793b == null) {
            f36793b = Boolean.valueOf(context.getPackageManager().hasSystemFeature("cn.google"));
        }
        return f36793b.booleanValue() && !c.a();
    }
}
