package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Build;
import android.telephony.TelephonyManager;
import android.util.Pair;
import com.huawei.hms.network.httpclient.HttpClient;
import com.huawei.openalliance.ad.ppskit.constant.em;
import com.huawei.openalliance.ad.ppskit.lw;
import java.io.File;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class cf {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18496a = "cf";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18497b = "com.huawei.hms.hquic.HQUICManager";

    private static int a(int i10) {
        switch (i10) {
            case 1:
            case 2:
            case 4:
            case 7:
            case 11:
            case 16:
                return 4;
            case 3:
            case 5:
            case 6:
            case 8:
            case 9:
            case 10:
            case 12:
            case 14:
            case 15:
            case 17:
                return 5;
            case 13:
            case 18:
                return 6;
            case 19:
            default:
                return 0;
            case 20:
                return 7;
        }
    }

    private static Pair<Integer, Pair<String, String>> a(String str, String str2, int i10) {
        return new Pair<>(Integer.valueOf(i10), new Pair(str, str2));
    }

    public static HttpClient.Builder a(Context context, boolean z10) {
        HttpClient.Builder builder = new HttpClient.Builder();
        if (!z10) {
            return builder;
        }
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("smallpkt_fec", true);
            jSONObject.put("tls_zero_rtt", true);
            StringBuilder sb2 = new StringBuilder();
            sb2.append(db.a(ah.f(context)));
            String str = File.separator;
            sb2.append(str);
            sb2.append("pps");
            sb2.append(str);
            sb2.append("quic");
            String string = sb2.toString();
            ao.f(new File(string));
            jSONObject.put("storage_path", string);
            jSONObject.put("max_server_configs_stored_properties", 10);
        } catch (JSONException unused) {
            lw.c(f18496a, "jsonObject catch a JSONException");
        }
        builder.enableQuic(true).options(jSONObject.toString());
        return builder;
    }

    public static boolean a() {
        try {
            ce.a();
            return true;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("isNetWorKkitSupported Exception:", f18496a, th2);
            return false;
        }
    }

    public static boolean a(Context context) {
        return context != null && 2 == d(context);
    }

    public static boolean b() {
        return cs.b(f18497b) || cs.c(f18497b);
    }

    public static boolean b(Context context) {
        return context != null && 1 == d(context);
    }

    public static boolean c(Context context) {
        return a(context) || b(context);
    }

    public static int d(Context context) {
        ConnectivityManager connectivityManager;
        NetworkInfo activeNetworkInfo;
        if (context == null || h(context) == null || (connectivityManager = (ConnectivityManager) h(context).getSystemService("connectivity")) == null) {
            return 0;
        }
        try {
            if (Build.VERSION.SDK_INT >= 24) {
                NetworkInfo networkInfo = connectivityManager.getNetworkInfo(connectivityManager.getActiveNetwork());
                activeNetworkInfo = 17 == networkInfo.getType() ? connectivityManager.getActiveNetworkInfo() : networkInfo;
            }
            if (activeNetworkInfo != null) {
                int type = activeNetworkInfo.getType();
                if (type == 0) {
                    return a(activeNetworkInfo.getSubtype());
                }
                if (9 == type) {
                    return 1;
                }
                if (1 == type) {
                    return 2;
                }
            }
        } catch (Throwable unused) {
            lw.c(f18496a, "fail to get network info");
        }
        return 0;
    }

    public static boolean e(Context context) {
        ConnectivityManager connectivityManager;
        if (context == null || h(context) == null || (connectivityManager = (ConnectivityManager) h(context).getSystemService("connectivity")) == null) {
            return false;
        }
        try {
            NetworkInfo activeNetworkInfo = Build.VERSION.SDK_INT < 24 ? connectivityManager.getActiveNetworkInfo() : connectivityManager.getNetworkInfo(connectivityManager.getActiveNetwork());
            return activeNetworkInfo != null && activeNetworkInfo.isConnected();
        } catch (Throwable unused) {
            lw.c(f18496a, "fail to check network connection");
            return false;
        }
    }

    public static Pair<Integer, Pair<String, String>> f(Context context) {
        Pair<Integer, Pair<String, String>> pairB;
        if (f.d() || !ca.b(context)) {
            pairB = null;
        } else {
            lw.b(f18496a, "multicard device");
            bz bzVarA = ca.a(context);
            pairB = bzVarA.b(bzVarA.a());
        }
        return pairB == null ? g(context) : pairB;
    }

    private static Pair<Integer, Pair<String, String>> g(Context context) {
        String strSubstring;
        String strSubstring2;
        NetworkInfo activeNetworkInfo;
        if (context == null) {
            return null;
        }
        try {
            TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService(em.f14837a);
            if (telephonyManager != null) {
                String networkOperator = telephonyManager.getNetworkOperator();
                if (networkOperator == null || "null".equalsIgnoreCase(networkOperator) || networkOperator.length() <= 3) {
                    strSubstring = null;
                    strSubstring2 = null;
                } else {
                    strSubstring2 = networkOperator.substring(0, 3);
                    strSubstring = networkOperator.substring(3);
                }
                ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
                int subtype = (connectivityManager == null || (activeNetworkInfo = connectivityManager.getActiveNetworkInfo()) == null) ? 0 : activeNetworkInfo.getSubtype();
                if (subtype == 0) {
                    subtype = telephonyManager.getNetworkType();
                }
                return a(strSubstring2, strSubstring, subtype);
            }
        } catch (Throwable th2) {
            lw.c(f18496a, "getDefaultNetworkOperatorInfo error: %s", th2.getClass().getSimpleName());
        }
        return null;
    }

    private static Context h(Context context) {
        if (context == null) {
            return null;
        }
        return context.getApplicationContext();
    }
}
