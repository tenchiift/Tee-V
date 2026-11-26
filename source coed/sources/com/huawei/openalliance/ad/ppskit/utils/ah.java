package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.database.Cursor;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.wifi.WifiConfiguration;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.provider.Settings;
import android.system.Os;
import android.system.StructTimespec;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import com.applovin.sdk.AppLovinEventTypes;
import com.ctc.wstx.cfg.InputConfigFlags;
import com.huawei.openalliance.ad.ppskit.activity.SafeIntent;
import com.huawei.openalliance.ad.ppskit.beans.metadata.InnerPackageInfo;
import com.huawei.openalliance.ad.ppskit.constant.fi;
import com.huawei.openalliance.ad.ppskit.constant.fs;
import com.huawei.openalliance.ad.ppskit.fc;
import com.huawei.openalliance.ad.ppskit.kz;
import com.huawei.openalliance.ad.ppskit.lb;
import com.huawei.openalliance.ad.ppskit.lw;
import java.io.BufferedReader;
import java.io.Closeable;
import java.io.File;
import java.io.FileFilter;
import java.io.FileInputStream;
import java.io.FileReader;
import java.io.InputStreamReader;
import java.io.Reader;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes3.dex */
public class ah {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18174a = "DeviceUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18175b = "/sys/devices/system/cpu/";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18176c = "cpu[0-9]";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f18177d = "/sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_max_freq";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f18178e = "/proc/sys/kernel/random/boot_id";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f18179f = "/data/data";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f18180g = ".";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f18181h = "UTF-8";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f18182i = "/proc/meminfo";
    private static final long j = 3000;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final String f18183k = "KIT_GROY_DeviceUtil";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final String f18184l = "KIT_MAGNET_DeviceUtil";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static final String f18185m = "KIT_ACCELER_DeviceUtil";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final String f18186n = "KIT_BARO_DeviceUtil";

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static final float f18187o = 1.5f;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private static final int f18188p = 1;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static final int f18189q = 2;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private static final int f18190r = 6;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private static final String f18191s = "huanglong.product.type.tv";

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private static final String f18192t = "com.huawei.hardware.screen.type.eink";
    private static final String u = "yyyy-MM-dd HH:mm:ss";

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private static final String f18193v = "com.huawei.android.util.SystemInfo";

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private static final String f18194w = "getDeviceRam";

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private static final String f18195x = "true";

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private static final int f18196y = 1000;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private static final int f18197z = 2;

    public class a implements FileFilter {
        @Override // java.io.FileFilter
        public boolean accept(File file) {
            return Pattern.matches(ah.f18176c, file.getName());
        }
    }

    public static class b implements SensorEventListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private SensorManager f18245a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private cp f18246b;

        public b(SensorManager sensorManager, cp cpVar) {
            this.f18245a = sensorManager;
            this.f18246b = cpVar;
        }

        @Override // android.hardware.SensorEventListener
        public void onAccuracyChanged(Sensor sensor, int i10) {
        }

        @Override // android.hardware.SensorEventListener
        public void onSensorChanged(SensorEvent sensorEvent) {
            if (sensorEvent.sensor.getType() == 4) {
                float[] fArr = sensorEvent.values;
                this.f18246b.w(de.a(Float.valueOf(fArr[0])) + "," + de.a(Float.valueOf(fArr[1])) + "," + de.a(Float.valueOf(fArr[2])));
                this.f18245a.unregisterListener(this);
                by.a(ah.f18183k);
            }
            if (sensorEvent.sensor.getType() == 1) {
                float[] fArr2 = sensorEvent.values;
                this.f18246b.x(de.a(Float.valueOf(fArr2[0])) + "," + de.a(Float.valueOf(fArr2[1])) + "," + de.a(Float.valueOf(fArr2[2])));
                this.f18245a.unregisterListener(this);
                by.a(ah.f18185m);
            }
            if (sensorEvent.sensor.getType() == 2) {
                float[] fArr3 = sensorEvent.values;
                this.f18246b.y(de.a(Float.valueOf(fArr3[0])) + "," + de.a(Float.valueOf(fArr3[1])) + "," + de.a(Float.valueOf(fArr3[2])));
                this.f18245a.unregisterListener(this);
                by.a(ah.f18184l);
            }
            if (sensorEvent.sensor.getType() == 6) {
                this.f18246b.z(de.a(Float.valueOf(sensorEvent.values[0])));
                this.f18245a.unregisterListener(this);
                by.a(ah.f18186n);
            }
        }
    }

    public static int A(Context context) {
        cp cpVarA = cp.a(context);
        if (cpVarA.O() != null) {
            return cpVarA.O().intValue();
        }
        int iC = ag.a(context).c();
        cpVarA.a(iC);
        return iC;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String A(Context context, cp cpVar) {
        final SensorManager sensorManager = (SensorManager) context.getSystemService("sensor");
        Sensor defaultSensor = sensorManager.getDefaultSensor(1);
        if (defaultSensor == null) {
            return null;
        }
        final b bVar = new b(sensorManager, cpVar);
        sensorManager.registerListener(bVar, defaultSensor, 3);
        by.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.3
            @Override // java.lang.Runnable
            public void run() {
                sensorManager.unregisterListener(bVar);
            }
        }, f18185m, j);
        return cpVar.B();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String B(Context context, cp cpVar) {
        final SensorManager sensorManager = (SensorManager) context.getSystemService("sensor");
        Sensor defaultSensor = sensorManager.getDefaultSensor(2);
        if (defaultSensor == null) {
            return null;
        }
        final b bVar = new b(sensorManager, cpVar);
        sensorManager.registerListener(bVar, defaultSensor, 3);
        by.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.5
            @Override // java.lang.Runnable
            public void run() {
                sensorManager.unregisterListener(bVar);
            }
        }, f18184l, j);
        return cpVar.C();
    }

    public static boolean B(Context context) {
        boolean z10;
        cp cpVarA = cp.a(context);
        try {
            if (cpVarA.U() != null) {
                return cpVarA.U().booleanValue();
            }
            boolean z11 = ((SensorManager) context.getSystemService("sensor")).getDefaultSensor(1) != null;
            try {
                cpVarA.b(Boolean.valueOf(z11));
                return z11;
            } catch (Throwable th2) {
                z10 = z11;
                th = th2;
                lw.c(f18174a, "getHasAccAndRotate err: %s", th.getClass().getSimpleName());
                return z10;
            }
        } catch (Throwable th3) {
            th = th3;
            z10 = true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String C(Context context, cp cpVar) {
        final SensorManager sensorManager = (SensorManager) context.getSystemService("sensor");
        Sensor defaultSensor = sensorManager.getDefaultSensor(6);
        if (defaultSensor == null) {
            return null;
        }
        final b bVar = new b(sensorManager, cpVar);
        sensorManager.registerListener(bVar, defaultSensor, 3);
        by.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.7
            @Override // java.lang.Runnable
            public void run() {
                sensorManager.unregisterListener(bVar);
            }
        }, f18186n, j);
        return cpVar.D();
    }

    public static boolean C(Context context) {
        if (context == null) {
            return false;
        }
        try {
            return com.huawei.openalliance.ad.ppskit.u.a(context).j();
        } catch (Throwable th2) {
            lw.c(f18174a, "isEinkDevice exception: %s", th2.getClass().getSimpleName());
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String D(Context context, cp cpVar) {
        SafeIntent safeIntent = new SafeIntent(context.registerReceiver(null, new IntentFilter("android.intent.action.BATTERY_CHANGED")));
        int intExtra = safeIntent.getIntExtra(AppLovinEventTypes.USER_COMPLETED_LEVEL, -1);
        int intExtra2 = safeIntent.getIntExtra("scale", -1);
        String strA = (intExtra == -1 || intExtra2 == -1) ? "NOT_FOUND" : de.a(Integer.valueOf((int) ((intExtra / intExtra2) * 100.0f)));
        cpVar.A(strA);
        return strA;
    }

    public static boolean D(Context context) {
        PackageManager packageManager = context.getPackageManager();
        if (packageManager != null) {
            return packageManager.hasSystemFeature(f18191s);
        }
        lw.d(f18174a, "packageManager is null.");
        return false;
    }

    private static long E(Context context) {
        long jM = com.huawei.openalliance.ad.ppskit.s.d(context) ? m() : 0L;
        return jM <= 0 ? n() : jM;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String E(Context context, cp cpVar) {
        int intExtra = new SafeIntent(context.registerReceiver(null, new IntentFilter("android.intent.action.BATTERY_CHANGED"))).getIntExtra("status", 1);
        String strA = intExtra == -1 ? "NOT_FOUND" : de.a(Integer.valueOf(intExtra));
        cpVar.B(strA);
        return strA;
    }

    private static long F(Context context) {
        String strB = db.b(context);
        if (TextUtils.isEmpty(strB)) {
            return 0L;
        }
        return ao.f(strB).longValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean F(Context context, cp cpVar) {
        String property = System.getProperty("http.proxyPort");
        String property2 = System.getProperty("http.proxyHost");
        if (property == null) {
            property = "-1";
        }
        boolean z10 = (TextUtils.isEmpty(property2) || Integer.parseInt(property) == -1) ? false : true;
        cpVar.c(Boolean.valueOf(z10));
        return z10;
    }

    private static boolean G(Context context) {
        if (context == null) {
            return false;
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add("android.permission.ACCESS_FINE_LOCATION");
        arrayList.add("android.permission.ACCESS_COARSE_LOCATION");
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            if (!cm.a(context, (String) obj)) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean G(Context context, cp cpVar) {
        boolean z10 = Settings.Secure.getInt(context.getContentResolver(), "adb_enabled", 0) > 0;
        cpVar.d(Boolean.valueOf(z10));
        return z10;
    }

    private static boolean H(Context context) {
        String str;
        if (context == null) {
            str = "loc_tag isGpsSwitchOpen Context is null";
        } else {
            try {
                int i10 = Settings.Secure.getInt(context.getContentResolver(), "location_mode");
                lw.b(f18174a, "loc_tag isGpsSwitchOpen locationMode is " + i10);
                return i10 == 3;
            } catch (Settings.SettingNotFoundException unused) {
                str = "loc_tag isGpsSwitchOpen SettingNotFoundException";
            }
        }
        lw.d(f18174a, str);
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean H(Context context, cp cpVar) {
        SafeIntent safeIntent = new SafeIntent(context.registerReceiver(null, new IntentFilter("android.intent.action.BATTERY_CHANGED")));
        int intExtra = safeIntent.getIntExtra("status", -1);
        boolean z10 = (intExtra == 2 || intExtra == 5) && (safeIntent.getIntExtra("plugged", -1) == 2);
        cpVar.e(Boolean.valueOf(z10));
        return z10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Boolean I(Context context, cp cpVar) {
        boolean zA = n.a(context, com.huawei.openalliance.ad.ppskit.constant.aw.kK);
        cpVar.e(zA);
        return Boolean.valueOf(zA);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Boolean J(Context context, cp cpVar) {
        try {
            lb lbVarA = kz.a(context).a(fc.f15700w, "", String.class, true);
            if (lbVarA != null && 200 == lbVarA.b()) {
                lw.b(f18174a, "query child mode success");
                String str = (String) lbVarA.a();
                if (de.a(str)) {
                    return Boolean.FALSE;
                }
                boolean z10 = Boolean.parseBoolean(str);
                cpVar.f(z10);
                return Boolean.valueOf(z10);
            }
        } catch (Throwable th2) {
            lw.c(f18174a, "query child mode err: %s", th2.getClass().getSimpleName());
        }
        return Boolean.FALSE;
    }

    public static String a(Context context) {
        if (ay.b(context)) {
            return com.huawei.openalliance.ad.ppskit.handlers.ao.a(context).a();
        }
        return null;
    }

    public static String a(final Context context, long j10) {
        final cp cpVarA = cp.a(context);
        String strQ = cpVarA.q();
        if (TextUtils.isEmpty(strQ)) {
            strQ = a(context, cpVarA);
        } else if (dl.a("getWifi", j10)) {
            r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.12
                @Override // java.lang.Runnable
                public void run() {
                    ah.a(context, cpVarA);
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strQ)) {
            return null;
        }
        return strQ;
    }

    public static String a(Context context, cp cpVar) {
        String str = null;
        try {
            WifiInfo wifiInfoB = du.b(context);
            if (Build.VERSION.SDK_INT >= 29) {
                if (!G(context)) {
                    lw.a(f18174a, "get wifi name has no location permission ");
                    return "NOT_FOUND";
                }
                if (wifiInfoB != null) {
                    String ssid = wifiInfoB.getSSID();
                    if (!ssid.equals("<unknown ssid>")) {
                        str = ssid;
                    }
                }
            } else if (wifiInfoB != null) {
                int networkId = wifiInfoB.getNetworkId();
                List<WifiConfiguration> configuredNetworks = ((WifiManager) context.getApplicationContext().getSystemService("wifi")).getConfiguredNetworks();
                if (!br.a(configuredNetworks)) {
                    for (WifiConfiguration wifiConfiguration : configuredNetworks) {
                        if (wifiConfiguration != null && wifiConfiguration.networkId == networkId) {
                            String str2 = wifiConfiguration.SSID;
                            if (!str2.replace("\"", "").equals("<unknown ssid>")) {
                                str = str2;
                            }
                        }
                    }
                }
            }
            String strReplace = !TextUtils.isEmpty(str) ? str.replace("\"", "") : "NOT_FOUND";
            cpVar.m(strReplace);
            return strReplace;
        } catch (Throwable th2) {
            lw.c(f18174a, "getWifi exception: %s", th2.getClass().getSimpleName());
            return null;
        }
    }

    public static String a(Context context, String str) {
        return de.k(ay.c(context, str) ? com.huawei.openalliance.ad.ppskit.handlers.af.a(context).aC(str) : com.huawei.openalliance.ad.ppskit.t.a(context).a());
    }

    private static String a(cp cpVar) {
        String strA = dh.a("ro.product.cpu.abi");
        if (TextUtils.isEmpty(strA)) {
            strA = dh.a("ro.product.cpu.abilist64");
        }
        if (TextUtils.isEmpty(strA)) {
            strA = "NOT_FOUND";
        }
        cpVar.o(strA);
        return strA;
    }

    public static String a(String str) {
        try {
            Class<?> cls = Class.forName("android.os.SystemProperties");
            return (String) cls.getDeclaredMethod("get", String.class).invoke(cls, str);
        } catch (Throwable unused) {
            lw.d(f18174a, "An throwable occurred while reading: " + str);
            return "";
        }
    }

    public static boolean a() {
        return Build.VERSION.SDK_INT >= 24;
    }

    public static boolean a(final Context context, long j10, final String str) {
        final cp cpVarA = cp.a(context);
        if (cpVarA.Z() == null) {
            return b(context, cpVarA, str);
        }
        boolean zBooleanValue = cpVarA.Z().booleanValue();
        if (dl.a("getEmulator", j10)) {
            r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.14
                @Override // java.lang.Runnable
                public void run() {
                    ah.b(context, cpVarA, str);
                }
            });
        }
        return zBooleanValue;
    }

    public static String b(Context context) {
        if (!com.huawei.openalliance.ad.ppskit.handlers.af.a(context).c() || dh.o(context)) {
            lw.b(f18174a, "not enable user info or oobe, skip udid.");
            return "";
        }
        cp cpVarA = cp.a(context);
        String strQ = cpVarA.Q();
        if (TextUtils.isEmpty(strQ)) {
            return r(context, cpVarA);
        }
        lw.b(f18174a, "use cached udid");
        if ("NOT_FOUND".equalsIgnoreCase(strQ)) {
            return null;
        }
        return strQ;
    }

    public static String b(final Context context, long j10) {
        final cp cpVarA = cp.a(context);
        String strAi = cpVarA.ai();
        if (TextUtils.isEmpty(strAi)) {
            strAi = b(context, cpVarA);
        } else if (dl.a("getWifiLevel", j10)) {
            r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.17
                @Override // java.lang.Runnable
                public void run() {
                    ah.b(context, cpVarA);
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strAi)) {
            return null;
        }
        return strAi;
    }

    public static String b(Context context, cp cpVar) {
        try {
            WifiInfo wifiInfoB = du.b(context);
            if (Build.VERSION.SDK_INT >= 29 && !G(context)) {
                lw.a(f18174a, "get wifi level has no location permission ");
                return "NOT_FOUND";
            }
            String string = wifiInfoB != null ? Integer.toString(wifiInfoB.getRssi()) : null;
            cpVar.M(string);
            return string;
        } catch (Throwable th2) {
            lw.c(f18174a, "getWifiLevel exception: %s", th2.getClass().getSimpleName());
            return null;
        }
    }

    public static String b(Context context, String str) {
        try {
            PackageManager packageManager = context.getApplicationContext().getPackageManager();
            if (packageManager == null) {
                return null;
            }
            PackageInfo packageInfo = packageManager.getPackageInfo(str, 128);
            return Build.VERSION.SDK_INT >= 28 ? String.valueOf(packageInfo.getLongVersionCode()) : String.valueOf(packageInfo.versionCode);
        } catch (Throwable unused) {
            lw.c(f18174a, "fail to get appVerCode");
            return null;
        }
    }

    private static String b(cp cpVar) {
        String strA;
        try {
            strA = de.a(Integer.valueOf(new File(f18175b).listFiles(new a()).length));
        } catch (Throwable unused) {
            lw.d(f18174a, "get CpuCoreCnt exception");
            strA = null;
        }
        if (strA == null) {
            strA = "NOT_FOUND";
        }
        cpVar.p(strA);
        return strA;
    }

    public static boolean b() {
        return bb.a.f18358a >= 16 || bb.a.f18359b >= 33;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean b(Context context, cp cpVar, String str) {
        boolean z10;
        boolean z11;
        ArrayList arrayList = new ArrayList();
        arrayList.add("/system/lib/libc_malloc_debug_qemu.so");
        arrayList.add("/sys/qemu_trace");
        arrayList.add("/system/bin/qemu-props");
        arrayList.add("/dev/socket/genyd");
        arrayList.add("/dev/socket/baseband_genyd");
        arrayList.add("/dev/socket/qemud");
        arrayList.add("/dev/qemu_pipe");
        int size = arrayList.size();
        int i10 = 0;
        int i11 = 0;
        while (true) {
            z10 = true;
            if (i11 >= size) {
                z11 = false;
                break;
            }
            Object obj = arrayList.get(i11);
            i11++;
            if (new File((String) obj).exists()) {
                z11 = true;
                break;
            }
        }
        String strBE = com.huawei.openalliance.ad.ppskit.handlers.af.a(context).bE(str);
        if (TextUtils.isEmpty(strBE)) {
            z10 = z11;
        } else {
            String[] strArrSplit = strBE.split(",");
            int length = strArrSplit.length;
            while (true) {
                if (i10 >= length) {
                    break;
                }
                if (!new File(strArrSplit[i10]).exists()) {
                    i10++;
                }
            }
            z10 = z11;
        }
        cpVar.f(Boolean.valueOf(z10));
        return z10;
    }

    public static String c() {
        return bb.a("ro.build.version.emui", "");
    }

    public static String c(Context context) {
        String strE = com.huawei.openalliance.ad.ppskit.s.a(context).e();
        lw.b(f18174a, "getHMVerion, ver= %s", strE);
        if (TextUtils.isEmpty(strE)) {
            return null;
        }
        return strE;
    }

    public static String c(final Context context, long j10) {
        final cp cpVarA = cp.a(context);
        String strR = cpVarA.r();
        if (TextUtils.isEmpty(strR)) {
            return s(context, cpVarA);
        }
        if (!TextUtils.equals("NOT_FOUND", strR)) {
            return strR;
        }
        if (!dl.a("getPdtName", j10)) {
            return null;
        }
        r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.18
            @Override // java.lang.Runnable
            public void run() {
                ah.s(context, cpVarA);
            }
        });
        return null;
    }

    private static String c(cp cpVar) {
        FileReader fileReader;
        BufferedReader bufferedReader;
        String strTrim = null;
        try {
            fileReader = new FileReader(f18177d);
            try {
                bufferedReader = new BufferedReader(fileReader);
                try {
                    String line = bufferedReader.readLine();
                    if (!TextUtils.isEmpty(line)) {
                        strTrim = line.trim();
                    }
                } catch (Throwable th2) {
                    th = th2;
                    try {
                        lw.d(f18174a, "get CpuSpeed:".concat(th.getClass().getSimpleName()));
                    } catch (Throwable th3) {
                        dd.a(fileReader);
                        dd.a(bufferedReader);
                        throw th3;
                    }
                }
            } catch (Throwable th4) {
                th = th4;
                bufferedReader = null;
            }
        } catch (Throwable th5) {
            th = th5;
            fileReader = null;
            bufferedReader = null;
        }
        dd.a(fileReader);
        dd.a(bufferedReader);
        String strA = "NOT_FOUND";
        if (!TextUtils.isEmpty(strTrim)) {
            try {
                strA = de.a(Float.valueOf(Float.valueOf(strTrim).floatValue() / 1000000.0f));
            } catch (NumberFormatException unused) {
                lw.d(f18174a, "getCpuSpeed toInteger NumberFormatException");
            }
        }
        cpVar.q(strA);
        return strA;
    }

    public static Long d(final Context context, long j10) {
        final cp cpVarA = cp.a(context);
        String strV = cpVarA.v();
        if (TextUtils.isEmpty(strV)) {
            strV = t(context, cpVarA);
        } else if (TextUtils.equals("NOT_FOUND", strV)) {
            if (dl.a("getTotalMem", j10)) {
                r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.19
                    @Override // java.lang.Runnable
                    public void run() {
                        ah.t(context, cpVarA);
                    }
                });
            }
            strV = null;
        }
        return de.h(strV);
    }

    public static String d() {
        return bb.a("ro.build.version.magic", "");
    }

    public static boolean d(Context context) {
        if (context != null) {
            return 32 == (context.getResources().getConfiguration().uiMode & 48);
        }
        lw.b(f18174a, "context should not be null!");
        return false;
    }

    public static Long e(final Context context, long j10) {
        final cp cpVarA = cp.a(context);
        String strW = cpVarA.w();
        if (TextUtils.isEmpty(strW)) {
            strW = v(context, cpVarA);
        } else if (dl.a("getFreeSto", j10)) {
            r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.20
                @Override // java.lang.Runnable
                public void run() {
                    ah.v(context, cpVarA);
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strW)) {
            strW = null;
        }
        return de.h(strW);
    }

    public static boolean e() {
        return bb.a.f18358a >= 21 || bb.a.f18359b >= 33;
    }

    public static boolean e(Context context) {
        NetworkInfo activeNetworkInfo;
        ConnectivityManager connectivityManager = (ConnectivityManager) context.getApplicationContext().getSystemService("connectivity");
        return connectivityManager != null && (activeNetworkInfo = connectivityManager.getActiveNetworkInfo()) != null && activeNetworkInfo.isConnected() && activeNetworkInfo.getState() == NetworkInfo.State.CONNECTED;
    }

    public static Context f(Context context) {
        return a() ? context.createDeviceProtectedStorageContext() : context;
    }

    public static Long f(final Context context, long j10) {
        final cp cpVarA = cp.a(context);
        String strAj = cpVarA.aj();
        if (TextUtils.isEmpty(strAj)) {
            strAj = w(context, cpVarA);
        } else if (dl.a("getFreeSdcard", j10)) {
            r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.21
                @Override // java.lang.Runnable
                public void run() {
                    ah.w(context, cpVarA);
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strAj)) {
            strAj = null;
        }
        return de.h(strAj);
    }

    public static boolean f() {
        return bb.a.f18358a <= 8;
    }

    public static String g() {
        String strA = dh.a("ro.product.model");
        return TextUtils.isEmpty(strA) ? Build.MODEL : strA;
    }

    public static String g(final Context context, long j10) {
        final cp cpVarA = cp.a(context);
        String strA = cpVarA.A();
        if (TextUtils.isEmpty(strA)) {
            strA = z(context, cpVarA);
        } else if (dl.a("getGyro", j10)) {
            r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.22
                @Override // java.lang.Runnable
                public void run() {
                    ah.z(context, cpVarA);
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strA)) {
            return null;
        }
        return strA;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x001f A[Catch: all -> 0x0029, TryCatch #2 {all -> 0x0029, blocks: (B:8:0x0011, B:11:0x0019, B:13:0x001f, B:16:0x002d, B:19:0x0038, B:21:0x0050, B:31:0x0085, B:34:0x0091, B:40:0x00a2, B:43:0x00a7, B:44:0x00aa, B:25:0x0058, B:27:0x0069, B:29:0x006f, B:33:0x0089, B:37:0x0097, B:39:0x009d), top: B:54:0x0011, inners: #0, #1 }] */
    public static boolean g(Context context) {
        int i10;
        if (context == null || ag.a(context).b()) {
            return false;
        }
        try {
            if ((bb.a.f18358a >= 23 || com.huawei.openalliance.ad.ppskit.s.e(context)) && !com.huawei.openalliance.ad.ppskit.s.a(context).c()) {
                Intent intent = new Intent("com.huawei.settings.intent.action.SERVICE_AUTH_STATE");
                intent.setPackage("com.android.settings");
                List<ResolveInfo> listQueryIntentContentProviders = context.getPackageManager().queryIntentContentProviders(intent, InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID);
                if (listQueryIntentContentProviders != null && listQueryIntentContentProviders.size() != 0) {
                    try {
                        Cursor cursorQuery = context.getContentResolver().query(fs.D, null, com.huawei.openalliance.ad.ppskit.constant.aw.eB, null, null);
                        if (cursorQuery == null || !cursorQuery.moveToFirst()) {
                            lw.d(f18174a, "cursor is null");
                        } else {
                            if (!Boolean.FALSE.toString().equalsIgnoreCase(cursorQuery.getString(cursorQuery.getColumnIndexOrThrow("isNeedAuth")))) {
                                i10 = Settings.Secure.getInt(context.getContentResolver(), com.huawei.openalliance.ad.ppskit.constant.aw.eo, 0);
                                dd.a(cursorQuery);
                            }
                        }
                        dd.a(cursorQuery);
                        return false;
                    } catch (Throwable unused) {
                        try {
                            lw.d(f18174a, "get switch status meets exception");
                            return false;
                        } finally {
                            dd.a((Closeable) null);
                        }
                    }
                }
                i10 = Settings.Secure.getInt(context.getContentResolver(), com.huawei.openalliance.ad.ppskit.constant.aw.eo, 0);
            } else {
                i10 = Settings.Secure.getInt(context.getContentResolver(), com.huawei.openalliance.ad.ppskit.constant.aw.eo, 0);
            }
            return i10 == 1;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("get location switch encounter exception: ", f18174a, th2);
            return false;
        }
    }

    public static String h() {
        String strA = dh.a("ro.build.huawei.display.id");
        return TextUtils.isEmpty(strA) ? Build.DISPLAY : strA;
    }

    public static String h(final Context context, long j10) {
        final cp cpVarA = cp.a(context);
        String strB = cpVarA.B();
        if (TextUtils.isEmpty(strB)) {
            strB = A(context, cpVarA);
        } else if (dl.a("getAcceler", j10)) {
            r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.2
                @Override // java.lang.Runnable
                public void run() {
                    ah.A(context, cpVarA);
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strB)) {
            return null;
        }
        return strB;
    }

    public static boolean h(final Context context) {
        final cp cpVarA = cp.a(context);
        boolean zG = cpVarA.G();
        r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.1
            @Override // java.lang.Runnable
            public void run() {
                cpVarA.c(ah.g(context));
            }
        });
        return zG;
    }

    public static String i() {
        return Locale.getDefault().getLanguage();
    }

    public static String i(Context context) {
        return da.a(g() + b(context));
    }

    public static String i(final Context context, long j10) {
        final cp cpVarA = cp.a(context);
        String strC = cpVarA.C();
        if (TextUtils.isEmpty(strC)) {
            strC = B(context, cpVarA);
        } else if (dl.a("getMagnet", j10)) {
            r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.4
                @Override // java.lang.Runnable
                public void run() {
                    ah.B(context, cpVarA);
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strC)) {
            return null;
        }
        return strC;
    }

    public static String j(final Context context, long j10) {
        final cp cpVarA = cp.a(context);
        String strD = cpVarA.D();
        if (TextUtils.isEmpty(strD)) {
            strD = C(context, cpVarA);
        } else if (dl.a("getBaro", j10)) {
            r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.6
                @Override // java.lang.Runnable
                public void run() {
                    ah.C(context, cpVarA);
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strD)) {
            return null;
        }
        return strD;
    }

    public static List<String> j() {
        ArrayList arrayList = new ArrayList();
        try {
            HashSet hashSet = new HashSet();
            lw.a(f18174a, "Install List size: %s", Integer.valueOf(hashSet.size()));
            if (br.a(hashSet)) {
                return arrayList;
            }
            ArrayList arrayList2 = new ArrayList();
            try {
                Iterator it = hashSet.iterator();
                while (it.hasNext()) {
                    arrayList2.add(((InnerPackageInfo) it.next()).a());
                }
                return arrayList2;
            } catch (Throwable unused) {
                arrayList = arrayList2;
            }
        } catch (Throwable unused2) {
        }
        lw.c(f18174a, "get Install List Exception");
        return arrayList;
    }

    public static boolean j(Context context) {
        return l(context) || k(context);
    }

    public static Integer k(final Context context, long j10) {
        final cp cpVarA = cp.a(context);
        String strE = cpVarA.E();
        if (TextUtils.isEmpty(strE)) {
            strE = D(context, cpVarA);
        } else if (dl.a("getBattery", j10)) {
            r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.8
                @Override // java.lang.Runnable
                public void run() {
                    ah.D(context, cpVarA);
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strE)) {
            strE = null;
        }
        return de.f(strE);
    }

    public static String k() {
        InputStreamReader inputStreamReader;
        BufferedReader bufferedReader;
        Object th2;
        FileInputStream fileInputStream;
        String strTrim = "";
        try {
            fileInputStream = new FileInputStream(f18178e);
            try {
                inputStreamReader = new InputStreamReader(fileInputStream, "UTF-8");
                try {
                    bufferedReader = new BufferedReader(inputStreamReader);
                    try {
                        String line = bufferedReader.readLine();
                        if (!TextUtils.isEmpty(line)) {
                            strTrim = line.trim();
                        }
                    } catch (Throwable th3) {
                        th2 = th3;
                        try {
                            lw.d(f18174a, "get boot mark exception: %s", th2.getClass().getSimpleName());
                        } finally {
                            dd.a(bufferedReader);
                            dd.a(inputStreamReader);
                            dd.a((Closeable) fileInputStream);
                        }
                    }
                } catch (Throwable th4) {
                    bufferedReader = null;
                    th2 = th4;
                }
            } catch (Throwable th5) {
                bufferedReader = null;
                th2 = th5;
                inputStreamReader = null;
            }
        } catch (Throwable th6) {
            inputStreamReader = null;
            bufferedReader = null;
            th2 = th6;
            fileInputStream = null;
        }
        return strTrim;
    }

    public static boolean k(Context context) {
        return "0".equalsIgnoreCase(ag.a(context).a());
    }

    public static Integer l(final Context context, long j10) {
        final cp cpVarA = cp.a(context);
        String strF = cpVarA.F();
        if (TextUtils.isEmpty(strF)) {
            strF = E(context, cpVarA);
        } else if (dl.a("getCharging", j10)) {
            r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.9
                @Override // java.lang.Runnable
                public void run() {
                    ah.E(context, cpVarA);
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strF)) {
            strF = null;
        }
        return de.f(strF);
    }

    public static String l() {
        if (Build.VERSION.SDK_INT < 27) {
            return "";
        }
        try {
            StructTimespec structTimespec = Os.stat(f18179f).st_atim;
            long j10 = structTimespec.tv_nsec;
            return structTimespec.tv_sec + f18180g + j10;
        } catch (Throwable th2) {
            lw.d(f18174a, "get update mark exception: %s", th2.getClass().getSimpleName());
            return "";
        }
    }

    public static boolean l(Context context) {
        return "1".equalsIgnoreCase(ag.a(context).a());
    }

    private static long m() {
        try {
            if ("true".equals(dh.a(fi.f14966c))) {
                return 6442450944L;
            }
            Class<?> cls = Class.forName(f18193v);
            return Long.parseLong((String) cls.getMethod(f18194w, null).invoke(cls, null)) * 1024;
        } catch (Throwable th2) {
            lw.d(f18174a, "getDeviceRamForHw: %s", th2.getClass().getSimpleName());
            return 0L;
        }
    }

    public static boolean m(Context context) {
        try {
            return com.huawei.openalliance.ad.ppskit.u.a(context).d();
        } catch (Throwable th2) {
            lw.c(f18174a, "isFoldablePhone exception: %s", th2.getClass().getSimpleName());
            return false;
        }
    }

    public static boolean m(final Context context, long j10) {
        final cp cpVarA = cp.a(context);
        if (cpVarA.W() == null) {
            return F(context, cpVarA);
        }
        boolean zBooleanValue = cpVarA.W().booleanValue();
        if (dl.a("getProxy", j10)) {
            r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.10
                @Override // java.lang.Runnable
                public void run() {
                    ah.F(context, cpVarA);
                }
            });
        }
        return zBooleanValue;
    }

    private static long n() {
        FileInputStream fileInputStream;
        BufferedReader bufferedReader;
        Object th2;
        Reader inputStreamReader;
        try {
            File file = new File("/proc/meminfo");
            if (!file.exists()) {
                dd.a((Closeable) null);
                dd.a((Closeable) null);
                dd.a((Closeable) null);
                return 0L;
            }
            fileInputStream = new FileInputStream(file);
            try {
                inputStreamReader = new InputStreamReader(fileInputStream, "UTF-8");
                try {
                    bufferedReader = new BufferedReader(inputStreamReader);
                    try {
                        String line = bufferedReader.readLine();
                        if (de.a(line)) {
                            dd.a(bufferedReader);
                            dd.a(inputStreamReader);
                            dd.a((Closeable) fileInputStream);
                            return 0L;
                        }
                        String[] strArrSplit = line.split("\\s+");
                        if (strArrSplit.length < 2) {
                            dd.a(bufferedReader);
                            dd.a(inputStreamReader);
                            dd.a((Closeable) fileInputStream);
                            return 0L;
                        }
                        long j10 = Long.parseLong(strArrSplit[1]) * 1024;
                        dd.a(bufferedReader);
                        dd.a(inputStreamReader);
                        dd.a((Closeable) fileInputStream);
                        return j10;
                    } catch (Throwable th3) {
                        th2 = th3;
                    }
                } catch (Throwable th4) {
                    bufferedReader = null;
                    th2 = th4;
                }
            } catch (Throwable th5) {
                th = th5;
                bufferedReader = null;
                th2 = th;
                inputStreamReader = bufferedReader;
            }
        } catch (Throwable th6) {
            th = th6;
            fileInputStream = null;
            bufferedReader = null;
        }
        th2 = th;
        inputStreamReader = bufferedReader;
        try {
            lw.d(f18174a, "getDeviceRamNative: %s", th2.getClass().getSimpleName());
            return 0L;
        } finally {
            dd.a(bufferedReader);
            dd.a(inputStreamReader);
            dd.a((Closeable) fileInputStream);
        }
    }

    public static boolean n(Context context) {
        int iO;
        try {
            iO = com.huawei.openalliance.ad.ppskit.u.a(context).c();
        } catch (Throwable th2) {
            iO = o(context);
            lw.c(f18174a, "getFoldableStatus %s", th2.getClass().getSimpleName());
        }
        return iO == 1;
    }

    public static boolean n(final Context context, long j10) {
        final cp cpVarA = cp.a(context);
        if (cpVarA.X() == null) {
            return G(context, cpVarA);
        }
        boolean zBooleanValue = cpVarA.X().booleanValue();
        if (dl.a("getDebug", j10)) {
            r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.11
                @Override // java.lang.Runnable
                public void run() {
                    ah.G(context, cpVarA);
                }
            });
        }
        return zBooleanValue;
    }

    public static int o(Context context) {
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        return ((float) displayMetrics.heightPixels) / ((float) displayMetrics.widthPixels) > f18187o ? 2 : 1;
    }

    public static boolean o(final Context context, long j10) {
        final cp cpVarA = cp.a(context);
        if (cpVarA.Y() == null) {
            return H(context, cpVarA);
        }
        boolean zBooleanValue = cpVarA.Y().booleanValue();
        if (dl.a("getUSB", j10)) {
            r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.13
                @Override // java.lang.Runnable
                public void run() {
                    ah.H(context, cpVarA);
                }
            });
        }
        return zBooleanValue;
    }

    public static String p(Context context) {
        cp cpVarA = cp.a(context);
        String strS = cpVarA.s();
        if (TextUtils.isEmpty(strS)) {
            return a(cpVarA);
        }
        if (TextUtils.equals("NOT_FOUND", strS)) {
            return null;
        }
        return strS;
    }

    public static boolean p(final Context context, long j10) {
        final cp cpVarA = cp.a(context);
        if (cpVarA.M() == null) {
            return I(context, cpVarA).booleanValue();
        }
        boolean zBooleanValue = cpVarA.M().booleanValue();
        if (dl.a("isWelinkUser", j10)) {
            r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.15
                @Override // java.lang.Runnable
                public void run() {
                    ah.I(context, cpVarA);
                }
            });
        }
        return zBooleanValue;
    }

    public static Integer q(Context context) {
        cp cpVarA = cp.a(context);
        String strT = cpVarA.t();
        if (TextUtils.isEmpty(strT)) {
            strT = b(cpVarA);
        } else if (TextUtils.equals("NOT_FOUND", strT)) {
            strT = null;
        }
        return de.f(strT);
    }

    public static boolean q(final Context context, long j10) {
        final cp cpVarA = cp.a(context);
        if (cpVarA.N() == null) {
            return J(context, cpVarA).booleanValue();
        }
        boolean zBooleanValue = cpVarA.N().booleanValue();
        if (dl.a("isChildMode", j10)) {
            r.h(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.16
                @Override // java.lang.Runnable
                public void run() {
                    ah.J(context, cpVarA);
                }
            });
        }
        return zBooleanValue;
    }

    public static String r(Context context) {
        cp cpVarA = cp.a(context);
        String strU = cpVarA.u();
        if (TextUtils.isEmpty(strU)) {
            return c(cpVarA);
        }
        if (TextUtils.equals("NOT_FOUND", strU)) {
            return null;
        }
        return strU;
    }

    private static String r(Context context, cp cpVar) {
        if (context == null) {
            return "";
        }
        if (!com.huawei.openalliance.ad.ppskit.handlers.af.a(context).c() || dh.o(context)) {
            lw.b(f18174a, "not enable user info or oobe, skip udid.");
            return "";
        }
        if (com.huawei.openalliance.ad.ppskit.handlers.af.a(context).A(context.getPackageName(), com.huawei.openalliance.ad.ppskit.constant.cp.f14555a)) {
            lw.a(f18174a, "within udid call time interval");
            return "";
        }
        try {
            if (lw.a()) {
                lw.a(f18174a, "no cached udid, direct get.");
            }
            com.huawei.openalliance.ad.ppskit.handlers.af.a(context).z(context.getPackageName(), com.huawei.openalliance.ad.ppskit.constant.cp.f14555a);
            Class<?> cls = Class.forName(com.huawei.openalliance.ad.ppskit.u.a(context).g());
            Object objInvoke = cls.getDeclaredMethod("getUDID", null).invoke(cls, null);
            if (objInvoke instanceof String) {
                cpVar.G((String) objInvoke);
                return (String) objInvoke;
            }
            cpVar.G("NOT_FOUND");
            return "";
        } catch (RuntimeException e10) {
            lw.d(f18174a, "getUDID RuntimeException:".concat(e10.getClass().getSimpleName()));
        } catch (Throwable th2) {
            a9.b.f("getUDID Exception:", f18174a, th2);
        }
    }

    public static String s(Context context) {
        return ao.b(E(context));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String s(Context context, cp cpVar) {
        String string = Settings.Global.getString(context.getContentResolver(), "unified_device_name");
        if (TextUtils.isEmpty(string)) {
            string = dh.a("ro.config.marketing_name");
        }
        if (TextUtils.isEmpty(string)) {
            string = dh.a("ro.product.model");
        }
        if (TextUtils.isEmpty(string)) {
            string = "NOT_FOUND";
        }
        cpVar.n(string);
        return string;
    }

    public static Long t(Context context) {
        cp cpVarA = cp.a(context);
        String strX = cpVarA.x();
        if (TextUtils.isEmpty(strX)) {
            strX = u(context, cpVarA);
        } else if (TextUtils.equals("NOT_FOUND", strX)) {
            strX = null;
        }
        return de.h(strX);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String t(Context context, cp cpVar) {
        long jE = E(context);
        String string = jE > 0 ? Long.toString(jE) : "NOT_FOUND";
        cpVar.r(string);
        return string;
    }

    public static String u(Context context) {
        return ao.c(F(context));
    }

    private static String u(Context context, cp cpVar) {
        String strA = de.a(Long.valueOf(F(context)));
        if (TextUtils.isEmpty(strA)) {
            strA = "NOT_FOUND";
        }
        cpVar.s(strA);
        return strA;
    }

    public static String v(Context context) {
        cp cpVarA = cp.a(context);
        String strY = cpVarA.y();
        if (TextUtils.isEmpty(strY)) {
            return x(context, cpVarA);
        }
        if (TextUtils.equals("NOT_FOUND", strY)) {
            return null;
        }
        return strY;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String v(Context context, cp cpVar) {
        String strB = db.b(context);
        String strA = !TextUtils.isEmpty(strB) ? de.a(ao.e(strB)) : null;
        if (TextUtils.isEmpty(strA)) {
            strA = "NOT_FOUND";
        }
        cpVar.t(strA);
        return strA;
    }

    public static String w(Context context) {
        cp cpVarA = cp.a(context);
        String strZ = cpVarA.z();
        if (TextUtils.isEmpty(strZ)) {
            return y(context, cpVarA);
        }
        if (TextUtils.equals("NOT_FOUND", strZ)) {
            return null;
        }
        return strZ;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String w(Context context, cp cpVar) {
        String strC = db.c(context);
        String strA = !TextUtils.isEmpty(strC) ? de.a(ao.e(strC)) : null;
        if (TextUtils.isEmpty(strA)) {
            strA = "NOT_FOUND";
        }
        cpVar.N(strA);
        return strA;
    }

    private static String x(Context context, cp cpVar) {
        String strK = de.k(com.huawei.openalliance.ad.ppskit.s.a(context).j());
        if (TextUtils.isEmpty(strK)) {
            strK = "NOT_FOUND";
        }
        cpVar.u(strK);
        return strK;
    }

    public static boolean x(Context context) {
        try {
            return H(context);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("get location service switch exception: ", f18174a, th2);
            return false;
        }
    }

    public static String y(Context context) {
        if (ay.b(context)) {
            return com.huawei.openalliance.ad.ppskit.utils.a.a(context);
        }
        return null;
    }

    private static String y(Context context, cp cpVar) {
        String strK = de.k(com.huawei.openalliance.ad.ppskit.s.a(context).k());
        if (TextUtils.isEmpty(strK)) {
            strK = "NOT_FOUND";
        }
        cpVar.v(strK);
        return strK;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String z(Context context, cp cpVar) {
        final SensorManager sensorManager = (SensorManager) context.getSystemService("sensor");
        Sensor defaultSensor = sensorManager.getDefaultSensor(4);
        if (defaultSensor == null) {
            return null;
        }
        final b bVar = new b(sensorManager, cpVar);
        sensorManager.registerListener(bVar, defaultSensor, 3);
        by.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ah.23
            @Override // java.lang.Runnable
            public void run() {
                sensorManager.unregisterListener(bVar);
            }
        }, j);
        return cpVar.A();
    }

    public static boolean z(Context context) {
        cp cpVarA = cp.a(context);
        if (cpVarA.L() != null) {
            return cpVarA.L().booleanValue();
        }
        boolean zB = ag.a(context).b();
        cpVarA.d(zB);
        return zB;
    }
}
