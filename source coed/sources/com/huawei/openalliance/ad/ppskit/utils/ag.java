package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.content.pm.FeatureInfo;
import android.content.pm.PackageManager;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.HashSet;

/* JADX INFO: loaded from: classes3.dex */
public class ag {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18155a = "DeviceTypeUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18156b = "com.huawei.software.features.handset";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18157c = "com.huawei.software.features.pad";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f18158d = "com.huawei.software.features.tv";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f18159e = "com.huawei.software.features.mobiletv";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f18160f = "com.huawei.software.features.watch";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f18161g = "com.huawei.software.features.kidwatch";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f18162h = "com.hihonor.software.features.handset";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f18163i = "com.hihonor.software.features.pad";
    private static final String j = "com.hihonor.software.features.tv";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final String f18164k = "com.hihonor.software.features.mobiletv";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final String f18165l = "com.hihonor.software.features.watch";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static final String f18166m = "com.hihonor.software.features.kidwatch";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final String f18167n = "default";

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static final String f18168o = "tablet";

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private static final String f18169p = "tv";

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static ag f18170q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private static final byte[] f18171r = new byte[0];

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private Context f18172s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private String f18173t = "0";

    private ag(Context context) {
        this.f18172s = context.getApplicationContext();
        d();
    }

    public static ag a(Context context) {
        return b(context);
    }

    private static ag b(Context context) {
        ag agVar;
        synchronized (f18171r) {
            try {
                if (f18170q == null) {
                    f18170q = new ag(context);
                }
                agVar = f18170q;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return agVar;
    }

    /* JADX WARN: Code duplicated, block: B:49:0x00da A[Catch: all -> 0x0043, TryCatch #0 {all -> 0x0043, blocks: (B:6:0x0010, B:8:0x001d, B:10:0x0027, B:13:0x0046, B:14:0x0049, B:17:0x0053, B:20:0x005d, B:23:0x0067, B:26:0x0071, B:28:0x0079, B:31:0x0083, B:34:0x008d, B:37:0x0096, B:39:0x009e, B:42:0x00a7, B:44:0x00af, B:47:0x00b8, B:50:0x00dd, B:53:0x00e8, B:57:0x00f5, B:55:0x00f0, B:52:0x00e5, B:49:0x00da), top: B:64:0x0010 }] */
    /* JADX WARN: Code duplicated, block: B:52:0x00e5 A[Catch: all -> 0x0043, TryCatch #0 {all -> 0x0043, blocks: (B:6:0x0010, B:8:0x001d, B:10:0x0027, B:13:0x0046, B:14:0x0049, B:17:0x0053, B:20:0x005d, B:23:0x0067, B:26:0x0071, B:28:0x0079, B:31:0x0083, B:34:0x008d, B:37:0x0096, B:39:0x009e, B:42:0x00a7, B:44:0x00af, B:47:0x00b8, B:50:0x00dd, B:53:0x00e8, B:57:0x00f5, B:55:0x00f0, B:52:0x00e5, B:49:0x00da), top: B:64:0x0010 }] */
    /* JADX WARN: Code duplicated, block: B:55:0x00f0 A[Catch: all -> 0x0043, TryCatch #0 {all -> 0x0043, blocks: (B:6:0x0010, B:8:0x001d, B:10:0x0027, B:13:0x0046, B:14:0x0049, B:17:0x0053, B:20:0x005d, B:23:0x0067, B:26:0x0071, B:28:0x0079, B:31:0x0083, B:34:0x008d, B:37:0x0096, B:39:0x009e, B:42:0x00a7, B:44:0x00af, B:47:0x00b8, B:50:0x00dd, B:53:0x00e8, B:57:0x00f5, B:55:0x00f0, B:52:0x00e5, B:49:0x00da), top: B:64:0x0010 }] */
    private void d() {
        String str;
        PackageManager packageManager = this.f18172s.getPackageManager();
        if (packageManager == null) {
            lw.d(f18155a, "packageManager is null.");
            return;
        }
        try {
            FeatureInfo[] systemAvailableFeatures = packageManager.getSystemAvailableFeatures();
            HashSet hashSet = new HashSet();
            for (FeatureInfo featureInfo : systemAvailableFeatures) {
                if (!TextUtils.isEmpty(featureInfo.name)) {
                    lw.a(f18155a, "add feature:" + featureInfo.name);
                    hashSet.add(featureInfo.name);
                }
            }
            if (hashSet.contains(f18156b) || hashSet.contains(f18162h)) {
                this.f18173t = "0";
            } else if (hashSet.contains(f18157c) || hashSet.contains(f18163i)) {
                this.f18173t = "1";
            } else {
                if (hashSet.contains(f18159e) || hashSet.contains(f18164k)) {
                    str = "5";
                } else if (hashSet.contains(f18158d) || hashSet.contains(j)) {
                    this.f18173t = "4";
                } else if (hashSet.contains(f18161g) || hashSet.contains(f18166m)) {
                    str = "3";
                } else if (hashSet.contains(f18160f) || hashSet.contains(f18165l)) {
                    str = "2";
                } else {
                    String strA = dh.a("ro.build.characteristics");
                    lw.b(f18155a, "characteristics:" + strA);
                    if (strA.equals("default")) {
                        this.f18173t = "0";
                    } else if (strA.equals(f18168o)) {
                        this.f18173t = "1";
                    } else if (strA.equals(f18169p)) {
                        this.f18173t = "4";
                    }
                }
                this.f18173t = str;
            }
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("get device type error:", f18155a, th2);
        }
        lw.b(f18155a, "type is:" + this.f18173t);
    }

    public String a() {
        return this.f18173t;
    }

    public boolean b() {
        return "4".equalsIgnoreCase(a(this.f18172s).a());
    }

    public int c() {
        if ("4".equalsIgnoreCase(this.f18173t)) {
            return 8;
        }
        return "1".equalsIgnoreCase(this.f18173t) ? 5 : 4;
    }
}
