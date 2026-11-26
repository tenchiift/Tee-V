package com.huawei.hms.ads;

import android.app.Activity;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.graphics.Rect;
import android.view.WindowInsets;
import android.view.WindowManager;
import com.hihonor.android.app.ActivityManagerEx;
import com.hihonor.android.app.HwMultiWindowEx;
import com.hihonor.android.content.pm.ApplicationInfoEx;
import com.hihonor.android.fsm.HwFoldScreenManagerEx;
import com.hihonor.android.view.DisplaySideRegionEx;
import com.hihonor.android.view.WindowManagerEx;

/* JADX INFO: loaded from: classes3.dex */
public class cs extends cp {
    private static final String Code = "HnSysApiImpl";
    private static final byte[] I = new byte[0];
    private static cx V;

    private cs(Context context) {
    }

    public static cx Code(Context context) {
        return V(context);
    }

    private static cx V(Context context) {
        cx cxVar;
        synchronized (I) {
            try {
                if (V == null) {
                    V = new cs(context);
                }
                cxVar = V;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return cxVar;
    }

    @Override // com.huawei.hms.ads.cp, com.huawei.hms.ads.cx
    public String B() {
        return "com.hihonor.android.os.Build";
    }

    @Override // com.huawei.hms.ads.cp, com.huawei.hms.ads.cx
    public String C() {
        return "com.hihonor.android.os.SystemPropertiesEx";
    }

    @Override // com.huawei.hms.ads.cp, com.huawei.hms.ads.cx
    public int Code(ApplicationInfo applicationInfo) {
        return new ApplicationInfoEx(applicationInfo).getHwFlags();
    }

    @Override // com.huawei.hms.ads.cp, com.huawei.hms.ads.cx
    public Rect Code(WindowInsets windowInsets) {
        DisplaySideRegionEx displaySideRegion = WindowManagerEx.LayoutParamsEx.getDisplaySideRegion(windowInsets);
        if (displaySideRegion != null) {
            return displaySideRegion.getSafeInsets();
        }
        return null;
    }

    @Override // com.huawei.hms.ads.cp, com.huawei.hms.ads.cx
    public void Code(WindowManager.LayoutParams layoutParams) {
        if (layoutParams == null) {
            return;
        }
        new WindowManagerEx.LayoutParamsEx(layoutParams).setDisplaySideMode(1);
    }

    @Override // com.huawei.hms.ads.cp, com.huawei.hms.ads.cx
    public boolean Code() {
        return HwMultiWindowEx.isInMultiWindowMode();
    }

    @Override // com.huawei.hms.ads.cp, com.huawei.hms.ads.cx
    public boolean Code(Activity activity) {
        if (activity == null) {
            return false;
        }
        try {
            return ActivityManagerEx.getActivityWindowMode(activity) == 102;
        } catch (Throwable unused) {
            ex.I(Code, "isFreedomWindowMode error");
            return false;
        }
    }

    @Override // com.huawei.hms.ads.cp, com.huawei.hms.ads.cx
    public String I() {
        return "com.hihonor.android.net.wifi.WifiManagerCommonEx";
    }

    @Override // com.huawei.hms.ads.cp, com.huawei.hms.ads.cx
    public int S() {
        return HwFoldScreenManagerEx.getDisplayMode();
    }

    @Override // com.huawei.hms.ads.cp, com.huawei.hms.ads.cx
    public boolean V() {
        return HwFoldScreenManagerEx.isFoldable();
    }

    @Override // com.huawei.hms.ads.cp, com.huawei.hms.ads.cx
    public String Z() {
        return "com.hihonor.android.os.Build$VERSION";
    }
}
