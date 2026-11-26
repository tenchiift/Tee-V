package com.huawei.openalliance.ad.ppskit;

import a0.a;
import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import androidx.transition.j;
import com.applovin.impl.mediation.ads.d;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentResource;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.io.File;

/* JADX INFO: loaded from: classes3.dex */
public class ip {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16262a = "diskcache";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f16263b = "new_diskcache";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private iq f16264c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private ir f16265d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final byte[] f16266e = new byte[0];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f16267f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f16268g;

    public ip(Context context, String str) {
        this.f16267f = androidx.appcompat.widget.y.e("DiskCacheManager_", str);
        this.f16268g = str;
        k(context, str);
    }

    private iq a(Context context, boolean z10) {
        iq iqVar;
        synchronized (this.f16266e) {
            try {
                iq iqVar2 = this.f16264c;
                if (iqVar2 == null) {
                    lw.b(this.f16267f, "fileDiskCache is null, recreate");
                    k(context, this.f16268g);
                } else if (z10) {
                    File fileA = iqVar2.a();
                    if (fileA != null) {
                        try {
                            if (!fileA.exists()) {
                                this.f16264c = null;
                                k(context, this.f16268g);
                            }
                        } catch (Exception e10) {
                            lw.c(this.f16267f, "init diskcache error:".concat(e10.getClass().getSimpleName()));
                        }
                        throw th;
                    }
                    this.f16264c = null;
                    k(context, this.f16268g);
                }
                iqVar = this.f16264c;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iqVar;
    }

    public static File a(Context context, String str) {
        File cacheDir = com.huawei.openalliance.ad.ppskit.utils.ah.f(context).getCacheDir();
        if (cacheDir == null) {
            return null;
        }
        if (de.a(str) || de.d(str, com.huawei.openalliance.ad.ppskit.constant.aw.hr)) {
            StringBuilder sb2 = new StringBuilder();
            String str2 = File.separator;
            return new File(cacheDir, j.g(sb2, str2, "pps", str2, f16262a));
        }
        StringBuilder sb3 = new StringBuilder();
        String str3 = File.separator;
        a0.f.d(sb3, str3, "pps", str3, f16263b);
        return new File(cacheDir, a.c(sb3, str3, str));
    }

    public static String b(String str) {
        return com.huawei.openalliance.ad.ppskit.constant.et.f14877g + com.huawei.openalliance.ad.ppskit.utils.da.a(str);
    }

    public static boolean c(String str) {
        return str != null && str.startsWith(com.huawei.openalliance.ad.ppskit.constant.et.f14877g);
    }

    public static String d(String str) {
        if (str == null || !str.startsWith(com.huawei.openalliance.ad.ppskit.constant.et.f14877g)) {
            return null;
        }
        return str.substring(12);
    }

    private boolean k(Context context, String str) {
        File fileA;
        if (context == null || (fileA = a(context.getApplicationContext(), str)) == null) {
            return false;
        }
        try {
            this.f16265d = Build.VERSION.SDK_INT >= 29 ? new ir(fileA) : new ir(fileA.getPath());
            this.f16265d.startWatching();
        } catch (Throwable th2) {
            lw.c(this.f16267f, "start fileListener failed, ".concat(th2.getClass().getSimpleName()));
            lw.a(3, th2);
            this.f16265d = null;
        }
        try {
            jw jwVarA = ConfigSpHandler.a(context);
            iq iqVar = new iq(fileA, jwVarA.T() * 1048576, jwVarA.U());
            this.f16264c = iqVar;
            iqVar.a(this);
            this.f16264c.b(jwVarA.J().longValue());
            this.f16264c.a(new in(context, str));
            return true;
        } catch (Throwable th3) {
            androidx.appcompat.widget.q.e("Unable to create disk cache ", this.f16267f, th3);
            return false;
        }
    }

    public long a(Context context) {
        iq iqVarA = a(context, false);
        if (iqVarA == null) {
            return 0L;
        }
        return iqVarA.b();
    }

    public void a() {
        synchronized (this.f16266e) {
            try {
                if (this.f16264c != null) {
                    this.f16264c = null;
                }
                ir irVar = this.f16265d;
                if (irVar != null) {
                    irVar.stopWatching();
                    this.f16265d = null;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a(Context context, int i10) {
        iq iqVarA = a(context, false);
        if (iqVarA == null) {
            return;
        }
        iqVarA.a(i10);
    }

    public void a(Context context, long j) {
        iq iqVarA = a(context, false);
        if (iqVarA == null) {
            return;
        }
        iqVarA.a(j);
    }

    public void a(Context context, String str, int i10) {
        iq iqVarA = a(context, true);
        if (iqVarA == null) {
            lw.c(this.f16267f, "fileDiskCache is null");
            return;
        }
        String strD = d(str);
        if (TextUtils.isEmpty(strD)) {
            return;
        }
        iqVarA.a(strD, i10);
    }

    public boolean a(Context context, File file, String str, ContentResource contentResource) {
        iq iqVarA = a(context, true);
        if (iqVarA == null) {
            lw.c(this.f16267f, "fileDiskCache is null");
            return false;
        }
        if (contentResource != null) {
            contentResource.e(this.f16268g);
        }
        String strD = d(str);
        if (strD == null || file == null || !file.exists()) {
            lw.c(this.f16267f, "param error");
            return false;
        }
        try {
            iqVarA.a(strD, file, contentResource);
            return true;
        } catch (Exception e10) {
            d.e(e10, "putOuterFileToCache ", this.f16267f);
            return false;
        }
    }

    public boolean a(String str) {
        ir irVar = this.f16265d;
        if (irVar != null) {
            return irVar.a(str);
        }
        return false;
    }

    public int b(Context context) {
        iq iqVarA = a(context, false);
        if (iqVarA == null) {
            return 0;
        }
        return iqVarA.c();
    }

    public String b() {
        return this.f16268g;
    }

    public String b(Context context, String str) {
        iq iqVarA = a(context, false);
        return iqVarA == null ? "" : iqVarA.c(str);
    }

    public void b(Context context, long j) {
        iq iqVarA = a(context, false);
        if (iqVarA == null) {
            return;
        }
        iqVarA.b(j);
    }

    public void b(Context context, String str, int i10) {
        iq iqVarA = a(context, true);
        if (iqVarA == null) {
            lw.c(this.f16267f, "fileDiskCache is null");
            return;
        }
        String strD = d(str);
        if (TextUtils.isEmpty(strD)) {
            return;
        }
        iqVarA.b(strD, i10);
    }

    public String c(Context context, String str) {
        String strD = d(str);
        return strD != null ? b(context, strD) : "";
    }

    public String d(Context context, String str) {
        if (TextUtils.isEmpty(str)) {
            return "";
        }
        String strB = b(str);
        return f(context, strB) ? strB : "";
    }

    public String e(Context context, String str) {
        return (!TextUtils.isEmpty(str) && f(context, str)) ? str : "";
    }

    public void e(String str) {
        this.f16268g = str;
    }

    public boolean f(Context context, String str) {
        String strC = c(context, str);
        return strC != null && com.huawei.openalliance.ad.ppskit.utils.ao.c(strC);
    }

    public boolean g(Context context, String str) {
        String strC = c(context, str);
        return !TextUtils.isEmpty(strC) && com.huawei.openalliance.ad.ppskit.utils.ao.a(new File(strC));
    }

    public void h(Context context, String str) {
        iq iqVarA = a(context, true);
        if (iqVarA == null) {
            lw.c(this.f16267f, "fileDiskCache is null");
            return;
        }
        String strD = d(str);
        if (TextUtils.isEmpty(strD)) {
            return;
        }
        iqVarA.a(strD);
    }

    public int i(Context context, String str) {
        iq iqVarA = a(context, true);
        if (iqVarA == null) {
            lw.c(this.f16267f, "fileDiskCache is null");
            return 0;
        }
        String strD = d(str);
        if (TextUtils.isEmpty(strD)) {
            return 0;
        }
        return iqVarA.b(strD);
    }

    public void j(Context context, String str) {
        String strD;
        iq iqVarA = a(context, true);
        if (iqVarA == null || (strD = d(str)) == null) {
            return;
        }
        try {
            iqVarA.d(strD);
        } catch (Exception e10) {
            d.e(e10, "deleteCacheFile ", this.f16267f);
        }
    }
}
