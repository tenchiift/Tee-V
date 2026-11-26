package com.huawei.openalliance.ad.utils;

import android.content.Context;
import android.content.res.Resources;
import android.os.Build;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.WindowManager;
import com.huawei.hms.ads.cm;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.ppskit.fc;

/* JADX INFO: loaded from: classes3.dex */
public class ba {
    public static int Code(Context context) {
        Resources resources;
        int identifier;
        if (context != null && (identifier = (resources = context.getResources()).getIdentifier("navigation_bar_height", "dimen", "android")) > 0 && I(context) && Z(context)) {
            return resources.getDimensionPixelSize(identifier);
        }
        return 0;
    }

    public static int Code(Context context, float f10) {
        if (context != null && f10 > 0.0f) {
            return (int) ((f10 * context.getResources().getDisplayMetrics().density) + 0.5f);
        }
        return 0;
    }

    public static int Code(Context context, int i10) {
        return i10 == 0 ? d.B(context) : d.Z(context);
    }

    public static String Code(String str, Context context) {
        Class<?> cls;
        try {
            if (Build.VERSION.SDK_INT >= 27) {
                try {
                    cls = Class.forName(cm.Code(context).C());
                } catch (ClassNotFoundException unused) {
                    cls = Class.forName("android.os.SystemProperties");
                }
            } else {
                cls = Class.forName("android.os.SystemProperties");
            }
            return (String) cls.getMethod("get", String.class).invoke(cls, str);
        } catch (RuntimeException e10) {
            ex.I("SysUtil", "getSystemProperties RuntimeException:".concat(e10.getClass().getSimpleName()));
            return null;
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("getSystemProperties Exception:", "SysUtil", th2);
            return null;
        }
    }

    private static boolean I(Context context) {
        if (context == null) {
            return false;
        }
        if (Build.VERSION.SDK_INT >= 28) {
            int iB = d.b(context);
            ex.Code("SysUtil", "isGesture: %s", Integer.valueOf(iB));
            return iB == 0;
        }
        Resources resources = context.getResources();
        int identifier = resources.getIdentifier("config_showNavigationBar", "bool", "android");
        boolean z10 = identifier > 0 ? resources.getBoolean(identifier) : false;
        String strCode = Code("qemu.hw.mainkeys", context);
        if ("1".equals(strCode)) {
            return false;
        }
        if ("0".equals(strCode)) {
            return true;
        }
        return z10;
    }

    public static int V(Context context, int i10) {
        return i10 == 0 ? d.Z(context) : d.B(context);
    }

    public static void V(Context context) {
        if (context == null) {
            return;
        }
        com.huawei.openalliance.ad.ipc.g.V(context).Code(fc.f15702y, null, null, null);
    }

    private static boolean Z(Context context) {
        WindowManager windowManager;
        if (context == null || (windowManager = (WindowManager) context.getSystemService("window")) == null) {
            return false;
        }
        Display defaultDisplay = windowManager.getDefaultDisplay();
        DisplayMetrics displayMetrics = new DisplayMetrics();
        defaultDisplay.getRealMetrics(displayMetrics);
        int i10 = displayMetrics.heightPixels;
        int i11 = displayMetrics.widthPixels;
        DisplayMetrics displayMetrics2 = new DisplayMetrics();
        defaultDisplay.getMetrics(displayMetrics2);
        return i10 - displayMetrics2.heightPixels > 0 || i11 - displayMetrics2.widthPixels > 0;
    }
}
