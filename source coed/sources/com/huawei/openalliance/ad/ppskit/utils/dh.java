package com.huawei.openalliance.ad.ppskit.utils;

import android.annotation.TargetApi;
import android.app.Activity;
import android.app.ActivityManager;
import android.app.Application;
import android.app.KeyguardManager;
import android.app.UiModeManager;
import android.content.ContentResolver;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.database.Cursor;
import android.graphics.Color;
import android.graphics.Rect;
import android.media.AudioManager;
import android.net.Uri;
import android.os.Binder;
import android.os.Build;
import android.os.IBinder;
import android.os.PowerManager;
import android.os.SystemClock;
import android.provider.Settings;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.view.ContextThemeWrapper;
import android.view.Display;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.view.inputmethod.InputMethodManager;
import android.webkit.WebView;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.hihonor.android.telephony.HwTelephonyManager;
import com.hihonor.android.telephony.MSimTelephonyManager;
import com.huawei.android.app.ActivityManagerEx;
import com.huawei.featurelayer.sharedfeature.xrkit.sdk.remoteloader.XrKitFeatureFactory;
import com.huawei.openalliance.ad.ppskit.beans.inner.CountryCodeBean;
import com.huawei.openalliance.ad.ppskit.constant.em;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.jw;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.nz;
import com.unity3d.services.core.device.MimeTypes;
import java.io.File;
import java.io.IOException;
import java.lang.reflect.Field;
import java.util.List;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public abstract class dh {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f18614a = "zh";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f18615b = "zh-CN";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18616c = "SystemUtil";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f18617d = 27;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f18618e = 28;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f18619f = 21;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f18620g = "display_notch_status";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int f18621h = 0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final int f18622i = 4;
    private static final String j = "ro.tvlauncher.homevision.kidsmode";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final String f18623k = "kids_mode_is_open";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final String f18624l = "tv_disable_advertisement";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static final String f18625m = "true";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final int f18626n = 1;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static volatile String f18627o = null;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private static final String f18628p = "isVisible=true";

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static final String f18629q = "isVisible=false";

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private static final int f18630r = 10;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private static final String f18631s = "com.huawei.hwstartupguide";

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private static final String f18632t = "com.google.android.setupwizard";

    public static boolean A(Context context) {
        try {
            return "true".equalsIgnoreCase(Settings.System.getString(context.getContentResolver(), f18623k));
        } catch (RuntimeException e10) {
            androidx.appcompat.view.menu.r.h(e10, "isKidsModeOpened RuntimeException:", f18616c);
            return true;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("isKidsModeOpened Exception:", f18616c, th2);
            return true;
        }
    }

    public static boolean B(Context context) {
        try {
            return 1 == Settings.System.getInt(context.getContentResolver(), f18624l);
        } catch (RuntimeException e10) {
            androidx.appcompat.view.menu.r.h(e10, "isFreeOfAd RuntimeException:", f18616c);
            return false;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("isFreeOfAd Exception:", f18616c, th2);
            return false;
        }
    }

    public static boolean C(Context context) {
        try {
            return ((AudioManager) context.getSystemService(MimeTypes.BASE_TYPE_AUDIO)).isMusicActive();
        } catch (RuntimeException e10) {
            androidx.appcompat.view.menu.r.h(e10, "isMusicActive RuntimeException:", f18616c);
            return false;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("isMusicActive Exception:", f18616c, th2);
            return false;
        }
    }

    /* JADX WARN: Code duplicated, block: B:13:0x002d  */
    public static String D(Context context) {
        String str = "UNKNOWN";
        if (context == null) {
            return "UNKNOWN";
        }
        String strA = new CountryCodeBean(context).a();
        if (!ag.a(context).b()) {
            str = strA;
        } else if (com.huawei.openalliance.ad.ppskit.s.a(context).c()) {
            str = "CN";
        } else if (!strA.equalsIgnoreCase("CN")) {
            str = strA;
        }
        cp.a(context).k(str);
        return str;
    }

    public static String E(Context context) throws Throwable {
        if (context == null) {
            return "UNKNOWN";
        }
        String strD = D(context);
        String[] strArrA = a(context, context.getContentResolver());
        if (ad.a(strD, strArrA)) {
            return "CN";
        }
        if (ad.b(strD, strArrA)) {
            return "HK";
        }
        if (ad.c(strD, strArrA)) {
            return "EU";
        }
        if (ad.d(strD, strArrA)) {
            return "RU";
        }
        lw.c(f18616c, "getSiteCode error, countryCode %s not belong to any site.", strD);
        return "UNKNOWN";
    }

    public static String F(Context context) {
        cp cpVarA = cp.a(context);
        String strAl = cpVarA.al();
        if (!TextUtils.isEmpty(strAl)) {
            return strAl;
        }
        String strA = a("ro.product.manufacturer");
        if (TextUtils.isEmpty(strA)) {
            strA = Build.MANUFACTURER;
        }
        String upperCase = strA.toUpperCase(Locale.ENGLISH);
        cpVarA.P(upperCase);
        return upperCase;
    }

    public static String G(Context context) {
        cp cpVarA = cp.a(context);
        String strAh = cpVarA.ah();
        if (!TextUtils.isEmpty(strAh)) {
            return strAh;
        }
        String strA = a("ro.product.brand");
        if (TextUtils.isEmpty(strA)) {
            strA = Build.BOARD;
        }
        String upperCase = strA.toUpperCase(Locale.ENGLISH);
        cpVarA.L(upperCase);
        return upperCase;
    }

    public static String H(Context context) {
        cp cpVarA = cp.a(context);
        String strAk = cpVarA.ak();
        if (TextUtils.isEmpty(strAk)) {
            strAk = a("ro.product.model");
            if (TextUtils.isEmpty(strAk)) {
                strAk = Build.MODEL;
            }
            if (strAk != null) {
                strAk = strAk.toUpperCase(Locale.ENGLISH);
            }
            cpVarA.O(strAk);
        }
        return strAk;
    }

    public static int I(Context context) {
        try {
            return com.huawei.openalliance.ad.ppskit.u.a(context).i();
        } catch (Throwable th2) {
            lw.c(f18616c, "getCurUsedUserId %s", th2.getClass().getSimpleName());
            return com.huawei.openalliance.ad.ppskit.constant.aw.iU;
        }
    }

    public static int J(Context context) {
        Resources resources;
        Configuration configuration;
        if (context == null || (resources = context.getResources()) == null || (configuration = resources.getConfiguration()) == null) {
            return 1;
        }
        return configuration.orientation;
    }

    public static int K(Context context) {
        String str;
        if (!com.huawei.openalliance.ad.ppskit.s.a(context).l()) {
            return 0;
        }
        try {
            return 1 - Settings.Secure.getInt(context.getContentResolver(), "pure_mode_state");
        } catch (Settings.SettingNotFoundException unused) {
            str = "get pureModeState error, setting not found.";
            lw.d(f18616c, str);
            return 0;
        } catch (Throwable unused2) {
            str = "get pureModeState error.";
            lw.d(f18616c, str);
            return 0;
        }
    }

    public static int L(Context context) {
        try {
            int identifier = context.getResources().getIdentifier("hw_multiwindow_height_of_drag_bar", "dimen", "androidhwext");
            if (identifier > 0) {
                return context.getResources().getDimensionPixelSize(identifier);
            }
            return 0;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("getMultiWindowDragBarHeight ", f18616c, th2);
            return 0;
        }
    }

    public static int M(Context context) {
        Resources resources;
        int identifier;
        if (context != null && (identifier = (resources = context.getResources()).getIdentifier("navigation_bar_height", "dimen", "android")) > 0) {
            return resources.getDimensionPixelSize(identifier);
        }
        return 0;
    }

    public static boolean N(Context context) {
        int I;
        if (a(context, com.huawei.openalliance.ad.ppskit.constant.aw.kZ)) {
            I = I(context);
        } else {
            lw.a(f18616c, "no get user id permission");
            I = 0;
        }
        int iK = k();
        return I == -999 || iK == -999 || I == iK;
    }

    public static Activity O(Context context) {
        while (context instanceof ContextWrapper) {
            if (context instanceof Activity) {
                return (Activity) context;
            }
            context = ((ContextWrapper) context).getBaseContext();
        }
        return null;
    }

    public static void P(final Context context) {
        r.e(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.dh.3
            @Override // java.lang.Runnable
            public void run() {
                jw jwVarA = ConfigSpHandler.a(context);
                long jAN = jwVarA.aN();
                lw.a(dh.f18616c, "lastReadTime is %s", Long.valueOf(jAN));
                if (System.currentTimeMillis() - jAN < 86400000) {
                    lw.a(dh.f18616c, "query account info frequently");
                } else {
                    ac.a(context);
                    jwVarA.q(System.currentTimeMillis());
                }
            }
        });
    }

    public static boolean Q(Context context) {
        return cs.b(com.huawei.openalliance.ad.ppskit.constant.aw.kY) && XrKitFeatureFactory.isXrKitExist(context);
    }

    public static void R(Context context) {
        String str;
        if (context != null) {
            try {
                if (context instanceof Activity) {
                    Window window = ((Activity) context).getWindow();
                    if (window != null) {
                        window.getDecorView().setSystemUiVisibility((window.getDecorView().getSystemUiVisibility() & (-5)) | 7936);
                        return;
                    }
                    str = "window is null";
                } else {
                    str = "para err";
                }
            } catch (Throwable th2) {
                lw.c(f18616c, "showContentInNaviBar err: %s", th2.getClass().getSimpleName());
                return;
            }
        } else {
            str = "para err";
        }
        lw.b(f18616c, str);
    }

    public static boolean S(Context context) {
        try {
            return com.huawei.openalliance.ad.ppskit.u.a(context).b();
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("isInMultiWindowMode ", f18616c, th2);
            return false;
        }
    }

    private static String T(Context context) {
        String lowerCase = context.getResources().getConfiguration().locale.getCountry().toLowerCase(Locale.getDefault());
        lw.b(f18616c, " countryStr:" + lowerCase);
        return lowerCase;
    }

    private static String U(Context context) {
        String lowerCase = context.getResources().getConfiguration().locale.getLanguage().toLowerCase(Locale.getDefault());
        lw.b(f18616c, " languageStr:" + lowerCase);
        return lowerCase;
    }

    private static boolean V(Context context) {
        String str;
        boolean z10 = true;
        try {
            if (Settings.Global.getInt(context.getContentResolver(), "device_provisioned", 0) != 1) {
                z10 = false;
            }
            lw.b(f18616c, "isDeviceProvisioned: " + z10);
            return z10;
        } catch (RuntimeException unused) {
            str = "isDeviceProvisioned RuntimeException";
            lw.d(f18616c, str);
            return z10;
        } catch (Exception unused2) {
            str = "isDeviceProvisioned Exception";
            lw.d(f18616c, str);
            return z10;
        }
    }

    private static boolean W(Context context) {
        List<ResolveInfo> listQueryIntentActivities;
        try {
            Intent intent = new Intent("android.intent.action.MAIN").addCategory("android.intent.category.HOME").addCategory("android.intent.category.DEFAULT").setPackage(f18631s);
            PackageManager packageManager = context.getPackageManager();
            return (packageManager == null || (listQueryIntentActivities = packageManager.queryIntentActivities(intent, 0)) == null || listQueryIntentActivities.size() <= 0) ? false : true;
        } catch (Throwable th2) {
            a9.b.f("isOOBEActivityEnabled ", f18616c, th2);
            return false;
        }
    }

    private static boolean X(Context context) {
        List<ResolveInfo> listQueryIntentActivities;
        try {
            Intent intent = new Intent("android.intent.action.MAIN").addCategory("android.intent.category.HOME").addCategory("android.intent.category.DEFAULT").setPackage(f18632t);
            PackageManager packageManager = context.getPackageManager();
            return (packageManager == null || (listQueryIntentActivities = packageManager.queryIntentActivities(intent, 0)) == null || listQueryIntentActivities.size() <= 0) ? false : true;
        } catch (Throwable th2) {
            a9.b.f("isSetupWizardEnabled ", f18616c, th2);
            return false;
        }
    }

    private static boolean Y(Context context) {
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

    private static boolean Z(Context context) {
        if (context == null) {
            return false;
        }
        if (Build.VERSION.SDK_INT >= 28 && com.huawei.openalliance.ad.ppskit.s.b(context)) {
            int iQ = f.q(context);
            lw.a(f18616c, "isGesture: %s", Integer.valueOf(iQ));
            return iQ == 0;
        }
        Resources resources = context.getResources();
        int identifier = resources.getIdentifier("config_showNavigationBar", "bool", "android");
        boolean z10 = identifier > 0 ? resources.getBoolean(identifier) : false;
        String strA = a("qemu.hw.mainkeys");
        if ("1".equals(strA)) {
            return false;
        }
        if ("0".equals(strA)) {
            return true;
        }
        return z10;
    }

    public static int a(int i10, boolean z10) {
        return z10 ? i10 > 2 ? R.drawable.hiad_template_sound_off : a(false, z10) : i10 > 2 ? R.drawable.hiad_template_sound : a(false, z10);
    }

    public static int a(Context context, int i10) {
        return i10 == 0 ? f.n(context) : f.m(context);
    }

    public static int a(boolean z10) {
        return a(false, z10);
    }

    public static int a(boolean z10, boolean z11) {
        return z11 ? z10 ? R.drawable.hiad_linked_voice_off : R.drawable.hiad_video_mute : z10 ? R.drawable.hiad_linked_voice_on : R.drawable.hiad_video_unmute;
    }

    public static String a(Context context, int i10, int i11) {
        PackageManager packageManager;
        String nameForUid = "";
        if (context == null || (packageManager = context.getPackageManager()) == null) {
            return "";
        }
        try {
            nameForUid = packageManager.getNameForUid(i10);
            if (!TextUtils.isEmpty(nameForUid) && nameForUid.contains(":")) {
                lw.b(f18616c, "pkg=".concat(nameForUid));
                nameForUid = d(context, i11);
            }
            if (TextUtils.isEmpty(nameForUid)) {
                String[] packagesForUid = packageManager.getPackagesForUid(i10);
                if (!br.a(packagesForUid)) {
                    return packagesForUid[0];
                }
            }
            return nameForUid;
        } catch (Throwable unused) {
            lw.c(f18616c, "get name for uid error");
            return nameForUid;
        }
    }

    public static String a(String str) {
        Class<?> cls;
        try {
            if (Build.VERSION.SDK_INT >= 27) {
                try {
                    cls = Class.forName(f.d() ? "com.hihonor.android.os.SystemPropertiesEx" : "com.huawei.android.os.SystemPropertiesEx");
                } catch (ClassNotFoundException unused) {
                    cls = Class.forName("android.os.SystemProperties");
                }
            } else {
                cls = Class.forName("android.os.SystemProperties");
            }
            return (String) cls.getMethod("get", String.class).invoke(cls, str);
        } catch (RuntimeException e10) {
            androidx.appcompat.view.menu.r.h(e10, "getSystemProperties RuntimeException:", f18616c);
            return null;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("getSystemProperties Exception:", f18616c, th2);
            return null;
        }
    }

    public static void a(Activity activity) {
        if (activity == null) {
            return;
        }
        if (ah.e() || com.huawei.openalliance.ad.ppskit.s.h(activity.getApplicationContext())) {
            activity.getWindow().addFlags(67108864);
            return;
        }
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, ay.a(activity));
        layoutParams.addRule(10, -1);
        RelativeLayout relativeLayout = new RelativeLayout(activity);
        relativeLayout.setBackgroundColor(activity.getResources().getColor(R.color.hiad_emui_color_subbg));
        ((ViewGroup) activity.getWindow().getDecorView()).addView(relativeLayout, layoutParams);
    }

    public static void a(Activity activity, int i10) {
        if (activity == null) {
            return;
        }
        try {
            activity.setRequestedOrientation(i10);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("set Requested Orientation Exception: ", f18616c, th2);
        }
    }

    public static void a(Activity activity, Context context) {
        int i10 = Build.VERSION.SDK_INT;
        if (context == null || activity == null) {
            lw.c(f18616c, "para is null");
            return;
        }
        Activity activityO = O(context);
        if (activityO == null) {
            lw.c(f18616c, "parent activity is null");
            return;
        }
        Window window = activityO.getWindow();
        Window window2 = activity.getWindow();
        if (window == null || window2 == null) {
            lw.c(f18616c, "window is null");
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
            lw.c(f18616c, "decorView is null");
        } else {
            decorView2.setSystemUiVisibility(decorView.getSystemUiVisibility());
        }
    }

    public static void a(Activity activity, final com.huawei.openalliance.ad.ppskit.views.n nVar) {
        if (activity == null || !com.huawei.openalliance.ad.ppskit.s.b(activity)) {
            return;
        }
        Window window = activity.getWindow();
        if (window == null) {
            lw.c(f18616c, "get safe padding, window is null");
            return;
        }
        try {
            final com.huawei.openalliance.ad.ppskit.al alVarA = com.huawei.openalliance.ad.ppskit.u.a(activity);
            alVarA.a(window.getAttributes());
            window.getDecorView().setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: com.huawei.openalliance.ad.ppskit.utils.dh.2
                @Override // android.view.View.OnApplyWindowInsetsListener
                public WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                    com.huawei.openalliance.ad.ppskit.views.n nVar2;
                    try {
                        Rect rectA = alVarA.a(windowInsets);
                        if (lw.a()) {
                            lw.a(dh.f18616c, "got safe padding: %s", Integer.valueOf(rectA == null ? 0 : rectA.right));
                        }
                        if (rectA != null && (nVar2 = nVar) != null) {
                            nVar2.a(rectA.right);
                            return windowInsets;
                        }
                    } catch (NoSuchMethodError unused) {
                        lw.c(dh.f18616c, "getRingScreenSafePadding NoSuchMethodError getDisplaySideRegion");
                    } catch (Throwable th2) {
                        androidx.appcompat.widget.q.e("getRingScreenSafePadding error:", dh.f18616c, th2);
                    }
                    return windowInsets;
                }
            });
        } catch (Throwable th2) {
            lw.c(f18616c, "getSafePadding ex: %s", th2.getClass().getSimpleName());
        }
    }

    public static void a(Context context, Intent intent) {
        if (context == null || intent == null) {
            return;
        }
        try {
            intent.setClipData(com.huawei.openalliance.ad.ppskit.constant.aw.ko);
            context.startActivity(intent);
        } catch (Throwable unused) {
            lw.c(f18616c, "start activity error");
        }
    }

    public static void a(Context context, String str, String str2) {
        try {
            Intent intent = new Intent();
            intent.addFlags(268435456);
            intent.setPackage(str2);
            intent.setData(Uri.parse(str));
            intent.setClipData(com.huawei.openalliance.ad.ppskit.constant.aw.ko);
            context.startActivity(intent);
        } catch (Throwable th2) {
            lw.c(f18616c, "open activity by deeplink error, %s", th2.getClass().getSimpleName());
        }
    }

    public static void a(final View view, Activity activity) {
        String str;
        if (activity == null) {
            str = "has no activity";
        } else if (!com.huawei.openalliance.ad.ppskit.s.b(activity)) {
            str = "not huawei phone";
        } else if (view == null) {
            str = "has no rootview";
        } else {
            Window window = activity.getWindow();
            if (window != null) {
                try {
                    final com.huawei.openalliance.ad.ppskit.al alVarA = com.huawei.openalliance.ad.ppskit.u.a(activity);
                    alVarA.a(window.getAttributes());
                    window.getDecorView().setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: com.huawei.openalliance.ad.ppskit.utils.dh.1
                        @Override // android.view.View.OnApplyWindowInsetsListener
                        public WindowInsets onApplyWindowInsets(View view2, WindowInsets windowInsets) {
                            View view3;
                            try {
                                Rect rectA = alVarA.a(windowInsets);
                                if (rectA != null && (view3 = view) != null) {
                                    view3.setPadding(rectA.left, view3.getPaddingTop(), rectA.right, view.getPaddingBottom());
                                    return windowInsets;
                                }
                            } catch (NoSuchMethodError unused) {
                                lw.c(dh.f18616c, "initOnApplyWindowInsets NoSuchMethodError getDisplaySideRegion");
                            } catch (Throwable th2) {
                                androidx.appcompat.widget.q.e("initOnApplyWindowInsets error:", dh.f18616c, th2);
                            }
                            return windowInsets;
                        }
                    });
                    return;
                } catch (NoSuchMethodError unused) {
                    lw.c(f18616c, "adaptRingScreen NoSuchMethodError setDisplaySideMode");
                    return;
                } catch (Throwable th2) {
                    androidx.appcompat.widget.q.e("adaptRingScreen error:", f18616c, th2);
                    return;
                }
            }
            str = "has no window";
        }
        lw.c(f18616c, str);
    }

    public static void a(ImageView imageView) {
        if (imageView == null) {
            return;
        }
        imageView.setScaleX(c() ? -1.0f : 1.0f);
    }

    public static boolean a() {
        String strA = a(CountryCodeBean.LOCALE_REGION_COUNTRYSYSTEMPROP);
        if (!TextUtils.isEmpty(strA)) {
            return "cn".equalsIgnoreCase(strA);
        }
        String strA2 = a(CountryCodeBean.LOCALE_COUNTRYSYSTEMPROP);
        if (!TextUtils.isEmpty(strA2)) {
            return strA2.toLowerCase(Locale.ENGLISH).contains("cn");
        }
        String strB = b();
        if (TextUtils.isEmpty(strB)) {
            return false;
        }
        return "cn".equalsIgnoreCase(strB);
    }

    public static boolean a(int i10) {
        return 1 == i10 || 9 == i10;
    }

    public static boolean a(int i10, int i11, int i12, int i13, int i14) {
        return Math.abs(i10 - i12) > i14 || Math.abs(i11 - i13) > i14;
    }

    public static boolean a(Context context) {
        return !p(context) && a();
    }

    public static boolean a(Context context, String str) {
        lw.a(f18616c, "checkPermissions context=%s permission=%s", context, str);
        return cm.a(context, str);
    }

    public static int[] a(View view) {
        int[] iArr = new int[2];
        if (view != null) {
            view.getLocationOnScreen(iArr);
        }
        return iArr;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static int[] a(nz nzVar) {
        return a(nzVar instanceof View ? (View) nzVar : null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v1 */
    /* JADX WARN: Type inference failed for: r3v2, types: [android.database.Cursor] */
    public static String[] a(Context context, ContentResolver contentResolver) throws Throwable {
        Throwable th2;
        Exception exc;
        Cursor cursorQuery;
        ?? r10 = 0;
        if (context != null) {
            try {
                if (contentResolver != null) {
                    try {
                        cursorQuery = contentResolver.query(f(context, com.huawei.openalliance.ad.ppskit.constant.cy.f14663o), null, null, null, null);
                        if (cursorQuery != null) {
                            try {
                                if (cursorQuery.moveToFirst()) {
                                    String[] strArr = {cursorQuery.getString(cursorQuery.getColumnIndexOrThrow(com.huawei.openalliance.ad.ppskit.constant.cu.aD)), cursorQuery.getString(cursorQuery.getColumnIndexOrThrow(com.huawei.openalliance.ad.ppskit.constant.cu.aE)), cursorQuery.getString(cursorQuery.getColumnIndexOrThrow(com.huawei.openalliance.ad.ppskit.constant.cu.aF)), cursorQuery.getString(cursorQuery.getColumnIndexOrThrow(com.huawei.openalliance.ad.ppskit.constant.cu.aG))};
                                    cursorQuery.close();
                                    return strArr;
                                }
                            } catch (IllegalArgumentException unused) {
                                lw.c(f18616c, "getSiteCountryRel IllegalArgumentException");
                                if (cursorQuery != null) {
                                }
                                return null;
                            } catch (Exception e10) {
                                exc = e10;
                                lw.c(f18616c, "getSiteCountryRel ".concat(exc.getClass().getSimpleName()));
                                if (cursorQuery != null) {
                                }
                                return null;
                            }
                        }
                        if (cursorQuery != null) {
                            cursorQuery.close();
                        }
                    } catch (IllegalArgumentException unused2) {
                        cursorQuery = null;
                    } catch (Exception e11) {
                        exc = e11;
                        cursorQuery = null;
                    } catch (Throwable th3) {
                        th2 = th3;
                        if (r10 == 0) {
                            throw th2;
                        }
                        r10.close();
                        throw th2;
                    }
                    return null;
                }
            } catch (Throwable th4) {
                th2 = th4;
                r10 = context;
            }
        }
        return null;
    }

    private static int aa(Context context) {
        if (context == null) {
            return 1;
        }
        Object systemService = context.getSystemService("uimode");
        if (systemService instanceof UiModeManager) {
            return ((UiModeManager) systemService).getNightMode();
        }
        return 1;
    }

    public static int b(Context context, int i10) {
        return i10 == 0 ? f.m(context) : f.n(context);
    }

    public static String b() {
        Locale locale = Locale.getDefault();
        return locale != null ? locale.getCountry() : "";
    }

    public static String b(int i10) {
        try {
            String line1NumberFromImpu = f.d() ? HwTelephonyManager.getDefault().getLine1NumberFromImpu(i10) : android.telephony.HwTelephonyManager.getDefault().getLine1NumberFromImpu(i10);
            if (de.a(line1NumberFromImpu)) {
                lw.b(f18616c, "get hpn err,id = " + i10);
            }
            return line1NumberFromImpu;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("get hpn err: ", f18616c, th2);
            return "";
        }
    }

    public static String b(Activity activity) {
        Object objA;
        lw.b(f18616c, "begin getCallerAppPackageName:");
        try {
            Class[] clsArr = {IBinder.class};
            Object[] objArr = {cs.a(activity, "getActivityToken", (Class<?>[]) null, (Object[]) null)};
            if (Build.VERSION.SDK_INT >= 28) {
                Class<?> cls = Class.forName("android.app.ActivityManager");
                objA = cs.a(cls.getMethod("getService", null).invoke(cls, null), "getLaunchedFromUid", (Class<?>[]) clsArr, objArr);
            } else {
                Class<?> cls2 = Class.forName("android.app.ActivityManagerNative");
                objA = cs.a(cls2.getMethod("getDefault", null).invoke(cls2, null), "getLaunchedFromUid", (Class<?>[]) clsArr, objArr);
            }
            int iIntValue = ((Integer) objA).intValue();
            lw.a(f18616c, "callingUid is : %s", Integer.valueOf(iIntValue));
            String[] packagesForUid = activity.getPackageManager().getPackagesForUid(iIntValue);
            if (packagesForUid == null || packagesForUid.length <= 0) {
                lw.c(f18616c, "cannot getPackageName");
                return null;
            }
            String str = packagesForUid[0];
            lw.a(f18616c, "packageName is : %s", str);
            return str;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("getPackageName error : ", f18616c, th2);
            return null;
        }
    }

    public static boolean b(Context context) {
        return ConfigSpHandler.a(context).d() > 0;
    }

    public static boolean b(Context context, Intent intent) {
        try {
            return !br.a(context.getPackageManager().queryIntentActivities(intent, 0));
        } catch (Throwable th2) {
            lw.c(f18616c, "isIntentAvailable: %s", th2.getClass().getSimpleName());
            return false;
        }
    }

    public static boolean b(Context context, String str) {
        if (!p(context) || c(context, str)) {
            return o(context) || ag.a(context).b() || ah.C(context);
        }
        lw.b(f18616c, "sub user and local statement not exists.");
        return false;
    }

    public static boolean b(View view) {
        return view != null && view.getVisibility() == 0;
    }

    public static boolean b(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        try {
            Class.forName(str);
            return true;
        } catch (Throwable unused) {
            lw.d(f18616c, "check available error:" + str);
            return false;
        }
    }

    public static int c(String str) {
        try {
            if (!de.a(str)) {
                String[] strArrSplit = str.split("\\.");
                if (strArrSplit.length >= 4) {
                    return Integer.parseInt(strArrSplit[2]);
                }
                lw.d(f18616c, "sdkVersion is wrong, please check it!");
                return 0;
            }
        } catch (Throwable th2) {
            lw.d(f18616c, "get sdkVersion filed, %s", th2.getClass().getSimpleName());
        }
        return 0;
    }

    public static String c(Context context) {
        StringBuilder sb2;
        String upperCase;
        if (context == null) {
            return "";
        }
        try {
            if (TextUtils.isEmpty(e(context))) {
                sb2 = new StringBuilder();
                sb2.append(U(context));
                sb2.append(com.huawei.openalliance.ad.ppskit.constant.aw.ky);
                upperCase = T(context).toUpperCase(Locale.getDefault());
            } else {
                sb2 = new StringBuilder();
                sb2.append(U(context));
                sb2.append(com.huawei.openalliance.ad.ppskit.constant.aw.ky);
                sb2.append(e(context));
                sb2.append(com.huawei.openalliance.ad.ppskit.constant.aw.ky);
                upperCase = T(context).toUpperCase(Locale.getDefault());
            }
            sb2.append(upperCase);
            return sb2.toString();
        } catch (Throwable unused) {
            lw.c(f18616c, " getLanguageCode error");
            return "";
        }
    }

    public static String c(Context context, int i10) {
        try {
            String line1Number = f.d() ? MSimTelephonyManager.from(context).getLine1Number(i10) : android.telephony.MSimTelephonyManager.from(context).getLine1Number(i10);
            if (de.a(line1Number)) {
                lw.b(f18616c, "get mpn err,id = " + i10);
            }
            return line1Number;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("get mpn err", f18616c, th2);
            return "";
        }
    }

    public static void c(Activity activity) {
        String str;
        if (activity == null) {
            return;
        }
        try {
            Object objD = cs.d("com.huawei.android.dynamicfeature.plugin.language.LanguagePlugin");
            if (objD == null) {
                str = "cannot get languagePlugin.";
            } else {
                cs.a(objD, "activityInit", (Class<?>[]) new Class[]{Activity.class}, new Object[]{activity});
                str = "reload lang when screen changed.";
            }
            lw.b(f18616c, str);
        } catch (Throwable unused) {
            lw.b(f18616c, "reload lang error.");
        }
    }

    public static boolean c() {
        return TextUtils.getLayoutDirectionFromLocale(Locale.getDefault()) == 1;
    }

    public static boolean c(Context context, String str) {
        try {
            try {
                context.getAssets().open(str);
                return true;
            } catch (IOException unused) {
                lw.b(f18616c, "%s is not in assets", str);
                return false;
            }
        } catch (Throwable unused2) {
            return false;
        }
    }

    public static int[] c(View view) {
        if (!b(view)) {
            return new int[0];
        }
        int[] iArr = new int[2];
        view.getLocationInWindow(iArr);
        return iArr;
    }

    public static String d() {
        if (!TextUtils.isEmpty(f18627o)) {
            return f18627o;
        }
        f18627o = n();
        return f18627o;
    }

    public static String d(Context context) {
        if (context == null) {
            return "";
        }
        try {
            if (TextUtils.isEmpty(e(context))) {
                return U(context);
            }
            return U(context) + com.huawei.openalliance.ad.ppskit.constant.aw.ky + e(context);
        } catch (Throwable unused) {
            lw.c(f18616c, " getLanguageCodeWithoutCountry error");
            return "";
        }
    }

    private static String d(Context context, int i10) {
        List<ActivityManager.RunningAppProcessInfo> runningAppProcesses;
        String[] strArr;
        if (ay.b(context) && (runningAppProcesses = ((ActivityManager) context.getSystemService("activity")).getRunningAppProcesses()) != null && runningAppProcesses.size() > 0) {
            for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : runningAppProcesses) {
                if (runningAppProcessInfo.pid == i10 && (strArr = runningAppProcessInfo.pkgList) != null && strArr.length > 0) {
                    return strArr[0];
                }
            }
        }
        return null;
    }

    private static String d(String str) {
        if (TextUtils.isEmpty(str)) {
            return "";
        }
        return str.length() == 1 ? "0".concat(str) : str;
    }

    public static boolean d(Activity activity) {
        try {
            return Build.VERSION.SDK_INT >= 24 && activity != null && ActivityManagerEx.getActivityWindowMode(activity) == 102;
        } catch (Throwable unused) {
            lw.c(f18616c, "isFreedomWindowMode error");
            return false;
        }
    }

    public static boolean d(Context context, String str) {
        if (context == null) {
            return false;
        }
        return !e(context, str);
    }

    public static int[] d(View view) {
        return !b(view) ? new int[0] : new int[]{view.getMeasuredWidth(), view.getMeasuredHeight()};
    }

    public static Activity e(View view) {
        if (view == null) {
            return null;
        }
        return O(view.getContext());
    }

    public static String e() {
        return n();
    }

    public static String e(Context context) {
        return context.getResources().getConfiguration().locale.getScript();
    }

    public static boolean e(Context context, String str) {
        if (context == null) {
            return false;
        }
        try {
            List<ActivityManager.RunningTaskInfo> runningTasks = ((ActivityManager) context.getSystemService("activity")).getRunningTasks(10);
            if (runningTasks == null || runningTasks.size() <= 0) {
                return false;
            }
            ActivityManager.RunningTaskInfo runningTaskInfo = runningTasks.get(0);
            boolean zEquals = runningTaskInfo.topActivity.getPackageName().equals(str);
            if (!zEquals) {
                return false;
            }
            String string = runningTaskInfo.toString();
            if (string.contains(f18628p)) {
                return true;
            }
            if (string.contains(f18629q)) {
                return false;
            }
            return zEquals;
        } catch (Throwable th2) {
            lw.c(f18616c, "judge Foreground err, %s", th2.getClass().getSimpleName());
            return false;
        }
    }

    public static Uri f(Context context, String str) {
        StringBuilder sb2;
        if (ah.z(context) || !ay.b(context)) {
            sb2 = o(context) ? new StringBuilder("content://com.huawei.hwid.oobe.pps.oaid") : new StringBuilder("content://com.huawei.hwid.pps.oaid");
        } else {
            sb2 = o(context) ? new StringBuilder("content://com.huawei.hms.contentprovider/com.huawei.hwid.oobe.pps.oaid") : new StringBuilder("content://com.huawei.hms.contentprovider/com.huawei.hwid.pps.oaid");
        }
        sb2.append(str);
        return Uri.parse(sb2.toString());
    }

    public static String f() {
        int iLastIndexOf;
        String strA = a(CountryCodeBean.LOCALE_REGION_COUNTRYSYSTEMPROP);
        if (!TextUtils.isEmpty(strA)) {
            return strA;
        }
        String strA2 = a(CountryCodeBean.LOCALE_COUNTRYSYSTEMPROP);
        if (!TextUtils.isEmpty(strA2) && (iLastIndexOf = strA2.lastIndexOf(com.huawei.openalliance.ad.ppskit.constant.aw.ky)) != -1) {
            return strA2.substring(iLastIndexOf + 1);
        }
        String strB = b();
        return !TextUtils.isEmpty(strB) ? strB : "";
    }

    public static String f(Context context) {
        if (context.getPackageManager() != null) {
            return a(context, Binder.getCallingUid(), Binder.getCallingPid());
        }
        lw.c(f18616c, "pm is null");
        return "";
    }

    public static long g(Context context, String str) {
        File databasePath = context.getDatabasePath(str);
        if (databasePath == null) {
            return 0L;
        }
        long length = databasePath.length();
        lw.a(f18616c, "db path:%s size:%s", dp.a(ao.g(databasePath)), Long.valueOf(length));
        return length;
    }

    public static Context g(Context context) {
        try {
            int identifier = context.getResources().getIdentifier("androidhwext:style/Theme.Emui", null, null);
            return identifier > 0 ? new ContextThemeWrapper(context, identifier) : context;
        } catch (RuntimeException unused) {
            lw.c(f18616c, "getEMUIAppContext exception");
            return context;
        }
    }

    public static boolean g() {
        return Build.VERSION.SDK_INT >= 28;
    }

    public static boolean h() {
        try {
            Class<?> cls = Class.forName(f.d() ? "com.hihonor.android.os.SystemPropertiesEx" : "com.huawei.android.os.SystemPropertiesEx");
            return ((Boolean) cls.getMethod("getBoolean", String.class, Boolean.class).invoke(cls, j, Boolean.TRUE)).booleanValue();
        } catch (RuntimeException e10) {
            androidx.appcompat.view.menu.r.h(e10, "isSupportKidsMode RuntimeException:", f18616c);
            return true;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("isSupportKidsMode Exception:", f18616c, th2);
            return true;
        }
    }

    public static boolean h(Context context) {
        PowerManager powerManager;
        if (context == null || (powerManager = (PowerManager) context.getSystemService("power")) == null) {
            return true;
        }
        try {
            return powerManager.isInteractive();
        } catch (Exception unused) {
            lw.c(f18616c, "isScreenInteractive has exception");
            return true;
        }
    }

    public static int i() {
        return R.drawable.hiad_opendevice_arrow_hm;
    }

    public static boolean i(Context context) {
        KeyguardManager keyguardManager;
        if (context == null || (keyguardManager = (KeyguardManager) context.getSystemService("keyguard")) == null) {
            return false;
        }
        return keyguardManager.inKeyguardRestrictedInputMode();
    }

    public static long j() {
        try {
            return SystemClock.elapsedRealtimeNanos() / 1000;
        } catch (Throwable th2) {
            lw.b(f18616c, "elapsedRealtimeMillis ".concat(th2.getClass().getSimpleName()));
            return 0L;
        }
    }

    public static boolean j(Context context) {
        return l(context);
    }

    public static int k() {
        try {
            Class<?> cls = Class.forName("android.os.UserHandle");
            return ((Integer) cls.getDeclaredMethod("myUserId", null).invoke(cls, null)).intValue();
        } catch (Throwable th2) {
            lw.c(f18616c, "getCurProcessUserId %s", th2.getClass().getSimpleName());
            return com.huawei.openalliance.ad.ppskit.constant.aw.iU;
        }
    }

    public static String k(Context context) {
        String str;
        if (context == null) {
            str = "getLocalCountry context is null";
        } else {
            TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService(em.f14837a);
            if (telephonyManager != null) {
                String simCountryIso = telephonyManager.getSimCountryIso();
                return TextUtils.isEmpty(simCountryIso) ? "" : simCountryIso.toUpperCase(Locale.ENGLISH);
            }
            str = "getLocalCountry tm is null";
        }
        lw.b(f18616c, str);
        return "";
    }

    public static boolean l() {
        return c() && !"ur".equalsIgnoreCase(Locale.getDefault().getLanguage());
    }

    public static boolean l(Context context) {
        String strE = e();
        lw.b(f18616c, "process: " + strE);
        return TextUtils.equals(strE, com.huawei.openalliance.ad.ppskit.constant.aw.cZ) || TextUtils.equals(strE, com.huawei.openalliance.ad.ppskit.constant.aw.f14263db) || TextUtils.equals(strE, com.huawei.openalliance.ad.ppskit.constant.aw.f14262da);
    }

    public static boolean m() {
        return Build.VERSION.SDK_INT < 24;
    }

    public static boolean m(Context context) {
        String strE = e();
        lw.b(f18616c, "process: " + strE);
        return TextUtils.equals(strE, com.huawei.openalliance.ad.ppskit.constant.aw.f14267df) || TextUtils.equals(strE, com.huawei.openalliance.ad.ppskit.constant.aw.f14269dh) || TextUtils.equals(strE, com.huawei.openalliance.ad.ppskit.constant.aw.f14268dg);
    }

    private static String n() {
        if (Build.VERSION.SDK_INT >= 28) {
            return Application.getProcessName();
        }
        try {
            return (String) Class.forName("android.app.ActivityThread").getDeclaredMethod("currentProcessName", null).invoke(null, null);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("get pro name ", f18616c, th2);
            return "";
        }
    }

    @TargetApi(28)
    public static void n(Context context) {
        String str;
        if (Build.VERSION.SDK_INT >= 28) {
            String strE = e();
            lw.b(f18616c, "setWebDataDir processName: " + strE);
            try {
                if (TextUtils.isEmpty(strE) || n.c(context).equals(strE)) {
                    return;
                }
                WebView.setDataDirectorySuffix(strE);
            } catch (IllegalStateException unused) {
                str = "setDataDirectorySuffix already initialized";
                lw.d(f18616c, str);
            } catch (Exception unused2) {
                str = "setDataDirectorySuffix Exception";
                lw.d(f18616c, str);
            }
        }
    }

    public static boolean o(Context context) {
        if (com.huawei.openalliance.ad.ppskit.s.a(context).c()) {
            return !V(context) || W(context);
        }
        return !V(context) || W(context) || X(context);
    }

    public static boolean p(Context context) {
        try {
            if (!a(context, com.huawei.openalliance.ad.ppskit.constant.aw.kZ)) {
                lw.a(f18616c, "no get user id permission");
                return false;
            }
            int I = I(context);
            int iK = k();
            lw.b(f18616c, "userIdEx: %s, processUserId: %s", Integer.valueOf(I), Integer.valueOf(iK));
            if (-999 == I) {
                I = iK;
            }
            return (-999 == I || I == 0) ? false : true;
        } catch (Throwable unused) {
            lw.c(f18616c, "get is sub user exception.");
            return false;
        }
    }

    public static int q(Context context) {
        Resources resources;
        int identifier;
        if (context != null && (identifier = (resources = context.getResources()).getIdentifier("navigation_bar_height", "dimen", "android")) > 0 && Z(context) && Y(context)) {
            return resources.getDimensionPixelSize(identifier);
        }
        return 0;
    }

    public static void r(Context context) {
        lw.b(f18616c, "open network setting.");
        Intent intent = new Intent("android.settings.WIFI_SETTINGS");
        intent.setFlags(268435456);
        if (n.a(context, intent, (String) null)) {
            a(context, intent);
        } else {
            a(context, com.huawei.openalliance.ad.ppskit.constant.aw.jA, com.huawei.openalliance.ad.ppskit.constant.aw.jB);
        }
    }

    public static boolean s(Context context) {
        return (Build.VERSION.SDK_INT > 28 && aa(context) == 2) || u(context);
    }

    public static String t(Context context) {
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
            String strD = d(hexString);
            String strD2 = d(hexString2);
            String strD3 = d(hexString3);
            String strD4 = d(hexString4);
            stringBuffer.append(strD);
            stringBuffer.append(strD2);
            stringBuffer.append(strD3);
            stringBuffer.append(strD4);
            lw.a(f18616c, " color=%s", stringBuffer.toString());
            return stringBuffer.toString().toUpperCase(Locale.ENGLISH);
        } catch (Exception e10) {
            lw.b(f18616c, "catch theme color exception:".concat(e10.getClass().getName()));
            return null;
        }
    }

    public static boolean u(Context context) {
        return context != null && "#FF3F97E9".equalsIgnoreCase(t(context));
    }

    public static boolean v(Context context) {
        String simpleName;
        String str;
        int i10;
        try {
            i10 = Settings.Secure.getInt(context.getContentResolver(), f18620g);
        } catch (Settings.SettingNotFoundException e10) {
            simpleName = e10.getClass().getSimpleName();
            str = "isNotchEnable error:";
            lw.b(f18616c, str.concat(simpleName));
            i10 = 0;
        } catch (Throwable th2) {
            simpleName = th2.getClass().getSimpleName();
            str = "isNotchEnable Throwable:";
            lw.b(f18616c, str.concat(simpleName));
            i10 = 0;
        }
        return i10 == 0;
    }

    public static int w(Context context) {
        Resources resources;
        if (context == null || (resources = context.getResources()) == null) {
            return 120;
        }
        return resources.getDimensionPixelOffset(R.dimen.hiad_splash_left_notch_default_px);
    }

    public static void x(Context context) {
        String str;
        if (context == null) {
            str = "context is null";
        } else {
            lw.a(f18616c, "fix InputMethodManagerLeak");
            InputMethodManager inputMethodManager = (InputMethodManager) context.getSystemService("input_method");
            if (inputMethodManager != null) {
                String[] strArr = {"mCurRootView", "mServedView", "mNextServedView"};
                for (int i10 = 0; i10 < 3; i10++) {
                    try {
                        Field declaredField = inputMethodManager.getClass().getDeclaredField(strArr[i10]);
                        if (!declaredField.isAccessible()) {
                            lw.a(f18616c, "field is not accessible");
                            declaredField.setAccessible(true);
                        }
                        Object obj = declaredField.get(inputMethodManager);
                        if (obj != null && (obj instanceof View)) {
                            if (((View) obj).getContext() != context) {
                                return;
                            } else {
                                declaredField.set(inputMethodManager, null);
                            }
                        }
                    } catch (Throwable th2) {
                        androidx.appcompat.widget.q.e("clear impurt method error:", f18616c, th2);
                    }
                }
                return;
            }
            str = "inputMethodManager is null";
        }
        lw.a(f18616c, str);
    }

    public static int y(Context context) {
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
            lw.d(f18616c, "Failed to get display orientation info.");
            if (context.getResources().getConfiguration().orientation == 2) {
                return 0;
            }
        }
        return 1;
    }

    public static boolean z(Context context) {
        return a(y(context));
    }
}
