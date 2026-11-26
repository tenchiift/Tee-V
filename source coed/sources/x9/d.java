package x9;

import android.app.UiModeManager;
import android.content.Context;
import android.os.Build;
import com.huawei.android.app.PackageManagerEx;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static int f36798a = -1;

    public static int a(Context context) {
        int i10;
        int i11 = f36798a;
        if (i11 >= 0) {
            return i11;
        }
        if (((UiModeManager) context.getSystemService("uimode")).getCurrentModeType() == 4) {
            i10 = 1;
        } else if (context.getPackageManager().hasSystemFeature("android.hardware.type.watch")) {
            i10 = 2;
        } else {
            int i12 = Build.VERSION.SDK_INT;
            if (!(i12 >= 23 ? context.getPackageManager().hasSystemFeature("android.hardware.type.automotive") : false)) {
                if (b()) {
                    f36798a = 4;
                } else {
                    if (i12 >= 23 ? context.getPackageManager().hasSystemFeature("com.huawei.software.features.car") : false) {
                        i10 = 7;
                    } else {
                        f36798a = 0;
                    }
                }
                return f36798a;
            }
            i10 = 3;
        }
        f36798a = i10;
        return f36798a;
    }

    public static boolean b() {
        try {
            return PackageManagerEx.hasHwSystemFeature("com.huawei.software.features.kidpad");
        } catch (Throwable unused) {
            return false;
        }
    }
}
