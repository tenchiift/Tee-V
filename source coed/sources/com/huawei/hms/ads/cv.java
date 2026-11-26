package com.huawei.hms.ads;

import android.content.Context;
import android.graphics.Rect;
import android.os.Build;
import android.view.DisplayCutout;
import android.view.View;
import java.lang.reflect.Method;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class cv extends cn {
    private static final int B = 32;
    private static final int C = 8;
    private static final byte[] F = new byte[0];
    public static final String I = "CN";
    private static cw S = null;
    private static final String Z = "ThirdDeviceImpl";

    public cv(Context context) {
        super(context);
    }

    private static cw I(Context context) {
        cw cwVar;
        synchronized (F) {
            try {
                if (S == null) {
                    S = new cv(context);
                }
                cwVar = S;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return cwVar;
    }

    public static cw V(Context context) {
        return I(context);
    }

    @Override // com.huawei.hms.ads.cn, com.huawei.hms.ads.cw
    public int Code(View view) {
        int identifier;
        DisplayCutout displayCutout;
        int dimensionPixelSize = -1;
        if (view == null) {
            return -1;
        }
        try {
            if (Build.VERSION.SDK_INT >= 28 && view.getRootWindowInsets() != null && (displayCutout = view.getRootWindowInsets().getDisplayCutout()) != null) {
                List<Rect> boundingRects = displayCutout.getBoundingRects();
                if (!com.huawei.openalliance.ad.utils.ad.Code(boundingRects)) {
                    dimensionPixelSize = boundingRects.get(0).height();
                }
            }
            if (dimensionPixelSize < 0 && (identifier = this.Code.getResources().getIdentifier("notch_height", "dimen", "android")) > 0) {
                dimensionPixelSize = this.Code.getResources().getDimensionPixelSize(identifier);
            }
            if (dimensionPixelSize < 0) {
                int identifier2 = this.Code.getResources().getIdentifier("status_bar_height", "dimen", "android");
                if (identifier2 > 0) {
                    dimensionPixelSize = this.Code.getResources().getDimensionPixelSize(identifier2);
                }
                if (dimensionPixelSize == 0) {
                    return 110;
                }
            }
            return dimensionPixelSize;
        } catch (Throwable th2) {
            ex.V(Z, "getNotchHeight err: %s", th2.getClass().getSimpleName());
            return -1;
        }
    }

    @Override // com.huawei.hms.ads.cn, com.huawei.hms.ads.cw
    public boolean Code() {
        return "CN".equalsIgnoreCase(ec.Code(this.Code).W());
    }

    @Override // com.huawei.hms.ads.cn, com.huawei.hms.ads.cw
    public boolean Code(Context context) {
        boolean zHasSystemFeature;
        String str;
        Class<?> cls = Integer.TYPE;
        try {
            Class<?> cls2 = Class.forName("android.os.SystemProperties");
            zHasSystemFeature = ((Integer) cls2.getMethod("getInt", String.class, cls).invoke(cls2, "ro.miui.notch", 0)).intValue() != 0;
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("isNotchEnable mi Throwable:", Z, th2);
        }
        ex.Code(Z, "isNotchEnable xiaomi, hasNotch = %s", Boolean.valueOf(zHasSystemFeature));
        if (!zHasSystemFeature) {
            try {
                zHasSystemFeature = context.getPackageManager().hasSystemFeature("com.oppo.feature.screen.heteromorphism");
            } catch (Throwable th3) {
                androidx.appcompat.widget.x.g("isNotchEnable oppo Throwable:", Z, th3);
            }
        }
        ex.Code(Z, "isNotchEnable oppo, hasNotch = %s", Boolean.valueOf(zHasSystemFeature));
        if (!zHasSystemFeature) {
            try {
                Class<?> clsLoadClass = context.getClassLoader().loadClass("android.util.FtFeature");
                Method method = clsLoadClass.getMethod("isFeatureSupport", cls);
                ((Boolean) method.invoke(clsLoadClass, 32)).booleanValue();
                zHasSystemFeature = ((Boolean) method.invoke(clsLoadClass, 8)).booleanValue();
            } catch (ClassNotFoundException unused) {
                str = "hasNotchAtVivo ClassNotFoundException";
                ex.Z("Notch", str);
            } catch (NoSuchMethodException unused2) {
                str = "hasNotchAtVivo NoSuchMethodException";
                ex.Z("Notch", str);
            } catch (Exception unused3) {
                str = "hasNotchAtVivo Exception";
                ex.Z("Notch", str);
            }
        }
        ex.Code(Z, "isNotchEnable vivo, hasNotch = %s", Boolean.valueOf(zHasSystemFeature));
        return zHasSystemFeature;
    }

    @Override // com.huawei.hms.ads.cn, com.huawei.hms.ads.cw
    public boolean V() {
        return Code();
    }
}
