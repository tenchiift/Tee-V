package com.huawei.openalliance.ad.utils;

import android.content.Context;
import android.content.pm.FeatureInfo;
import android.content.pm.PackageManager;
import android.text.TextUtils;
import com.huawei.hms.ads.ex;
import java.util.HashSet;

/* JADX INFO: loaded from: classes3.dex */
public class l {
    private static final String B = "com.huawei.software.features.mobiletv";
    private static final String C = "com.huawei.software.features.watch";
    private static final String Code = "DeviceTypeUtil";
    private static final String D = "com.hihonor.software.features.pad";
    private static final String F = "com.hihonor.software.features.handset";
    private static final String I = "com.huawei.software.features.pad";
    private static final String L = "com.hihonor.software.features.tv";
    private static final String S = "com.huawei.software.features.kidwatch";
    private static final String V = "com.huawei.software.features.handset";
    private static final String Z = "com.huawei.software.features.tv";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20366a = "com.hihonor.software.features.mobiletv";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f20367b = "com.hihonor.software.features.watch";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f20368c = "com.hihonor.software.features.kidwatch";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f20369d = "default";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f20370e = "tablet";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f20371f = "tv";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static l f20372g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final byte[] f20373h = new byte[0];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Context f20374i;
    private String j = "0";

    private l(Context context) {
        this.f20374i = context.getApplicationContext();
        Z();
    }

    public static l Code(Context context) {
        return V(context);
    }

    private static l V(Context context) {
        l lVar;
        synchronized (f20373h) {
            try {
                if (f20372g == null) {
                    f20372g = new l(context);
                }
                lVar = f20372g;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return lVar;
    }

    /* JADX WARN: Code duplicated, block: B:49:0x00da A[Catch: all -> 0x0043, TryCatch #0 {all -> 0x0043, blocks: (B:6:0x0010, B:8:0x001d, B:10:0x0027, B:13:0x0046, B:14:0x0049, B:17:0x0053, B:20:0x005d, B:23:0x0067, B:26:0x0071, B:28:0x0079, B:31:0x0083, B:34:0x008d, B:37:0x0096, B:39:0x009e, B:42:0x00a7, B:44:0x00af, B:47:0x00b8, B:50:0x00dd, B:53:0x00e8, B:57:0x00f5, B:55:0x00f0, B:52:0x00e5, B:49:0x00da), top: B:64:0x0010 }] */
    /* JADX WARN: Code duplicated, block: B:52:0x00e5 A[Catch: all -> 0x0043, TryCatch #0 {all -> 0x0043, blocks: (B:6:0x0010, B:8:0x001d, B:10:0x0027, B:13:0x0046, B:14:0x0049, B:17:0x0053, B:20:0x005d, B:23:0x0067, B:26:0x0071, B:28:0x0079, B:31:0x0083, B:34:0x008d, B:37:0x0096, B:39:0x009e, B:42:0x00a7, B:44:0x00af, B:47:0x00b8, B:50:0x00dd, B:53:0x00e8, B:57:0x00f5, B:55:0x00f0, B:52:0x00e5, B:49:0x00da), top: B:64:0x0010 }] */
    /* JADX WARN: Code duplicated, block: B:55:0x00f0 A[Catch: all -> 0x0043, TryCatch #0 {all -> 0x0043, blocks: (B:6:0x0010, B:8:0x001d, B:10:0x0027, B:13:0x0046, B:14:0x0049, B:17:0x0053, B:20:0x005d, B:23:0x0067, B:26:0x0071, B:28:0x0079, B:31:0x0083, B:34:0x008d, B:37:0x0096, B:39:0x009e, B:42:0x00a7, B:44:0x00af, B:47:0x00b8, B:50:0x00dd, B:53:0x00e8, B:57:0x00f5, B:55:0x00f0, B:52:0x00e5, B:49:0x00da), top: B:64:0x0010 }] */
    private void Z() {
        String str;
        PackageManager packageManager = this.f20374i.getPackageManager();
        if (packageManager == null) {
            ex.Z(Code, "packageManager is null.");
            return;
        }
        try {
            FeatureInfo[] systemAvailableFeatures = packageManager.getSystemAvailableFeatures();
            HashSet hashSet = new HashSet();
            for (FeatureInfo featureInfo : systemAvailableFeatures) {
                if (!TextUtils.isEmpty(featureInfo.name)) {
                    ex.Code(Code, "add feature:" + featureInfo.name);
                    hashSet.add(featureInfo.name);
                }
            }
            if (hashSet.contains(V) || hashSet.contains(F)) {
                this.j = "0";
            } else if (hashSet.contains(I) || hashSet.contains(D)) {
                this.j = "1";
            } else {
                if (hashSet.contains(B) || hashSet.contains(f20366a)) {
                    str = "5";
                } else if (hashSet.contains(Z) || hashSet.contains(L)) {
                    this.j = "4";
                } else if (hashSet.contains(S) || hashSet.contains(f20368c)) {
                    str = "3";
                } else if (hashSet.contains(C) || hashSet.contains(f20367b)) {
                    str = "2";
                } else {
                    String strCode = bb.Code("ro.build.characteristics");
                    ex.V(Code, "characteristics:" + strCode);
                    if (strCode.equals("default")) {
                        this.j = "0";
                    } else if (strCode.equals(f20370e)) {
                        this.j = "1";
                    } else if (strCode.equals(f20371f)) {
                        this.j = "4";
                    }
                }
                this.j = str;
            }
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("get device type error:", Code, th2);
        }
        ex.V(Code, "type is:" + this.j);
    }

    public String Code() {
        return this.j;
    }

    public int I() {
        if ("4".equalsIgnoreCase(this.j)) {
            return 8;
        }
        return "1".equalsIgnoreCase(this.j) ? 5 : 4;
    }

    public boolean V() {
        return "4".equalsIgnoreCase(Code(this.f20374i).Code());
    }
}
