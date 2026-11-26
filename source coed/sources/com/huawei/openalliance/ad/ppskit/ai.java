package com.huawei.openalliance.ad.ppskit;

import a9.b;
import android.content.Context;
import android.graphics.Rect;
import android.os.Build;
import android.text.TextUtils;
import android.view.DisplayCutout;
import android.view.View;
import com.huawei.openalliance.ad.ppskit.beans.inner.CountryCodeBean;
import com.huawei.openalliance.ad.ppskit.utils.ServerConfig;
import java.lang.reflect.Method;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class ai extends w {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f13865c = "ThirdDeviceImpl";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f13866d = 32;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f13867e = 8;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static aj f13868f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final byte[] f13869g = new byte[0];

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private CountryCodeBean f13870h;

    public ai(Context context) {
        super(context);
        this.f13870h = new CountryCodeBean(context);
    }

    public static aj b(Context context) {
        return c(context);
    }

    private static aj c(Context context) {
        aj ajVar;
        synchronized (f13869g) {
            try {
                if (f13868f == null) {
                    f13868f = new ai(context);
                }
                ajVar = f13868f;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return ajVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public int a(View view) {
        int identifier;
        DisplayCutout displayCutout;
        int dimensionPixelSize = -1;
        if (view == null) {
            return -1;
        }
        try {
            if (Build.VERSION.SDK_INT >= 28 && view.getRootWindowInsets() != null && (displayCutout = view.getRootWindowInsets().getDisplayCutout()) != null) {
                List<Rect> boundingRects = displayCutout.getBoundingRects();
                if (!com.huawei.openalliance.ad.ppskit.utils.br.a(boundingRects)) {
                    dimensionPixelSize = boundingRects.get(0).height();
                }
            }
            if (dimensionPixelSize < 0 && (identifier = this.f20018a.getResources().getIdentifier("notch_height", "dimen", "android")) > 0) {
                dimensionPixelSize = this.f20018a.getResources().getDimensionPixelSize(identifier);
            }
            if (dimensionPixelSize < 0) {
                int identifier2 = this.f20018a.getResources().getIdentifier("status_bar_height", "dimen", "android");
                if (identifier2 > 0) {
                    dimensionPixelSize = this.f20018a.getResources().getDimensionPixelSize(identifier2);
                }
                if (dimensionPixelSize == 0) {
                    return 110;
                }
            }
            return dimensionPixelSize;
        } catch (Throwable th2) {
            lw.b(f13865c, "getNotchHeight err: %s", th2.getClass().getSimpleName());
            return -1;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public boolean a() {
        String strB = ServerConfig.b();
        if (TextUtils.isEmpty(strB)) {
            strB = this.f13870h.a();
        }
        return "CN".equalsIgnoreCase(strB);
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public boolean a(Context context) {
        boolean zHasSystemFeature;
        Class<?> cls = Integer.TYPE;
        try {
            Class<?> cls2 = Class.forName("android.os.SystemProperties");
            zHasSystemFeature = ((Integer) cls2.getMethod("getInt", String.class, cls).invoke(cls2, "ro.miui.notch", 0)).intValue() != 0;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("isNotchEnable mi Throwable:", f13865c, th2);
        }
        lw.a(f13865c, "isNotchEnable xiaomi, hasNotch = %s", Boolean.valueOf(zHasSystemFeature));
        if (!zHasSystemFeature) {
            try {
                zHasSystemFeature = context.getPackageManager().hasSystemFeature("com.oppo.feature.screen.heteromorphism");
            } catch (Throwable th3) {
                androidx.appcompat.widget.q.e("isNotchEnable oppo Throwable:", f13865c, th3);
            }
        }
        lw.a(f13865c, "isNotchEnable oppo, hasNotch = %s", Boolean.valueOf(zHasSystemFeature));
        if (!zHasSystemFeature) {
            try {
                Class<?> clsLoadClass = context.getClassLoader().loadClass("android.util.FtFeature");
                Method method = clsLoadClass.getMethod("isFeatureSupport", cls);
                ((Boolean) method.invoke(clsLoadClass, 32)).booleanValue();
                zHasSystemFeature = ((Boolean) method.invoke(clsLoadClass, 8)).booleanValue();
            } catch (Throwable th4) {
                b.f("hasNotchAtVivo ", "Notch", th4);
            }
        }
        lw.a(f13865c, "isNotchEnable vivo, hasNotch = %s", Boolean.valueOf(zHasSystemFeature));
        return zHasSystemFeature;
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public boolean c() {
        return a();
    }
}
