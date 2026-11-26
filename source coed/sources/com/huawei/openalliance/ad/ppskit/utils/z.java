package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.lw;
import java.io.File;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18831a = "ClientTagUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18832b = "audience";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18833c = "hiad_audience_ids";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final byte[] f18834d = new byte[0];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static Map<String, Map<String, String>> f18835e = new HashMap();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static Map<String, List<String>> f18836f = new HashMap();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static long f18837g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static long f18838h;

    public static long a() {
        long j;
        synchronized (f18834d) {
            j = f18837g;
        }
        return j;
    }

    public static List<String> a(Context context) {
        String strE = db.e(ah.f(context));
        if (de.a(strE)) {
            return null;
        }
        StringBuilder sbD = androidx.appcompat.app.q.d(strE);
        String str = File.separator;
        a0.f.d(sbD, str, "pps", str, f18832b);
        sbD.append(str);
        sbD.append(f18833c);
        return ao.l(sbD.toString());
    }

    public static Map<String, String> a(String str) {
        synchronized (f18834d) {
            try {
                if (!f18835e.containsKey(str)) {
                    return null;
                }
                return f18835e.get(str);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public static void a(long j) {
        synchronized (f18834d) {
            f18837g = j;
        }
    }

    public static void a(String str, List<String> list) {
        synchronized (f18834d) {
            try {
                if (str == null) {
                    lw.a(f18831a, "set aud id null");
                    f18836f.clear();
                } else if (br.a(list)) {
                    f18836f.remove(str);
                } else {
                    f18836f.put(str, list);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public static void a(String str, Map<String, String> map) {
        synchronized (f18834d) {
            try {
                if (str == null) {
                    lw.a(f18831a, "set user tag null");
                    f18835e.clear();
                } else if (bv.a(map)) {
                    f18835e.remove(str);
                } else {
                    f18835e.put(str, map);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public static long b() {
        long j;
        synchronized (f18834d) {
            j = f18838h;
        }
        return j;
    }

    public static List<String> b(String str) {
        synchronized (f18834d) {
            try {
                if (!f18836f.containsKey(str)) {
                    return null;
                }
                return f18836f.get(str);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public static void b(long j) {
        synchronized (f18834d) {
            f18838h = j;
        }
    }
}
