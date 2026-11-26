package com.huawei.openalliance.ad.ppskit;

import android.app.ActionBar;
import android.app.Activity;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowManager;
import com.hihonor.android.app.ActivityManagerEx;
import com.hihonor.android.app.HwMultiWindowEx;
import com.hihonor.android.app.PackageManagerEx;
import com.hihonor.android.content.pm.ApplicationInfoEx;
import com.hihonor.android.fsm.HwFoldScreenManagerEx;
import com.hihonor.android.provider.SettingsEx;
import com.hihonor.android.view.DisplaySideRegionEx;
import com.hihonor.android.view.WindowManagerEx;
import com.hihonor.android.widget.ActionBarEx;
import com.huawei.openalliance.ad.ppskit.utils.bz;
import com.huawei.openalliance.ad.ppskit.utils.cb;

/* JADX INFO: loaded from: classes3.dex */
public class ac extends z {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f13560b = "HnSysApiImpl";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static al f13561c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final byte[] f13562d = new byte[0];

    private ac(Context context) {
    }

    public static al b(Context context) {
        return c(context);
    }

    private static al c(Context context) {
        al alVar;
        synchronized (f13562d) {
            try {
                if (f13561c == null) {
                    f13561c = new ac(context);
                }
                alVar = f13561c;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return alVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.z, com.huawei.openalliance.ad.ppskit.al
    public int a(Context context) {
        return SettingsEx.getIntForUser(context.getContentResolver(), "accessibility_screenreader_enabled", -1, ActivityManagerEx.getCurrentUser());
    }

    @Override // com.huawei.openalliance.ad.ppskit.z, com.huawei.openalliance.ad.ppskit.al
    public int a(ApplicationInfo applicationInfo) {
        return new ApplicationInfoEx(applicationInfo).getHwFlags();
    }

    @Override // com.huawei.openalliance.ad.ppskit.z, com.huawei.openalliance.ad.ppskit.al
    public Rect a(WindowInsets windowInsets) {
        DisplaySideRegionEx displaySideRegion = WindowManagerEx.LayoutParamsEx.getDisplaySideRegion(windowInsets);
        if (displaySideRegion != null) {
            return displaySideRegion.getSafeInsets();
        }
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.z, com.huawei.openalliance.ad.ppskit.al
    public bz a() {
        return new cb();
    }

    @Override // com.huawei.openalliance.ad.ppskit.z, com.huawei.openalliance.ad.ppskit.al
    public void a(ActionBar actionBar, boolean z10, Drawable drawable, View.OnClickListener onClickListener) {
        ActionBarEx.setStartIcon(actionBar, true, (Drawable) null, onClickListener);
    }

    @Override // com.huawei.openalliance.ad.ppskit.z, com.huawei.openalliance.ad.ppskit.al
    public void a(WindowManager.LayoutParams layoutParams) {
        if (layoutParams == null) {
            return;
        }
        new WindowManagerEx.LayoutParamsEx(layoutParams).setDisplaySideMode(1);
    }

    @Override // com.huawei.openalliance.ad.ppskit.z, com.huawei.openalliance.ad.ppskit.al
    public boolean a(Activity activity) {
        if (activity == null) {
            return false;
        }
        try {
            return ActivityManagerEx.getActivityWindowMode(activity) == 102;
        } catch (Throwable unused) {
            lw.c(f13560b, "isFreedomWindowMode error");
            return false;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.z, com.huawei.openalliance.ad.ppskit.al
    public boolean b() {
        return HwMultiWindowEx.isInMultiWindowMode();
    }

    @Override // com.huawei.openalliance.ad.ppskit.z, com.huawei.openalliance.ad.ppskit.al
    public int c() {
        return HwFoldScreenManagerEx.getDisplayMode();
    }

    @Override // com.huawei.openalliance.ad.ppskit.z, com.huawei.openalliance.ad.ppskit.al
    public boolean d() {
        return HwFoldScreenManagerEx.isFoldable();
    }

    @Override // com.huawei.openalliance.ad.ppskit.z, com.huawei.openalliance.ad.ppskit.al
    public String e() {
        return "com.hihonor.android.net.wifi.WifiManagerCommonEx";
    }

    @Override // com.huawei.openalliance.ad.ppskit.z, com.huawei.openalliance.ad.ppskit.al
    public String f() {
        return "com.hihonor.android.os.Build$VERSION";
    }

    @Override // com.huawei.openalliance.ad.ppskit.z, com.huawei.openalliance.ad.ppskit.al
    public String g() {
        return "com.hihonor.android.os.Build";
    }

    @Override // com.huawei.openalliance.ad.ppskit.z, com.huawei.openalliance.ad.ppskit.al
    public String h() {
        return "com.hihonor.android.os.SystemPropertiesEx";
    }

    @Override // com.huawei.openalliance.ad.ppskit.z, com.huawei.openalliance.ad.ppskit.al
    public int i() {
        return ActivityManagerEx.getCurrentUser();
    }

    @Override // com.huawei.openalliance.ad.ppskit.z, com.huawei.openalliance.ad.ppskit.al
    public boolean j() {
        return PackageManagerEx.hasHwSystemFeature("com.huawei.hardware.screen.type.eink");
    }
}
