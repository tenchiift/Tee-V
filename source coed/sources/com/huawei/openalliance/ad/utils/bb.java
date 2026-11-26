package com.huawei.openalliance.ad.utils;

import android.app.Activity;
import android.app.KeyguardManager;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Color;
import android.graphics.Rect;
import android.os.Build;
import android.os.Bundle;
import android.os.PowerManager;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.View;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.widget.ImageView;
import com.huawei.hms.ads.base.R;
import com.huawei.hms.ads.cl;
import com.huawei.hms.ads.cm;
import com.huawei.hms.ads.cx;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.gb;
import com.huawei.openalliance.ad.ppskit.beans.inner.CountryCodeBean;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public abstract class bb {
    private static final int B = 33;
    public static final String Code = "zh-CN";
    private static final String I = "display_notch_status";
    private static final String V = "bb";
    private static final int Z = 0;

    public static boolean B() {
        String strCode = Code(CountryCodeBean.LOCALE_REGION_COUNTRYSYSTEMPROP);
        if (!TextUtils.isEmpty(strCode)) {
            return "cn".equalsIgnoreCase(strCode);
        }
        String strCode2 = Code(CountryCodeBean.LOCALE_COUNTRYSYSTEMPROP);
        if (!TextUtils.isEmpty(strCode2)) {
            return strCode2.toLowerCase(Locale.ENGLISH).contains("cn");
        }
        String strZ = Z();
        if (TextUtils.isEmpty(strZ)) {
            return false;
        }
        return "cn".equalsIgnoreCase(strZ);
    }

    public static boolean B(Context context) {
        String str;
        String simpleName;
        String str2;
        int i10;
        try {
            i10 = Settings.Secure.getInt(context.getContentResolver(), I);
        } catch (Settings.SettingNotFoundException e10) {
            str = V;
            simpleName = e10.getClass().getSimpleName();
            str2 = "isNotchEnable error:";
            ex.V(str, str2.concat(simpleName));
            i10 = 0;
        } catch (Throwable th2) {
            str = V;
            simpleName = th2.getClass().getSimpleName();
            str2 = "isNotchEnable Throwable:";
            ex.V(str, str2.concat(simpleName));
            i10 = 0;
        }
        return i10 == 0;
    }

    public static int[] B(View view) {
        return !I(view) ? new int[0] : new int[]{view.getMeasuredWidth(), view.getMeasuredHeight()};
    }

    public static int C(Context context) {
        int iS = S(context);
        if (iS > 0) {
            return iS / 2;
        }
        return 36;
    }

    public static boolean C() {
        return I() && !"ur".equalsIgnoreCase(Locale.getDefault().getLanguage());
    }

    public static int Code(boolean z10) {
        return z10 ? R.drawable.hiad_video_mute : R.drawable.hiad_video_unmute;
    }

    public static String Code(Context context, String str) {
        PackageManager packageManager;
        if (context == null || (packageManager = context.getPackageManager()) == null) {
            return "";
        }
        try {
            Bundle bundle = packageManager.getApplicationInfo(context.getPackageName(), 128).metaData;
            if (bundle != null) {
                return bundle.getString(str);
            }
        } catch (PackageManager.NameNotFoundException e10) {
            ex.I(V, "getMetaDataInfo ".concat(e10.getClass().getSimpleName()));
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("getMetaDataInfo ", V, th2);
        }
        return "";
    }

    public static String Code(View view) {
        int[] iArrV = V(view);
        return iArrV[0] + "," + iArrV[1];
    }

    public static String Code(gb gbVar) {
        int[] iArrV = V(gbVar);
        return iArrV[0] + "," + iArrV[1];
    }

    public static String Code(String str) {
        Class<?> cls;
        try {
            if (Build.VERSION.SDK_INT >= 27) {
                try {
                    cls = Class.forName(d.I() ? "com.hihonor.android.os.SystemPropertiesEx" : "com.huawei.android.os.SystemPropertiesEx");
                } catch (ClassNotFoundException unused) {
                    cls = Class.forName("android.os.SystemProperties");
                }
            } else {
                cls = Class.forName("android.os.SystemProperties");
            }
            return (String) cls.getMethod("get", String.class).invoke(cls, str);
        } catch (RuntimeException e10) {
            ex.I(V, "getSystemProperties RuntimeException:".concat(e10.getClass().getSimpleName()));
            return null;
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("getSystemProperties Exception:", V, th2);
            return null;
        }
    }

    public static void Code(Activity activity, Context context) {
        int i10 = Build.VERSION.SDK_INT;
        if (context == null || activity == null) {
            ex.I(V, "para is null");
            return;
        }
        Activity activityG = g(context);
        if (activityG == null) {
            ex.I(V, "parent activity is null");
            return;
        }
        Window window = activityG.getWindow();
        Window window2 = activity.getWindow();
        if (window == null || window2 == null) {
            ex.I(V, "window is null");
            return;
        }
        WindowManager.LayoutParams attributes = window2.getAttributes();
        WindowManager.LayoutParams attributes2 = window.getAttributes();
        attributes.flags = attributes2.flags | 67108864;
        if (i10 >= 28) {
            attributes.layoutInDisplayCutoutMode = attributes2.layoutInDisplayCutoutMode;
        }
        window2.setAttributes(attributes);
        window2.setNavigationBarColor(window.getNavigationBarColor());
        View decorView = window.getDecorView();
        View decorView2 = window2.getDecorView();
        if (decorView == null || decorView2 == null) {
            ex.I(V, "decorView is null");
        } else {
            decorView2.setSystemUiVisibility(decorView.getSystemUiVisibility());
        }
    }

    public static void Code(Activity activity, final com.huawei.openalliance.ad.views.i iVar) {
        if (activity == null || !cl.B(activity)) {
            return;
        }
        Window window = activity.getWindow();
        if (window == null) {
            ex.I(V, "get safe padding, window is null");
            return;
        }
        try {
            final cx cxVarCode = cm.Code(activity);
            cxVarCode.Code(window.getAttributes());
            window.getDecorView().setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: com.huawei.openalliance.ad.utils.bb.2
                @Override // android.view.View.OnApplyWindowInsetsListener
                public WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                    com.huawei.openalliance.ad.views.i iVar2;
                    try {
                        Rect rectCode = cxVarCode.Code(windowInsets);
                        if (ex.Code()) {
                            ex.Code(bb.V, "got safe padding: %s", Integer.valueOf(rectCode == null ? 0 : rectCode.right));
                        }
                        if (rectCode != null && (iVar2 = iVar) != null) {
                            iVar2.Code(rectCode.right);
                            return windowInsets;
                        }
                    } catch (NoSuchMethodError unused) {
                        ex.I(bb.V, "getRingScreenSafePadding NoSuchMethodError getDisplaySideRegion");
                    } catch (Throwable th2) {
                        androidx.appcompat.widget.x.g("getRingScreenSafePadding error:", bb.V, th2);
                    }
                    return windowInsets;
                }
            });
        } catch (Throwable th2) {
            ex.I(V, "getSafePadding ex: %s", th2.getClass().getSimpleName());
        }
    }

    public static void Code(Context context, Intent intent) {
        if (context == null || intent == null) {
            return;
        }
        try {
            intent.setClipData(com.huawei.openalliance.ad.constant.w.cH);
            context.startActivity(intent);
        } catch (Throwable unused) {
            ex.I(V, "start activity error");
        }
    }

    public static void Code(final View view, Activity activity) {
        String str;
        String str2;
        if (activity == null) {
            str = V;
            str2 = "has no activity";
        } else if (!cl.B(activity)) {
            str = V;
            str2 = "not huawei phone";
        } else if (view == null) {
            str = V;
            str2 = "has no rootview";
        } else {
            Window window = activity.getWindow();
            if (window != null) {
                try {
                    final cx cxVarCode = cm.Code(activity);
                    cxVarCode.Code(window.getAttributes());
                    window.getDecorView().setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: com.huawei.openalliance.ad.utils.bb.1
                        @Override // android.view.View.OnApplyWindowInsetsListener
                        public WindowInsets onApplyWindowInsets(View view2, WindowInsets windowInsets) {
                            View view3;
                            try {
                                Rect rectCode = cxVarCode.Code(windowInsets);
                                if (rectCode != null && (view3 = view) != null) {
                                    view3.setPadding(rectCode.left, 0, rectCode.right, 0);
                                    return windowInsets;
                                }
                            } catch (NoSuchMethodError unused) {
                                ex.I(bb.V, "initOnApplyWindowInsets NoSuchMethodError getDisplaySideRegion");
                            } catch (Throwable th2) {
                                androidx.appcompat.widget.x.g("initOnApplyWindowInsets error:", bb.V, th2);
                            }
                            return windowInsets;
                        }
                    });
                    return;
                } catch (NoSuchMethodError unused) {
                    ex.I(V, "adaptRingScreen NoSuchMethodError setDisplaySideMode");
                    return;
                } catch (Throwable th2) {
                    androidx.appcompat.widget.x.g("adaptRingScreen error:", V, th2);
                    return;
                }
            }
            str = V;
            str2 = "has no window";
        }
        ex.I(str, str2);
    }

    public static void Code(ImageView imageView) {
        if (imageView == null) {
            return;
        }
        imageView.setScaleX(I() ? -1.0f : 1.0f);
    }

    public static boolean Code() {
        return true;
    }

    public static boolean Code(Activity activity) {
        if (activity == null) {
            return false;
        }
        return cm.Code(activity.getApplicationContext()).Code(activity);
    }

    public static boolean Code(Context context) {
        PowerManager powerManager;
        if (context == null || (powerManager = (PowerManager) context.getSystemService("power")) == null) {
            return true;
        }
        try {
            return powerManager.isInteractive();
        } catch (Exception unused) {
            ex.I(V, "isScreenInteractive has exception");
            return true;
        }
    }

    public static boolean D(Context context) {
        if (context instanceof Activity) {
            Activity activity = (Activity) context;
            if (!activity.isFinishing() && !activity.isDestroyed()) {
                return false;
            }
        }
        return true;
    }

    public static boolean F(Context context) {
        try {
            return cm.Code(context).Code();
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("isInMultiWindowMode ", V, th2);
            return false;
        }
    }

    public static int I(Context context) {
        Resources resources;
        int identifier;
        if (context != null && (identifier = (resources = context.getResources()).getIdentifier("navigation_bar_height", "dimen", "android")) > 0 && j(context) && k(context)) {
            return resources.getDimensionPixelSize(identifier);
        }
        return 0;
    }

    @com.huawei.openalliance.ad.annotations.b
    public static boolean I() {
        return TextUtils.getLayoutDirectionFromLocale(Locale.getDefault()) == 1;
    }

    public static boolean I(View view) {
        return view != null && view.getVisibility() == 0;
    }

    public static int L(Context context) {
        Resources resources;
        Configuration configuration;
        if (context == null || (resources = context.getResources()) == null || (configuration = resources.getConfiguration()) == null) {
            return 1;
        }
        return configuration.orientation;
    }

    public static int S(Context context) {
        Resources resources;
        int identifier;
        if (context != null && (identifier = (resources = context.getResources()).getIdentifier("navigation_bar_height", "dimen", "android")) > 0) {
            return resources.getDimensionPixelSize(identifier);
        }
        return 0;
    }

    private static String V(String str) {
        if (TextUtils.isEmpty(str)) {
            return "";
        }
        return str.length() == 1 ? "0".concat(str) : str;
    }

    public static boolean V() {
        return Build.VERSION.SDK_INT >= 28;
    }

    public static boolean V(Context context) {
        KeyguardManager keyguardManager;
        if (context == null || (keyguardManager = (KeyguardManager) context.getSystemService("keyguard")) == null) {
            return false;
        }
        return keyguardManager.inKeyguardRestrictedInputMode();
    }

    public static int[] V(View view) {
        int[] iArr = new int[2];
        if (view != null) {
            view.getLocationOnScreen(iArr);
        }
        return iArr;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static int[] V(gb gbVar) {
        return V(gbVar instanceof View ? (View) gbVar : null);
    }

    public static int Z(Context context) {
        int identifier = context.getResources().getIdentifier("status_bar_height", "dimen", "android");
        if (identifier > 0) {
            return context.getResources().getDimensionPixelSize(identifier);
        }
        return 0;
    }

    public static String Z() {
        Locale locale = Locale.getDefault();
        return locale != null ? locale.getCountry() : "";
    }

    public static int[] Z(View view) {
        if (!I(view)) {
            return new int[0];
        }
        int[] iArr = new int[2];
        view.getLocationInWindow(iArr);
        return iArr;
    }

    public static boolean a(Context context) {
        try {
            if (Build.VERSION.SDK_INT >= 26) {
                return context.getPackageManager().canRequestPackageInstalls();
            }
        } catch (Throwable th2) {
            ex.I(V, "canInstallPackage exception %s", th2.getClass().getSimpleName());
        }
        return true;
    }

    public static int b(Context context) {
        String str;
        String str2;
        if (!cl.Code(context).S()) {
            return 0;
        }
        try {
            return 1 - Settings.Secure.getInt(context.getContentResolver(), "pure_mode_state");
        } catch (Settings.SettingNotFoundException unused) {
            str = V;
            str2 = "get pureModeState error, setting not found.";
            ex.Z(str, str2);
            return 0;
        } catch (Throwable unused2) {
            str = V;
            str2 = "get pureModeState error.";
            ex.Z(str, str2);
            return 0;
        }
    }

    public static int c(Context context) {
        Display defaultDisplay;
        if (context != null) {
            WindowManager windowManager = (WindowManager) context.getSystemService("window");
            if (windowManager != null && (defaultDisplay = windowManager.getDefaultDisplay()) != null) {
                int rotation = defaultDisplay.getRotation();
                if (rotation == 1) {
                    return 0;
                }
                if (rotation == 2) {
                    return 9;
                }
                return rotation == 3 ? 8 : 1;
            }
            ex.Z(V, "Failed to get display orientation info.");
            if (context.getResources().getConfiguration().orientation == 2) {
                return 0;
            }
        }
        return 1;
    }

    public static boolean d(Context context) {
        if (Build.VERSION.SDK_INT >= 33) {
            return ao.Code(context, com.huawei.openalliance.ad.constant.w.cx);
        }
        return true;
    }

    public static int e(Context context) {
        try {
            int identifier = context.getResources().getIdentifier("hw_multiwindow_height_of_drag_bar", "dimen", "androidhwext");
            if (identifier > 0) {
                return context.getResources().getDimensionPixelSize(identifier);
            }
            return 0;
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("getMultiWindowDragBarHeight ", V, th2);
            return 0;
        }
    }

    public static boolean f(Context context) {
        return Build.VERSION.SDK_INT == 28 && h(context);
    }

    public static Activity g(Context context) {
        while (context instanceof ContextWrapper) {
            if (context instanceof Activity) {
                return (Activity) context;
            }
            context = ((ContextWrapper) context).getBaseContext();
        }
        return null;
    }

    public static boolean h(Context context) {
        return context != null && "#FF3F97E9".equalsIgnoreCase(i(context));
    }

    public static String i(Context context) {
        if (context == null) {
            return null;
        }
        try {
            int color = context.getResources().getColor(R.color.hiad_dark_mode_tag_color);
            StringBuffer stringBuffer = new StringBuffer("#");
            String hexString = Integer.toHexString(Color.alpha(color));
            String hexString2 = Integer.toHexString(Color.red(color));
            String hexString3 = Integer.toHexString(Color.green(color));
            String hexString4 = Integer.toHexString(Color.blue(color));
            String strV = V(hexString);
            String strV2 = V(hexString2);
            String strV3 = V(hexString3);
            String strV4 = V(hexString4);
            stringBuffer.append(strV);
            stringBuffer.append(strV2);
            stringBuffer.append(strV3);
            stringBuffer.append(strV4);
            ex.Code(V, " color=" + stringBuffer.toString());
            return stringBuffer.toString().toUpperCase(Locale.ENGLISH);
        } catch (Exception e10) {
            ex.V(V, "catch theme color exception:".concat(e10.getClass().getName()));
            return null;
        }
    }

    private static boolean j(Context context) {
        if (context == null) {
            return false;
        }
        if (Build.VERSION.SDK_INT >= 28) {
            int iB = d.b(context);
            ex.Code(V, "isGesture: %s", Integer.valueOf(iB));
            return iB == 0;
        }
        Resources resources = context.getResources();
        int identifier = resources.getIdentifier("config_showNavigationBar", "bool", "android");
        boolean z10 = identifier > 0 ? resources.getBoolean(identifier) : false;
        String strCode = Code("qemu.hw.mainkeys");
        if ("1".equals(strCode)) {
            return false;
        }
        if ("0".equals(strCode)) {
            return true;
        }
        return z10;
    }

    private static boolean k(Context context) {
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
        return i11 - displayMetrics2.widthPixels > 0 || i10 - displayMetrics2.heightPixels > 0;
    }
}
