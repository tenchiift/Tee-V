package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.TransportInfo;
import android.net.wifi.ScanResult;
import android.net.wifi.WifiConfiguration;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.text.TextUtils;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.beans.metadata.WifiInfo;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.jw;
import com.huawei.openalliance.ad.ppskit.kl;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class du {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f18659a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f18660b = 1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int f18661c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int f18662d = 1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f18663e = "WifiUtils";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f18664f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int f18665g = 1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int f18666h = 2;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final int f18667i = 3;
    private static final int j = 4;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final int f18668k = 5;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final int f18669l = 6;

    /* JADX WARN: Code duplicated, block: B:64:0x0124  */
    /* JADX WARN: Code duplicated, block: B:65:0x0126 A[Catch: all -> 0x005b, TRY_LEAVE, TryCatch #0 {all -> 0x005b, blocks: (B:15:0x003d, B:17:0x004c, B:21:0x005e, B:23:0x0065, B:25:0x006f, B:27:0x0077, B:30:0x008f, B:32:0x0099, B:33:0x009d, B:35:0x00a3, B:38:0x00ac, B:40:0x00b2, B:43:0x00bc, B:44:0x00cb, B:62:0x011e, B:65:0x0126, B:45:0x00d4, B:47:0x00dc, B:49:0x00e6, B:50:0x00ea, B:52:0x00f0, B:56:0x00fb, B:58:0x0103, B:59:0x010b), top: B:70:0x003d }] */
    public static Pair<Integer, List<WifiInfo>> a(Context context) {
        int i10;
        WifiInfo wifiInfo;
        ArrayList arrayList = new ArrayList();
        if (context == null) {
            return new Pair<>(5, arrayList);
        }
        Context applicationContext = context.getApplicationContext();
        if (!ay.b(context)) {
            return new Pair<>(5, arrayList);
        }
        if (!cm.a(applicationContext, "android.permission.ACCESS_FINE_LOCATION")) {
            lw.b(f18663e, "missing permissions");
            return new Pair<>(1, arrayList);
        }
        try {
            WifiManager wifiManager = (WifiManager) applicationContext.getSystemService("wifi");
            if (wifiManager.getWifiState() != 3) {
                lw.b(f18663e, "wifi disable");
                return new Pair<>(3, arrayList);
            }
            android.net.wifi.WifiInfo wifiInfoB = b(context);
            String str = null;
            wifiInfo = null;
            WifiInfo wifiInfo2 = null;
            if (wifiInfoB != null) {
                String bssid = wifiInfoB.getBSSID();
                if (!TextUtils.isEmpty(bssid) && !TextUtils.equals("02:00:00:00:00:00", bssid)) {
                    wifiInfo2 = new WifiInfo(wifiInfoB);
                    wifiInfo2.d(Integer.valueOf(wifiInfoB.getFrequency()));
                    arrayList.add(wifiInfo2);
                }
                wifiInfo = wifiInfo2;
                str = bssid;
            } else {
                wifiInfo = null;
            }
            List<ScanResult> scanResults = wifiManager.getScanResults();
            if (br.a(scanResults)) {
                if (cm.a(applicationContext, "android.permission.ACCESS_WIFI_STATE")) {
                    List<WifiConfiguration> configuredNetworks = wifiManager.getConfiguredNetworks();
                    if (!br.a(configuredNetworks)) {
                        for (WifiConfiguration wifiConfiguration : configuredNetworks) {
                            if (wifiConfiguration != null) {
                                if (wifiInfo == null || wifiConfiguration.networkId != wifiInfoB.getNetworkId()) {
                                    WifiInfo wifiInfo3 = new WifiInfo(wifiConfiguration);
                                    wifiInfo3.c(a(wifiConfiguration));
                                    arrayList.add(wifiInfo3);
                                } else {
                                    wifiInfo.c(a(wifiConfiguration));
                                }
                            }
                        }
                    }
                } else {
                    i10 = 2;
                }
                if (br.a(arrayList)) {
                    i10 = 4;
                } else {
                    Collections.sort(arrayList);
                }
                return new Pair<>(Integer.valueOf(i10), arrayList);
            }
            for (ScanResult scanResult : scanResults) {
                if (scanResult != null) {
                    if (TextUtils.isEmpty(str) || !TextUtils.equals(str, scanResult.BSSID) || wifiInfo == null) {
                        arrayList.add(new WifiInfo(scanResult));
                    } else {
                        wifiInfo.c(scanResult.capabilities);
                        wifiInfo.a(Long.valueOf(scanResult.timestamp));
                    }
                }
            }
            i10 = 0;
            if (br.a(arrayList)) {
                i10 = 4;
            } else {
                Collections.sort(arrayList);
            }
            return new Pair<>(Integer.valueOf(i10), arrayList);
        } catch (Throwable th2) {
            lw.c(f18663e, "getWifiScanResults exception: %s", th2.getClass().getSimpleName());
            i10 = 6;
        }
    }

    public static Integer a(WifiConfiguration wifiConfiguration) {
        if (wifiConfiguration == null) {
            return null;
        }
        if (wifiConfiguration.allowedKeyManagement.get(1) || wifiConfiguration.allowedKeyManagement.get(2) || wifiConfiguration.allowedKeyManagement.get(3)) {
            return 1;
        }
        return Integer.valueOf(wifiConfiguration.wepKeys[0] == null ? 0 : 1);
    }

    public static boolean a(Context context, String str) {
        if (!com.huawei.openalliance.ad.ppskit.s.a(context).i()) {
            lw.b(f18663e, "base location switch off");
            return false;
        }
        kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
        if (!klVarA.aq(str)) {
            lw.b(f18663e, "collect devCntList switch off");
            return false;
        }
        if (com.huawei.openalliance.ad.ppskit.handlers.af.a(context).at(str) <= 0) {
            return false;
        }
        long jAs = klVarA.as(str);
        long jCurrentTimeMillis = System.currentTimeMillis();
        jw jwVarA = ConfigSpHandler.a(context);
        if (jCurrentTimeMillis - jwVarA.ak() < 60000 * jAs) {
            lw.b(f18663e, "The rptInterval less than %s min", Long.valueOf(jAs));
            return false;
        }
        jwVarA.j(System.currentTimeMillis());
        return true;
    }

    public static android.net.wifi.WifiInfo b(Context context) {
        if (context != null && ay.b(context.getApplicationContext())) {
            try {
                if (cm.a(context, "android.permission.ACCESS_WIFI_STATE")) {
                    return c(context);
                }
            } catch (Exception unused) {
                lw.c(f18663e, "get wifi info fail");
            }
        }
        return null;
    }

    private static android.net.wifi.WifiInfo c(Context context) {
        Network[] allNetworks;
        ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
        if (connectivityManager == null || (allNetworks = connectivityManager.getAllNetworks()) == null) {
            return null;
        }
        for (Network network : allNetworks) {
            NetworkCapabilities networkCapabilities = connectivityManager.getNetworkCapabilities(network);
            if (Build.VERSION.SDK_INT >= 29) {
                TransportInfo transportInfo = networkCapabilities.getTransportInfo();
                if (transportInfo instanceof android.net.wifi.WifiInfo) {
                    return (android.net.wifi.WifiInfo) transportInfo;
                }
            }
        }
        return null;
    }
}
