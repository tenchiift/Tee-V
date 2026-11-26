package com.applovin.impl;

import android.content.Context;
import android.content.pm.PackageManager;
import android.graphics.Insets;
import android.graphics.Point;
import android.graphics.Rect;
import android.os.Build;
import android.os.StrictMode;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.RoundedCorner;
import android.view.WindowInsets;
import android.view.WindowManager;
import com.applovin.sdk.AppLovinSdkUtils;
import com.huawei.hms.ads.jsb.constant.Constant;
import j$.util.DesugarCollections;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public abstract class p0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final Map f7764a = DesugarCollections.synchronizedMap(new HashMap(4));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final Map f7765b = DesugarCollections.synchronizedMap(new HashMap(4));

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final Map f7766c = DesugarCollections.synchronizedMap(new HashMap(4));

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final Map f7767d = new HashMap(2);

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private int f7768a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f7769b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private int f7770c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private int f7771d;

        public a(int i10, int i11, int i12, int i13) {
            this.f7768a = i10;
            this.f7769b = i11;
            this.f7770c = i12;
            this.f7771d = i13;
        }

        public static a a(Insets insets) {
            return new a(insets.left, insets.top, insets.right, insets.bottom);
        }

        public int a() {
            return this.f7771d;
        }

        public boolean a(Object obj) {
            return obj instanceof a;
        }

        public int b() {
            return this.f7768a;
        }

        public int c() {
            return this.f7770c;
        }

        public int d() {
            return this.f7769b;
        }

        public Map e() {
            HashMap map = new HashMap();
            map.put("left", Integer.valueOf(this.f7768a));
            map.put(Constant.MAP_KEY_TOP, Integer.valueOf(this.f7769b));
            map.put("right", Integer.valueOf(this.f7770c));
            map.put("bottom", Integer.valueOf(this.f7771d));
            return map;
        }

        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof a)) {
                return false;
            }
            a aVar = (a) obj;
            return aVar.a(this) && b() == aVar.b() && d() == aVar.d() && c() == aVar.c() && a() == aVar.a();
        }

        public int hashCode() {
            return a() + ((c() + ((d() + ((b() + 59) * 59)) * 59)) * 59);
        }

        public String toString() {
            return "CompatibilityUtils.Insets(left=" + b() + ", top=" + d() + ", right=" + c() + ", bottom=" + a() + ")";
        }
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private int f7772a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f7773b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private int f7774c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private int f7775d;

        public static class a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            private int f7776a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            private int f7777b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            private int f7778c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            private int f7779d;

            public a a(int i10) {
                this.f7778c = i10;
                return this;
            }

            public b a() {
                return new b(this.f7776a, this.f7777b, this.f7778c, this.f7779d);
            }

            public a b(int i10) {
                this.f7779d = i10;
                return this;
            }

            public a c(int i10) {
                this.f7776a = i10;
                return this;
            }

            public a d(int i10) {
                this.f7777b = i10;
                return this;
            }

            public String toString() {
                StringBuilder sb2 = new StringBuilder("CompatibilityUtils.ScreenCornerRadii.ScreenCornerRadiiBuilder(topLeft=");
                sb2.append(this.f7776a);
                sb2.append(", topRight=");
                sb2.append(this.f7777b);
                sb2.append(", bottomLeft=");
                sb2.append(this.f7778c);
                sb2.append(", bottomRight=");
                return a0.g.c(sb2, this.f7779d, ")");
            }
        }

        public b(int i10, int i11, int i12, int i13) {
            this.f7772a = i10;
            this.f7773b = i11;
            this.f7774c = i12;
            this.f7775d = i13;
        }

        public int a() {
            return this.f7774c;
        }

        public boolean a(Object obj) {
            return obj instanceof b;
        }

        public int b() {
            return this.f7775d;
        }

        public int c() {
            return this.f7772a;
        }

        public int d() {
            return this.f7773b;
        }

        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof b)) {
                return false;
            }
            b bVar = (b) obj;
            return bVar.a(this) && c() == bVar.c() && d() == bVar.d() && a() == bVar.a() && b() == bVar.b();
        }

        public int hashCode() {
            return b() + ((a() + ((d() + ((c() + 59) * 59)) * 59)) * 59);
        }

        public String toString() {
            return "CompatibilityUtils.ScreenCornerRadii(topLeft=" + c() + ", topRight=" + d() + ", bottomLeft=" + a() + ", bottomRight=" + b() + ")";
        }
    }

    private static int a(int i10, Display display) {
        RoundedCorner roundedCorner = display.getRoundedCorner(i10);
        if (roundedCorner != null) {
            return roundedCorner.getRadius();
        }
        return -1;
    }

    public static Point a(Context context) {
        Display defaultDisplay = q7.f(context).getDefaultDisplay();
        DisplayMetrics displayMetrics = new DisplayMetrics();
        defaultDisplay.getMetrics(displayMetrics);
        return new Point(displayMetrics.widthPixels, displayMetrics.heightPixels);
    }

    public static a a(WindowInsets windowInsets, com.applovin.impl.sdk.l lVar) {
        if (lVar == null || !((Boolean) lVar.a(z4.J4)).booleanValue() || windowInsets == null || !b()) {
            return null;
        }
        Insets insetsIgnoringVisibility = windowInsets.getInsetsIgnoringVisibility(WindowInsets.Type.displayCutout());
        return new a(insetsIgnoringVisibility.left, insetsIgnoringVisibility.top, insetsIgnoringVisibility.right, insetsIgnoringVisibility.bottom);
    }

    public static b a(Context context, com.applovin.impl.sdk.l lVar) {
        WindowManager windowManagerF;
        if (((Boolean) lVar.a(z4.f9025e4)).booleanValue() && i() && (windowManagerF = q7.f(context)) != null) {
            try {
                Display defaultDisplay = windowManagerF.getDefaultDisplay();
                return new b.a().c(a(0, defaultDisplay)).d(a(1, defaultDisplay)).a(a(3, defaultDisplay)).b(a(2, defaultDisplay)).a();
            } catch (Throwable unused) {
            }
        }
        return null;
    }

    public static Map a(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        return (Map) f7764a.get(str);
    }

    public static void a() {
        try {
            StrictMode.setThreadPolicy(new StrictMode.ThreadPolicy.Builder().permitAll().build());
        } catch (Throwable unused) {
        }
    }

    public static void a(a aVar, String str) {
        if (aVar == null || TextUtils.isEmpty(str)) {
            return;
        }
        f7764a.put(str, aVar.e());
    }

    public static boolean a(String str, Context context) {
        return context.getPackageManager().checkPermission(str, context.getPackageName()) == 0;
    }

    public static Point b(Context context) {
        int orientation = AppLovinSdkUtils.getOrientation(context);
        com.applovin.impl.sdk.l lVar = com.applovin.impl.sdk.l.E0;
        boolean z10 = lVar == null || ((Boolean) lVar.a(z4.I6)).booleanValue();
        if (!c(context) || z10) {
            Map map = f7767d;
            if (map.containsKey(Integer.valueOf(orientation))) {
                return (Point) map.get(Integer.valueOf(orientation));
            }
        }
        Point point = new Point();
        point.x = 480;
        point.y = 320;
        WindowManager windowManagerF = q7.f(context);
        if (windowManagerF != null) {
            Display defaultDisplay = windowManagerF.getDefaultDisplay();
            if (b()) {
                Rect bounds = windowManagerF.getMaximumWindowMetrics().getBounds();
                point = new Point(bounds.width(), bounds.height());
            } else {
                defaultDisplay.getRealSize(point);
            }
        }
        f7767d.put(Integer.valueOf(orientation), point);
        return point;
    }

    public static a b(WindowInsets windowInsets, com.applovin.impl.sdk.l lVar) {
        if (lVar == null || !((Boolean) lVar.a(z4.J4)).booleanValue() || windowInsets == null || !b()) {
            return null;
        }
        return a.a(windowInsets.getInsetsIgnoringVisibility(WindowInsets.Type.navigationBars()));
    }

    public static Map b(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        return (Map) f7766c.get(str);
    }

    public static void b(a aVar, String str) {
        if (aVar == null || TextUtils.isEmpty(str)) {
            return;
        }
        f7766c.put(str, aVar.e());
    }

    public static boolean b() {
        return Build.VERSION.SDK_INT >= 30;
    }

    public static a c(WindowInsets windowInsets, com.applovin.impl.sdk.l lVar) {
        if (lVar == null || !((Boolean) lVar.a(z4.J4)).booleanValue() || windowInsets == null || !b()) {
            return null;
        }
        return a.a(windowInsets.getInsetsIgnoringVisibility(WindowInsets.Type.statusBars()));
    }

    public static Map c(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        return (Map) f7765b.get(str);
    }

    public static void c(a aVar, String str) {
        if (aVar == null || TextUtils.isEmpty(str)) {
            return;
        }
        f7765b.put(str, aVar.e());
    }

    public static boolean c() {
        return Build.VERSION.SDK_INT >= 35;
    }

    public static boolean c(Context context) {
        PackageManager packageManager = context.getPackageManager();
        return packageManager.hasSystemFeature("android.hardware.type.foldable") || packageManager.hasSystemFeature("android.hardware.sensor.hinge_angle");
    }

    public static boolean d() {
        return Build.VERSION.SDK_INT >= 24;
    }

    public static boolean e() {
        return Build.VERSION.SDK_INT >= 26;
    }

    public static boolean f() {
        return Build.VERSION.SDK_INT >= 28;
    }

    public static boolean g() {
        return Build.VERSION.SDK_INT >= 29;
    }

    public static boolean h() {
        return Build.VERSION.SDK_INT >= 33;
    }

    public static boolean i() {
        return Build.VERSION.SDK_INT >= 31;
    }
}
